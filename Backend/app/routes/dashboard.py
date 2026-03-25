from fastapi import APIRouter, HTTPException
from app.database import get_db_connection

router = APIRouter()

# Existing citizen dashboard route
@router.get("/citizen/dashboard/{citizen_id}")
def citizen_dashboard(citizen_id: int):
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute(
        "SELECT id, name, district FROM citizens WHERE id = %s",
        (citizen_id,)
    )

    citizen = cursor.fetchone()

    if citizen is None:
        raise HTTPException(status_code=404, detail="Citizen not found")

    return {
        "citizen_id": citizen["id"],
        "citizen": {
            "name": citizen["name"],
            "district": citizen["district"]
        },
        "dashboard_cards": [
            "Political Knowledge",
            "Local Party Majority",
            "Party Comparison",
            "Online Polling",
            "Issue Reporting",
            "Usage Graph",
            "Profile & Settings"
        ]
    }

# NEW: citizens locations route for map
@router.get("/citizens/locations")
def get_citizens_locations():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT name, district, latitude, longitude FROM citizens")
    data = cursor.fetchall()
    cursor.close()
    conn.close()
    return {"citizens": data}
