import os
import requests
from typing import Any, Dict

AI_BASE_URL = os.getenv("AI_SERVICE_URL", "http://192.168.1.45:8001")  # override via env
REQUEST_TIMEOUT = 10


def summarize_news(text: str, max_length: int = 80) -> Dict[str, Any]:
    """Call the AI service to summarize news text and return the JSON response."""
    url = f"{AI_BASE_URL}/ai/summarize-news"
    payload = {"text": text, "max_length": max_length, "min_length": 30}
    resp = requests.post(url, json=payload, timeout=REQUEST_TIMEOUT)
    resp.raise_for_status()
    return resp.json()


def score_issue(issue_text: str) -> Dict[str, Any]:
    """Call the AI service to score an issue description."""
    url = f"{AI_BASE_URL}/ai/score-issue"
    payload = {"issue": issue_text}
    resp = requests.post(url, json=payload, timeout=REQUEST_TIMEOUT)
    resp.raise_for_status()
    return resp.json()


def detect_fake_vote(vote_data: Dict[str, Any]) -> Dict[str, Any]:
    """Send vote data to the AI service and return its analysis."""
    url = f"{AI_BASE_URL}/ai/detect-fake-vote"
    resp = requests.post(url, json=vote_data, timeout=REQUEST_TIMEOUT)
    resp.raise_for_status()
    return resp.json()


def predict_votes(data: Dict[str, Any]) -> Dict[str, Any]:
    """Request vote prediction from the AI service."""
    url = f"{AI_BASE_URL}/ai/predict-votes"
    resp = requests.post(url, json=data, timeout=REQUEST_TIMEOUT)
    resp.raise_for_status()
    return resp.json()
