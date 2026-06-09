import io
import re
from pathlib import Path
from typing import List, Optional
from fastapi import UploadFile, HTTPException
from PyPDF2 import PdfReader

from app.config.settings import settings


class PDFService:
    def __init__(self):
        self.upload_dir = Path(settings.UPLOAD_DIR) / "pdfs"
        self.upload_dir.mkdir(parents=True, exist_ok=True)
    
    def validate_pdf(self, file: UploadFile) -> None:
        """Validate uploaded PDF"""
        if file.content_type != settings.ALLOWED_PDF_TYPE:
            raise HTTPException(
                status_code=400,
                detail=f"Invalid file type. Only PDF files allowed"
            )
        
        content = file.file.read()
        file.file.seek(0)
        
        if len(content) > settings.MAX_FILE_SIZE:
            raise HTTPException(
                status_code=400,
                detail=f"File too large. Max size: {settings.MAX_FILE_SIZE / 1024 / 1024}MB"
            )
    
    def extract_text(self, file: UploadFile, page_number: Optional[int] = None) -> str:
        """Extract text from PDF"""
        try:
            content = file.file.read()
            pdf_file = io.BytesIO(content)
            reader = PdfReader(pdf_file)
            
            if page_number is not None:
                if page_number < 1 or page_number > len(reader.pages):
                    raise HTTPException(
                        status_code=400,
                        detail=f"Invalid page number. PDF has {len(reader.pages)} pages"
                    )
                pages = [reader.pages[page_number - 1]]
            else:
                pages = reader.pages
            
            text_parts = []
            for page in pages:
                text = page.extract_text()
                if text:
                    text_parts.append(text)
            
            full_text = "\n".join(text_parts)
            
            # Clean up text
            full_text = re.sub(r'\s+', ' ', full_text).strip()
            
            if not full_text:
                raise HTTPException(
                    status_code=400,
                    detail="Could not extract text from PDF. The PDF might be scanned images."
                )
            
            return full_text
            
        except HTTPException:
            raise
        except Exception as e:
            raise HTTPException(status_code=400, detail=f"Error reading PDF: {str(e)}")
    
    def extract_questions(self, text: str) -> List[str]:
        """Split text into individual questions"""
        # Common patterns for question separation
        patterns = [
            r'(?=\d+[\.\)]\s)',  # Numbered questions: 1. or 1)
            r'(?=Question\s+\d+)',  # "Question 1" format
            r'(?=\n\s*\n)',  # Double newline
        ]
        
        questions = []
        for pattern in patterns:
            parts = re.split(pattern, text)
            if len(parts) > 1:
                questions = [p.strip() for p in parts if len(p.strip()) > 10]
                break
        
        # If no patterns matched, treat entire text as one question
        if not questions:
            questions = [text]
        
        return questions
    
    def save_pdf(self, file: UploadFile) -> str:
        """Save PDF to disk"""
        import uuid
        
        ext = "pdf"
        filename = f"{uuid.uuid4()}.{ext}"
        file_path = self.upload_dir / filename
        
        content = file.file.read()
        with open(file_path, "wb") as f:
            f.write(content)
        
        return str(file_path)


# Singleton instance
pdf_service = PDFService()