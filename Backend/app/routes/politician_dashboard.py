from fastapi import APIRouter
from app.database import get_db_connection

router = APIRouter(prefix="/politician", tags=["Politician Dashboard"])

# -------------------------------------------------
# 1️⃣ PARTY SELECTION API
# -------------------------------------------------
@router.get("/parties")
def get_parties():
    conn = get_db_connection()
    cursor = conn.cursor()

    cursor.execute("SELECT DISTINCT party FROM votes")
    parties = [row[0] for row in cursor.fetchall()]

    conn.close()
    return parties


# -------------------------------------------------
# 2️⃣ AREA-WISE VOTES API
# -------------------------------------------------
@router.get("/area-votes")
def area_wise_votes(party: str):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT area, COUNT(*) AS votes
        FROM votes
        WHERE party = %s
        GROUP BY area
    """, (party,))

    data = cursor.fetchall()
    conn.close()
    return data


# -------------------------------------------------
# 3️⃣ PARTY COMPARISON API
# -------------------------------------------------
@router.get("/party-comparison")
def party_comparison(area: str):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT party, COUNT(*) AS votes
        FROM votes
        WHERE area = %s
        GROUP BY party
    """, (area,))

    data = cursor.fetchall()
    conn.close()
    return data
