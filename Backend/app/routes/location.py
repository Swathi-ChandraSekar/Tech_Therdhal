from fastapi import APIRouter, HTTPException
from app.database import get_db_connection

router = APIRouter()

@router.get("/citizen/location/{citizen_id}")
def get_citizen_location(citizen_id: int):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(
        
        "SELECT district, latitude, longitude FROM citizens WHERE id = %s",
        (citizen_id,)
    )

    data = cursor.fetchone()

    if not data:
        raise HTTPException(status_code=404, detail="Citizen not found")

    return data
