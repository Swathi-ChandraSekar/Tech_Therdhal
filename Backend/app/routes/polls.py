from fastapi import APIRouter
from app.services.ai_service import detect_fake_vote

router = APIRouter()

poll_results = {}

# ---------------------------
# CITIZEN VOTE
# ---------------------------
@router.post("/polls/vote")
def vote_poll(citizen_id: int, poll_id: int, option: str):
    ai_check = detect_fake_vote({
        "citizen_id": citizen_id,
        "poll_id": poll_id
    })

    if ai_check.get("fake"):
        return {"error": "Fake vote detected"}

    if poll_id not in poll_results:
        poll_results[poll_id] = {}

    if option not in poll_results[poll_id]:
        poll_results[poll_id][option] = 0

    poll_results[poll_id][option] += 1

    return {
        "message": "Vote submitted successfully"
    }


# ---------------------------
# POLITICIAN VIEW RESULTS
# ---------------------------
@router.get("/polls/results")
def get_poll_results():
    if 1 not in poll_results:
        return []

    raw_results = poll_results[1]
    total_votes = sum(raw_results.values())

    party_map = {
        "A": "DMK",
        "B": "AIADMK",
        "C": "BJP"
    }

    results = []
    for k, v in raw_results.items():
        results.append({
            "option": party_map.get(k, k),
            "votes": v
        })

    return [
        {
            "question": "Which party do you support?",
            "results": results,
            "total_votes": total_votes
        }
    ]