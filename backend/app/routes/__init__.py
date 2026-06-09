from fastapi import APIRouter
from app.routes import auth, solve, history, help

api_router = APIRouter(prefix="/api/v1")

api_router.include_router(auth.router, prefix="/auth", tags=["Authentication"])
api_router.include_router(solve.router, prefix="/solve", tags=["AI Solver"])
api_router.include_router(history.router, prefix="/history", tags=["History"])
api_router.include_router(help.router, prefix="/help", tags=["Help Center"])