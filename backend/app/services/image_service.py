import os
import uuid
from pathlib import Path
from typing import Tuple
from fastapi import UploadFile, HTTPException
from PIL import Image
import io

from app.config.settings import settings


class ImageService:
    def __init__(self):
        self.upload_dir = Path(settings.UPLOAD_DIR) / "images"
        self.upload_dir.mkdir(parents=True, exist_ok=True)
    
    def validate_image(self, file: UploadFile) -> None:
        """Validate uploaded image"""
        # Check file type
        if file.content_type not in settings.ALLOWED_IMAGE_TYPES:
            raise HTTPException(
                status_code=400,
                detail=f"Invalid file type. Allowed: {settings.ALLOWED_IMAGE_TYPES}"
            )
        
        # Check file size (read first chunk)
        content = file.file.read()
        file.file.seek(0)  # Reset pointer
        
        if len(content) > settings.MAX_FILE_SIZE:
            raise HTTPException(
                status_code=400,
                detail=f"File too large. Max size: {settings.MAX_FILE_SIZE / 1024 / 1024}MB"
            )
    
    def process_image(self, file: UploadFile) -> Tuple[bytes, str]:
        """Process and optimize image"""
        content = file.file.read()
        
        # Open with PIL to verify it's a valid image
        try:
            img = Image.open(io.BytesIO(content))
            img.verify()  # Verify it's a valid image
        except Exception:
            raise HTTPException(status_code=400, detail="Invalid image file")
        
        # Re-open for processing
        file.file.seek(0)
        img = Image.open(io.BytesIO(content))
        
        # Convert to RGB if necessary
        if img.mode in ('RGBA', 'P'):
            img = img.convert('RGB')
        
        # Resize if too large (max 2048px for Gemini)
        max_size = 2048
        if max(img.size) > max_size:
            ratio = max_size / max(img.size)
            new_size = tuple(int(dim * ratio) for dim in img.size)
            img = img.resize(new_size, Image.Resampling.LANCZOS)
        
        # Save optimized image
        output = io.BytesIO()
        img.save(output, format='JPEG', quality=85)
        processed_bytes = output.getvalue()
        
        return processed_bytes, 'image/jpeg'
    
    def save_image(self, file: UploadFile, processed_bytes: bytes) -> str:
        """Save image to disk and return path"""
        ext = "jpg"
        filename = f"{uuid.uuid4()}.{ext}"
        file_path = self.upload_dir / filename
        
        with open(file_path, "wb") as f:
            f.write(processed_bytes)
        
        return str(file_path)


# Singleton instance
image_service = ImageService()