from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from app.database import get_db_connection
from app.services.ai_service import score_issue

router = APIRouter(prefix="/issues", tags=["Issues"])

# ---------------------------
# REQUEST MODEL
# ---------------------------
class IssueCreate(BaseModel):
    citizen_id: int
    title: str
    description: str
    category: str
    area: str
    severity: str
    latitude: float
    longitude: float


# ---------------------------
# REPORT ISSUE (Citizen)
# ---------------------------
@router.post("/report")
def report_issue(payload: IssueCreate):
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)

        # AI priority scoring
        ai_result = score_issue(payload.description)
        ai_priority = ai_result.get("ai_priority", "Medium Impact")

        cursor.execute(
            """
            INSERT INTO issues
            (citizen_id, title, description, category, area,
             severity, ai_priority, latitude, longitude)
            VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s)
            """,
            (
                payload.citizen_id,
                payload.title,
                payload.description,
                payload.category,
                payload.area,
                payload.severity,
                ai_priority,
                payload.latitude,
                payload.longitude
            )
        )

        conn.commit()

        return {
            "message": "Issue reported successfully",
            "ai_priority": ai_priority
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

    finally:
        cursor.close()
        conn.close()


# ---------------------------
# GET ISSUES BY AREA (Politician)
# ---------------------------
@router.get("/area/{area_name}")
def get_issues_by_area(area_name: str):
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.execute(
            """
            SELECT 
                id,
                title,
                description,
                category,
                area,
                severity,
                ai_priority,
                latitude,
                longitude,
                created_at
            FROM issues
            WHERE area = %s
            ORDER BY created_at DESC
            """,
            (area_name,)
        )

        issues = cursor.fetchall()
        return issues

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

    finally:
        cursor.close()
        conn.close()