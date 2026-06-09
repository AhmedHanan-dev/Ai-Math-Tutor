import json
import base64
from typing import Optional, Dict, Any
from google import genai
from google.genai import types

from app.config.settings import settings


class GeminiService:
    def __init__(self):
        self.client = genai.Client(api_key=settings.GEMINI_API_KEY)
        self.model = settings.GEMINI_MODEL  # "gemini-2.5-pro" or "gemini-2.0-flash"
        
        # System prompt for math tutoring
        self.system_prompt = """You are an expert math tutor. Your task is to solve math problems step-by-step and explain concepts clearly.
        
        Analyze the given math problem and return a structured JSON response with these fields:
        - topic: The mathematical topic (e.g., "Algebra", "Calculus", "Geometry")
        - difficulty: Difficulty level (e.g., "Elementary", "Middle School", "High School", "Undergraduate", "Graduate")
        - concept: Brief explanation of the underlying mathematical concept
        - steps: Array of step-by-step solution steps (each step as a string)
        - formula: Any key formulas used (LaTeX format if applicable)
        - answer: The final answer
        - learning_tips: Array of tips for understanding this type of problem
        
        Tailor your explanation to the user's education level. Be thorough but appropriate for their level.
        
        Return ONLY valid JSON, no markdown formatting, no extra text."""
    
    def _parse_response(self, text_response: str) -> Dict[str, Any]:
        """Parse and clean JSON response from Gemini"""
        # Clean up markdown code blocks if present
        if "```json" in text_response:
            text_response = text_response.split("```json")[1].split("```")[0]
        elif "```" in text_response:
            text_response = text_response.split("```")[1].split("```")[0]
        
        result = json.loads(text_response.strip())
        
        # Ensure all required fields exist
        required_fields = ["topic", "difficulty", "concept", "steps", "answer", "learning_tips"]
        for field in required_fields:
            if field not in result:
                result[field] = ""
        
        # Ensure lists are actually lists
        if isinstance(result["steps"], str):
            result["steps"] = [result["steps"]]
        if isinstance(result["learning_tips"], str):
            result["learning_tips"] = [result["learning_tips"]]
            
        return result
    
    def _build_prompt(self, question: str, education_level: str, topic_hint: Optional[str] = None) -> str:
        topic_context = f"\nHint: This appears to be related to {topic_hint}." if topic_hint else ""
        
        return f"""Education Level: {education_level}
        Question: {question}{topic_context}
        
        {self.system_prompt}"""
    
    def solve_text(self, question: str, education_level: str = "high_school", topic_hint: Optional[str] = None) -> Dict[str, Any]:
        """Solve a text-based math problem"""
        try:
            prompt = self._build_prompt(question, education_level, topic_hint)
            
            response = self.client.models.generate_content(
                model=self.model,
                contents=prompt,
                config=types.GenerateContentConfig(
                    response_mime_type="application/json",
                    response_schema={
                        "type": "object",
                        "properties": {
                            "topic": {"type": "string"},
                            "difficulty": {"type": "string"},
                            "concept": {"type": "string"},
                            "steps": {"type": "array", "items": {"type": "string"}},
                            "formula": {"type": "string"},
                            "answer": {"type": "string"},
                            "learning_tips": {"type": "array", "items": {"type": "string"}}
                        },
                        "required": ["topic", "difficulty", "concept", "steps", "answer", "learning_tips"]
                    }
                )
            )
            
            return self._parse_response(response.text)
            
        except Exception as e:
            print(f"Gemini error: {e}")
            return {
                "topic": topic_hint or "Unknown",
                "difficulty": "Unknown",
                "concept": "Could not determine concept",
                "steps": ["Error processing solution"],
                "formula": "",
                "answer": "Error",
                "learning_tips": ["Please try rephrasing your question"]
            }
    
    def solve_image(self, image_data: bytes, mime_type: str, education_level: str = "high_school", topic_hint: Optional[str] = None) -> Dict[str, Any]:
        """Solve a math problem from an image"""
        try:
            prompt = f"""Education Level: {education_level}
            Look at this image and solve any math problem you see.
            {self.system_prompt}"""
            
            if topic_hint:
                prompt += f"\nHint: This appears to be related to {topic_hint}."
            
            # Convert bytes to proper format for genai
            image_part = types.Part.from_bytes(
                data=image_data,
                mime_type=mime_type
            )
            
            response = self.client.models.generate_content(
                model=self.model,
                contents=[prompt, image_part],
                config=types.GenerateContentConfig(
                    response_mime_type="application/json",
                    response_schema={
                        "type": "object",
                        "properties": {
                            "topic": {"type": "string"},
                            "difficulty": {"type": "string"},
                            "concept": {"type": "string"},
                            "steps": {"type": "array", "items": {"type": "string"}},
                            "formula": {"type": "string"},
                            "answer": {"type": "string"},
                            "learning_tips": {"type": "array", "items": {"type": "string"}}
                        },
                        "required": ["topic", "difficulty", "concept", "steps", "answer", "learning_tips"]
                    }
                )
            )
            
            return self._parse_response(response.text)
            
        except Exception as e:
            print(f"Gemini vision error: {e}")
            return {
                "topic": topic_hint or "Unknown",
                "difficulty": "Unknown",
                "concept": "Could not process image",
                "steps": ["Error processing image"],
                "formula": "",
                "answer": "Error",
                "learning_tips": ["Please ensure the image is clear and contains a math problem"]
            }
    
    def solve_pdf_text(self, text: str, education_level: str = "high_school") -> list:
        """Solve multiple math problems from extracted PDF text"""
        try:
            prompt = f"""Education Level: {education_level}
            The following text contains one or more math problems. Solve each one and return an array of solutions.
            
            Text: {text}
            
            Return a JSON array where each element has:
            - topic, difficulty, concept, steps, formula, answer, learning_tips
            
            {self.system_prompt}"""
            
            response = self.client.models.generate_content(
                model=self.model,
                contents=prompt,
                config=types.GenerateContentConfig(
                    response_mime_type="application/json",
                    response_schema={
                        "type": "array",
                        "items": {
                            "type": "object",
                            "properties": {
                                "topic": {"type": "string"},
                                "difficulty": {"type": "string"},
                                "concept": {"type": "string"},
                                "steps": {"type": "array", "items": {"type": "string"}},
                                "formula": {"type": "string"},
                                "answer": {"type": "string"},
                                "learning_tips": {"type": "array", "items": {"type": "string"}}
                            },
                            "required": ["topic", "difficulty", "concept", "steps", "answer", "learning_tips"]
                        }
                    }
                )
            )
            
            text_response = response.text
            if "```json" in text_response:
                text_response = text_response.split("```json")[1].split("```")[0]
            elif "```" in text_response:
                text_response = text_response.split("```")[1].split("```")[0]
            
            results = json.loads(text_response.strip())
            
            # Ensure it's a list
            if not isinstance(results, list):
                results = [results]
            
            # Normalize each result
            for result in results:
                required_fields = ["topic", "difficulty", "concept", "steps", "answer", "learning_tips"]
                for field in required_fields:
                    if field not in result:
                        result[field] = ""
                if isinstance(result["steps"], str):
                    result["steps"] = [result["steps"]]
                if isinstance(result["learning_tips"], str):
                    result["learning_tips"] = [result["learning_tips"]]
            
            return results
            
        except Exception as e:
            print(f"PDF solve error: {e}")
            return [{
                "topic": "Unknown",
                "difficulty": "Unknown",
                "concept": "Could not process PDF",
                "steps": ["Error processing PDF content"],
                "formula": "",
                "answer": "Error",
                "learning_tips": ["Please ensure the PDF contains clear math problems"]
            }]


# Singleton instance
gemini_service = GeminiService()