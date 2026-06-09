# app/utils/exceptions.py
from fastapi import HTTPException, status


class MathTutorException(HTTPException):
    """Base exception for Math Tutor API"""
    def __init__(self, status_code: int, detail: str):
        super().__init__(status_code=status_code, detail=detail)


class ValidationError(MathTutorException):
    """Validation error"""
    def __init__(self, detail: str):
        super().__init__(status.HTTP_400_BAD_REQUEST, detail)


class AuthenticationError(MathTutorException):
    """Authentication error"""
    def __init__(self, detail: str = "Authentication failed"):
        super().__init__(status.HTTP_401_UNAUTHORIZED, detail)


class NotFoundError(MathTutorException):
    """Resource not found"""
    def __init__(self, detail: str = "Resource not found"):
        super().__init__(status.HTTP_404_NOT_FOUND, detail)


class GeminiAPIError(MathTutorException):
    """Gemini API error"""
    def __init__(self, detail: str = "AI service error"):
        super().__init__(status.HTTP_503_SERVICE_UNAVAILABLE, detail)