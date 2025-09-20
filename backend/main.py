# main.py
import os
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import RedirectResponse, FileResponse
from app.routes import auth_routes, sweet_routes, purchase_routes,users,admin
from app.database import Base, engine


# Create tables
Base.metadata.create_all(bind=engine)

# Detect development mode
DEV_MODE = os.getenv("DEV_MODE", "True") == "True"
REACT_DEV_URL = "http://localhost:5173"
FRONTEND_DIST = os.path.join(os.path.dirname(os.path.abspath(__file__)), "frontend", "dist")

app = FastAPI(title="Sweet Shop API")

# ✅ Fix: allow React frontend
app.add_middleware(
    CORSMiddleware,
    allow_origins=[REACT_DEV_URL],  # React dev server
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# -------- API Routes --------
app.include_router(auth_routes.router, prefix="/auth", tags=["Auth"])
app.include_router(sweet_routes.router, prefix="/sweets", tags=["Sweets"])   # ✅ sweets API
app.include_router(purchase_routes.router, prefix="/inventory", tags=["Inventory"])

app.include_router(users.router)
app.include_router(admin.router)

# -------- Frontend Routes --------
@app.get("/", include_in_schema=False)
@app.get("/{full_path:path}", include_in_schema=False)
def serve_frontend(full_path: str = ""):
    # Avoid redirect for API paths
    if full_path.startswith(("auth", "sweets", "inventory")):
        return {"detail": "API route"}  # let FastAPI handle normally

    if DEV_MODE:
        # Redirect only non-API routes to React dev server
        return RedirectResponse(url=f"{REACT_DEV_URL}/{full_path}")
    else:
        # Serve production build
        index_file = os.path.join(FRONTEND_DIST, "index.html")
        if os.path.exists(index_file):
            return FileResponse(index_file)
        return {"detail": "API is running"}
