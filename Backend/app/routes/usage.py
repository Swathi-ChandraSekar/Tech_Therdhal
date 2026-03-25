from fastapi import APIRouter

router = APIRouter()

@router.get("/citizen/usage/{citizen_id}")
def citizen_usage(citizen_id: int):
    return {
        "citizen_id": citizen_id,
        "polls_voted": 1,
        "issues_reported": 1,
        "news_read": 3
    }
