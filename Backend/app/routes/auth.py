from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from app.database import get_db_connection
from app.utils.jwt import create_token

router = APIRouter()

# ---------------------------
# CITIZEN LOGIN
# ---------------------------
@router.post("/citizen/login")
def citizen_login(voter_id: str, dob: str):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(
        "SELECT * FROM citizens WHERE voter_id=%s AND dob=%s",
        (voter_id, dob)
    )
    citizen = cursor.fetchone()

    cursor.close()
    conn.close()

    if not citizen:
        raise HTTPException(status_code=401, detail="Invalid Voter ID or DOB")

    token = create_token({
        "user_id": citizen["id"],
        "role": "citizen",
        "district": citizen["district"]
    })

    return {
        "message": "Citizen login successful",
        "token": token
    }

# ---------------------------
# POLITICIAN LOGIN
# ---------------------------

@router.post("/politician/login")
def politician_login(mla_id: str, password: str):
    print("INPUT MLA:", mla_id)
    print("INPUT PASSWORD:", password)

    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(
        "SELECT * FROM politicians WHERE mla_id=%s",
        (mla_id,)
    )
    politician = cursor.fetchone()
    print("DB RECORD:", politician)

    cursor.close()
    conn.close()

    if not politician or politician["password"] != password:
        raise HTTPException(status_code=401, detail="Invalid MLA ID or Password")

    token = create_token({
        "user_id": politician["id"],
        "role": "politician"
    })

    return {
        "message": "Politician login successful",
        "token": token
    }