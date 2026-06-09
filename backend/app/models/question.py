from sqlalchemy import Column, Integer, String, Text, DateTime, ForeignKey, func
from sqlalchemy.orm import relationship
from app.database.database import Base


class Question(Base):
    __tablename__ = "questions"
    
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    question_text = Column(Text, nullable=True)
    uploaded_file = Column(String(255), nullable=True)  # File path
    detected_topic = Column(String(50), nullable=True)
    difficulty = Column(String(20), nullable=True)
    concept = Column(Text, nullable=True)
    steps = Column(Text, nullable=True)  # JSON string of steps
    formula = Column(Text, nullable=True)
    answer = Column(Text, nullable=True)
    learning_tips = Column(Text, nullable=True)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    
    # Relationship
    user = relationship("User", back_populates="questions")