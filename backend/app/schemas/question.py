from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import datetime


class QuestionCreate(BaseModel):
    question_text: Optional[str] = None
    uploaded_file: Optional[str] = None


class QuestionResponse(BaseModel):
    id: int
    user_id: int
    question_text: Optional[str]
    uploaded_file: Optional[str]
    detected_topic: Optional[str]
    difficulty: Optional[str]
    concept: Optional[str]
    steps: Optional[str]
    formula: Optional[str]
    answer: Optional[str]
    learning_tips: Optional[str]
    created_at: datetime
    
    class Config:
        from_attributes = True


class TextSolveRequest(BaseModel):
    question: str = Field(..., min_length=1, max_length=5000, description="Math problem text")
    education_level: Optional[str] = Field(default="high_school", description="User's education level")
    topic_hint: Optional[str] = Field(default=None, description="Optional topic hint")


class TextSolveResponse(BaseModel):
    topic: str
    difficulty: str
    concept: str
    steps: List[str]
    formula: Optional[str]
    answer: str
    learning_tips: List[str]


class ImageSolveRequest(BaseModel):
    education_level: Optional[str] = Field(default="high_school")
    topic_hint: Optional[str] = None


class PDFSolveRequest(BaseModel):
    education_level: Optional[str] = Field(default="high_school")
    page_number: Optional[int] = Field(default=None, description="Specific page to process")