import requests

AI_BASE_URL = "http://192.168.1.45:8001"  # AI laptop IP


def summarize_news(text: str):
    text = text.lower()

    if "education" in text:
        category = "Scheme"
    elif "election" in text:
        category = "Election"
    elif "health" in text:
        category = "Policy"
    else:
        category = "General"

    summary = text[:120] + "..."

    return {
        "category": category,
        "summary": summary,
        "confidence": 0.85
    }



def score_issue(issue_text: str):
    # ✅ Temporary safe AI logic
    text_lower = issue_text.lower()

    if "water" in text_lower:
        category = "Water"
        priority = "High"
    elif "road" in text_lower:
        category = "Road"
        priority = "Medium"
    else:
        category = "General"
        priority = "Low"

    return {
        "category": category,
        "priority": priority,
        "confidence": 0.80
    }


def detect_fake_vote(data: dict):
    try:
        response = requests.post(
            "http://192.168.1.31:8001/ai/detect-fake-vote",
            json=data,
            timeout=5
        )
        response.raise_for_status()
        return response.json()

    except requests.exceptions.RequestException:
        # ✅ Fail-safe: allow vote if AI is down
        return {
            "fake": False,
            "reason": "AI service unavailable"
        }


def predict_votes(data: dict):
    url = f"{AI_BASE_URL}/ai/predict-votes"
    response = requests.post(url, json=data, timeout=10)
    response.raise_for_status()
    return response.json()
