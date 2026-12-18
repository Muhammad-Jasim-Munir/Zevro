from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routes.health import router as health_router
from app.routes.recommendations import router as recommendations_router

app = FastAPI(
    title="Zevro AI Recommendation API",
    version="0.1.0",
    description="Inference API for Zevro game recommendations.",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(health_router)
app.include_router(recommendations_router, prefix="/api/v1")
