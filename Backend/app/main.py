from fastapi import FastAPI
from app.routes import auth, polls, news
from app.routes import dashboard
from app.routes import news
from app.routes import polls
from app.routes import analytics
from app.routes import issues
from app.routes import usage
from app.routes import politician_dashboard
from app.routes import location


app = FastAPI()  # ⚠️ DO NOT pass docs_url or redoc_url here

@app.get("/")
def root():
    return {"message": "Tech Therthal API Live!"}

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/")
def root():
    return {"message": "Tech-Therthal Backend Running"}

# Register routers
app.include_router(auth.router, prefix="/api/auth", tags=["Auth"])
app.include_router(polls.router, prefix="/api")
app.include_router(news.router)
app.include_router(dashboard.router, prefix="/api")
app.include_router(analytics.router, prefix="/api")
app.include_router(issues.router)
app.include_router(usage.router, prefix="/api")
app.include_router(politician_dashboard.router)
app.include_router(location.router)
