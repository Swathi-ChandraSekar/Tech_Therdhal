# app/ai_client.py
import httpx
import os
from typing import List, Dict, Any
from pydantic import BaseModel
AI_SERVICE_URL = os.getenv("AI_SERVICE_URL", "http://127.0.0.1:8001")
TIMEOUT = 15.0

class AISummarizeResponse(BaseModel):
    summary: str
    used_fallback: bool

class AIIssueResponse(BaseModel):
    priority: str
    score: float

class AIFakeVoteResponse(BaseModel):
    is_suspicious: bool
    risk_score: float
    reason: str

# ... (other response models below)

async def get_ai_client():
    return httpx.AsyncClient(base_url=AI_SERVICE_URL, timeout=TIMEOUT)

# 1) News summarization
async def ai_summarize_news(text: str, max_length: int = 80) -> str:
    payload = {"text": text, "max_length": max_length, "min_length": 30}
    async with get_ai_client() as client:
        resp = await client.post("/ai/summarize-news", json=payload)
        resp.raise_for_status()
        data = AISummarizeResponse(**resp.json())
        return data.summary

# 2) Issue scoring
async def ai_score_issue(category: str, description: str, area: str) -> Dict[str, Any]:
    payload = {"category": category, "description": description, "area": area}
    async with get_ai_client() as client:
        resp = await client.post("/ai/score-issue", json=payload)
        resp.raise_for_status()
        return resp.json()

# 3) Fake vote detection
async def ai_detect_fake_vote(
    user_id: str,
    poll_id: str,
    ip_address: str,
    device_id: str,
    timestamp: str,
    recent_votes_from_ip: int = 0,
    recent_votes_from_device: int = 0
) -> Dict[str, Any]:
    payload = {
        "user_id": user_id,
        "poll_id": poll_id,
        "ip_address": ip_address,
        "device_id": device_id,
        "timestamp": timestamp,
        "recent_votes_from_ip": recent_votes_from_ip,
        "recent_votes_from_device": recent_votes_from_device,
        "location": "Tambaram",  # from user profile
        "typical_location": "Tambaram"
    }
    async with get_ai_client() as client:
        resp = await client.post("/ai/detect-fake-vote", json=payload)
        resp.raise_for_status()
        return resp.json()
