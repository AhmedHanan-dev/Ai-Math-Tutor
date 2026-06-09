import json
from typing import List
from fastapi import APIRouter, Depends, UploadFile, File, Form, HTTPException, status, Body
from sqlalchemy.orm import Session

from app.database.database import get_db
from app.models.user import User
from app.models.question import Question
from app.schemas.question import TextSolveRequest, TextSolveResponse
from app.services.gemini_service import gemini_service
from app.services.image_service import image_service
from app.services.pdf_service import pdf_service

router = APIRouter()


@router.post("/text", response_model=TextSolveResponse)
def solve_text(
    request: TextSolveRequest,
    db: Session = Depends(get_db)
):
    """Solve a text-based math problem - NO AUTH REQUIRED"""
    # Get solution from Gemini
    result = gemini_service.solve_text(
        question=request.question,
        education_level=request.education_level,
        topic_hint=request.topic_hint
    )
    
    # Save to history (without user_id for now)
    question = Question(
        user_id=1,  # Default user for demo
        question_text=request.question,
        detected_topic=result["topic"],
        difficulty=result["difficulty"],
        concept=result["concept"],
        steps=json.dumps(result["steps"]),
        formula=result.get("formula"),
        answer=result["answer"],
        learning_tips=json.dumps(result["learning_tips"])
    )
    db.add(question)
    db.commit()
    
    return TextSolveResponse(
        topic=result["topic"],
        difficulty=result["difficulty"],
        concept=result["concept"],
        steps=result["steps"],
        formula=result.get("formula"),
        answer=result["answer"],
        learning_tips=result["learning_tips"]
    )


@router.post("/image")
async def solve_image(
    file: UploadFile = File(...),
    education_level: str = Form(default="high_school"),
    topic_hint: str = Form(default=None),
    db: Session = Depends(get_db)
):
    """Solve a math problem from an uploaded image - NO AUTH REQUIRED"""
    # Validate and process image
    image_service.validate_image(file)
    processed_bytes, mime_type = image_service.process_image(file)
    file_path = image_service.save_image(file, processed_bytes)
    
    # Get solution from Gemini
    result = gemini_service.solve_image(
        image_data=processed_bytes,
        mime_type=mime_type,
        education_level=education_level,
        topic_hint=topic_hint
    )
    
    # Save to history
    question = Question(
        user_id=1,  # Default user for demo
        question_text=f"[Image] {file.filename}",
        uploaded_file=file_path,
        detected_topic=result["topic"],
        difficulty=result["difficulty"],
        concept=result["concept"],
        steps=json.dumps(result["steps"]),
        formula=result.get("formula"),
        answer=result["answer"],
        learning_tips=json.dumps(result["learning_tips"])
    )
    db.add(question)
    db.commit()
    
    return result


@router.post("/pdf")
async def solve_pdf(
    file: UploadFile = File(...),
    education_level: str = Form(default="high_school"),
    page_number: int = Form(default=None),
    db: Session = Depends(get_db)
):
    """Solve math problems from an uploaded PDF - NO AUTH REQUIRED"""
    # Validate PDF
    pdf_service.validate_pdf(file)
    
    # Extract text
    text = pdf_service.extract_text(file, page_number)
    
    # Save PDF
    file_path = pdf_service.save_pdf(file)
    
    # Get solutions from Gemini
    results = gemini_service.solve_pdf_text(text, education_level)
    
    # Save all questions to history
    for result in results:
        question = Question(
            user_id=1,  # Default user for demo
            question_text=text[:500],
            uploaded_file=file_path,
            detected_topic=result["topic"],
            difficulty=result["difficulty"],
            concept=result["concept"],
            steps=json.dumps(result["steps"]),
            formula=result.get("formula"),
            answer=result["answer"],
            learning_tips=json.dumps(result["learning_tips"])
        )
        db.add(question)
    
    db.commit()
    
    return {"solutions": results, "total_questions": len(results)}


@router.post("/image-base64")
def solve_image_base64(
    image_base64: str = Body(...),
    filename: str = Body(default="image.jpg"),
    education_level: str = Body(default="high_school"),
    db: Session = Depends(get_db)
):
    """Solve math problem from base64 image - WEB COMPATIBLE, NO AUTH"""
    try:
        import base64
        image_data = base64.b64decode(image_base64)
        
        # Detect mime type from filename
        mime_type = "image/jpeg"
        if filename.endswith(".png"):
            mime_type = "image/png"
        elif filename.endswith(".webp"):
            mime_type = "image/webp"
        
        # Get solution from Gemini
        result = gemini_service.solve_image(
            image_data=image_data,
            mime_type=mime_type,
            education_level=education_level,
        )
        
        # Save to history
        question = Question(
            user_id=1,
            question_text=f"[Image] {filename}",
            detected_topic=result["topic"],
            difficulty=result["difficulty"],
            concept=result["concept"],
            steps=json.dumps(result["steps"]),
            formula=result.get("formula"),
            answer=result["answer"],
            learning_tips=json.dumps(result["learning_tips"])
        )
        db.add(question)
        db.commit()
        
        return result
        
    except Exception as e:
        raise HTTPException(status_code=400, detail=f"Image processing error: {str(e)}")


@router.post("/pdf-base64")
def solve_pdf_base64(
    pdf_base64: str = Body(...),
    filename: str = Body(default="document.pdf"),
    education_level: str = Body(default="high_school"),
    page_number: int = Body(default=None),
    db: Session = Depends(get_db)
):
    """Solve math problems from base64 PDF - WEB COMPATIBLE, NO AUTH"""
    try:
        import base64
        import io
        from PyPDF2 import PdfReader
        
        pdf_data = base64.b64decode(pdf_base64)
        pdf_file = io.BytesIO(pdf_data)
        reader = PdfReader(pdf_file)
        
        # Extract text
        if page_number is not None:
            if page_number < 1 or page_number > len(reader.pages):
                raise HTTPException(status_code=400, detail="Invalid page number")
            pages = [reader.pages[page_number - 1]]
        else:
            pages = reader.pages
        
        text_parts = []
        for page in pages:
            text = page.extract_text()
            if text:
                text_parts.append(text)
        
        full_text = "\n".join(text_parts)
        
        if not full_text.strip():
            raise HTTPException(status_code=400, detail="Could not extract text from PDF")
        
        # Get solutions
        results = gemini_service.solve_pdf_text(full_text, education_level)
        
        # Save to history
        for result in results:
            question = Question(
                user_id=1,
                question_text=full_text[:500],
                detected_topic=result["topic"],
                difficulty=result["difficulty"],
                concept=result["concept"],
                steps=json.dumps(result["steps"]),
                formula=result.get("formula"),
                answer=result["answer"],
                learning_tips=json.dumps(result["learning_tips"])
            )
            db.add(question)
        
        db.commit()
        
        return {"solutions": results, "total_questions": len(results)}
        
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=400, detail=f"PDF processing error: {str(e)}")