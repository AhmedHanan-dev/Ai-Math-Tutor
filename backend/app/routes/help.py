from fastapi import APIRouter
from fastapi import HTTPException
router = APIRouter()


HELP_CONTENT = {
    "title": "AI Math Tutor - Help Center",
    "sections": [
        {
            "id": "getting_started",
            "title": "Getting Started",
            "content": "Welcome to AI Math Tutor! This app helps you solve math problems from elementary to university level."
        },
        {
            "id": "solve_text",
            "title": "How to Solve Text Questions",
            "content": "1. Go to the Solver tab\n2. Select 'Type' option\n3. Enter your math problem in the text field\n4. Select your education level\n5. Tap 'Solve Problem'\n6. View step-by-step solution",
            "tips": [
                "Be clear and specific in your question",
                "Use standard math notation (e.g., x^2 for x squared)",
                "Include all given information"
            ]
        },
        {
            "id": "solve_image",
            "title": "How to Upload Images",
            "content": "1. Go to the Solver tab\n2. Select 'Camera' or 'Upload'\n3. Take a photo or select an image\n4. Ensure the problem is clearly visible\n5. Tap 'Solve'",
            "supported_formats": ["JPEG", "PNG", "WebP"],
            "tips": [
                "Use good lighting",
                "Keep the problem centered",
                "Avoid shadows and glare",
                "Make sure text is readable"
            ]
        },
        {
            "id": "solve_pdf",
            "title": "How to Upload PDFs",
            "content": "1. Go to the Solver tab\n2. Select 'Upload' then choose PDF\n3. Select the PDF file\n4. Optionally specify a page number\n5. Tap 'Solve'",
            "supported_formats": ["PDF"],
            "tips": [
                "Ensure PDF contains text (not just scanned images)",
                "Specify page number for faster processing",
                "Large PDFs may take longer to process"
            ]
        },
        {
            "id": "ai_explanations",
            "title": "How AI Explanations Work",
            "content": "Our AI analyzes your problem and provides tailored explanations based on your education level.",
            "features": [
                "Step-by-step solutions",
                "Concept explanations",
                "Formula references",
                "Learning tips",
                "Difficulty assessment"
            ],
            "tips": [
                "Select correct education level for best results",
                "Review concept explanations to understand better",
                "Check learning tips for similar problems"
            ]
        },
        {
            "id": "history",
            "title": "Viewing History",
            "content": "All your solved problems are saved automatically.",
            "features": [
                "View past solutions",
                "Review concepts",
                "Track progress",
                "Delete items"
            ]
        },
        {
            "id": "education_levels",
            "title": "Education Levels",
            "content": "Choose the level that matches your current studies:",
            "levels": [
                {"name": "Elementary School", "grades": "Grades 1-5"},
                {"name": "Middle School", "grades": "Grades 6-8"},
                {"name": "High School", "grades": "Grades 9-12"},
                {"name": "Undergraduate", "grades": "University"},
                {"name": "Graduate", "grades": "Masters/PhD"}
            ]
        },
        {
            "id": "topics",
            "title": "Supported Topics",
            "content": "We support a wide range of mathematical topics:",
            "topics": [
                "Algebra", "Geometry", "Trigonometry", "Calculus",
                "Statistics", "Linear Algebra", "Discrete Mathematics",
                "Differential Equations", "Numerical Methods"
            ]
        },
        {
            "id": "troubleshooting",
            "title": "Troubleshooting",
            "content": "Common issues and solutions:",
            "issues": [
                {
                    "problem": "Image not recognized",
                    "solution": "Ensure image is clear, well-lit, and contains only the math problem"
                },
                {
                    "problem": "PDF extraction failed",
                    "solution": "PDF might contain scanned images. Try converting to text first."
                },
                {
                    "problem": "Wrong solution",
                    "solution": "Check if question was entered correctly. Try rephrasing."
                },
                {
                    "problem": "App is slow",
                    "solution": "Check internet connection. Large files may take longer."
                }
            ]
        },
        {
            "id": "contact",
            "title": "Contact Support",
            "content": "Need more help? Contact us at support@aimathtutor.com"
        }
    ]
}


@router.get("/")
def get_help():
    """Get help center content"""
    return HELP_CONTENT


@router.get("/section/{section_id}")
def get_help_section(section_id: str):
    """Get specific help section"""
    section = next(
        (s for s in HELP_CONTENT["sections"] if s["id"] == section_id),
        None
    )
    if not section:
        raise HTTPException(status_code=404, detail="Section not found")
    return section