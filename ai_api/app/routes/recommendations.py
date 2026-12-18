from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field

router = APIRouter(prefix="/recommendations", tags=["recommendations"])


class RecommendationRequest(BaseModel):
    user_id: str
    preferred_genres: list[str] = Field(default_factory=list)
    preferred_platforms: list[str] = Field(default_factory=list)
    limit: int = Field(default=10, ge=1, le=50)


@router.post("/predict")
def predict_recommendations(payload: RecommendationRequest) -> dict:
    # Placeholder until Week 6-10 trained ML/NN models are loaded from ai_engine/models.
    if not payload.user_id.strip():
        raise HTTPException(status_code=400, detail="user_id is required")
    return {
        "user_id": payload.user_id,
        "model_version": "untrained-stub",
        "recommendations": [],
        "message": "Train models in ai_engine/ and mount them into /app/models.",
    }
