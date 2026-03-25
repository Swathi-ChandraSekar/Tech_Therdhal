from fastapi import APIRouter
from app.database import get_db_connection

router = APIRouter(
    prefix="/party",
    tags=["Party Analytics"]
)

# ------------------------------------------------
# PARTY COMPARISON (STATIC / AI / TREND BASED)
# ------------------------------------------------
@router.get("/comparison")
def party_comparison(party_a: str, party_b: str):
    return {
        "party_a": party_a,
        "party_b": party_b,
        "trend": f"{party_a} gained 10% support compared to {party_b}"
    }


# ------------------------------------------------
# PARTY MAJORITY (REAL DATA FROM VOTES TABLE)
# ------------------------------------------------
@router.get("/majority/{district}")
def party_majority(district: str):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT party, COUNT(*) AS votes
        FROM votes
        WHERE area = %s
        GROUP BY party
        ORDER BY votes DESC
    """, (district,))

    results = cursor.fetchall()
    cursor.close()
    conn.close()

    if not results:
        return {
            "district": district,
            "message": "No votes found"
        }

    return {
        "district": district,
        "majority_party": results[0]["party"],
        "data": results
    }


router = APIRouter(
    prefix="/analytics",
    tags=["Analytics & Reports"]
)

# ------------------------------------------------
# OVERALL ANALYTICS SUMMARY
# ------------------------------------------------
@router.get("/summary/{area}")
def analytics_summary(area: str):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    # Total votes
    cursor.execute(
        "SELECT COUNT(*) AS total_votes FROM votes WHERE area = %s",
        (area,)
    )
    total_votes = cursor.fetchone()["total_votes"]
    

    # Party-wise votes
    cursor.execute("""
        SELECT party, COUNT(*) AS votes
        FROM votes
        WHERE area = %s
        GROUP BY party
        ORDER BY votes DESC
    """, (area,))
    party_data = cursor.fetchall()

    # Majority party
    majority_party = party_data[0]["party"] if party_data else "N/A"

    cursor.close()
    conn.close()

    return {
        "area": area,
        "total_votes": total_votes,
        "majority_party": majority_party,
        "party_distribution": party_data
    }


# ------------------------------------------------
# AREA-WISE REPORT
# ------------------------------------------------
@router.get("/area-report")
def area_report():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT area, COUNT(*) AS votes
        FROM votes
        GROUP BY area
        ORDER BY votes DESC
    """)

    results = cursor.fetchall()
    cursor.close()
    conn.close()

    return results
