from fastapi import APIRouter
from app.services.news_service import fetch_and_summarize_news

router = APIRouter(prefix="/api/news", tags=["Political News"])

@router.get("/political")
def get_political_news():
    news_data = fetch_and_summarize_news()

    return {
        "status": "success",
        "count": len(news_data),
        "news": news_data
    }
