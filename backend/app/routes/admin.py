from fastapi import APIRouter, HTTPException, Depends
from pydantic import BaseModel
from sqlalchemy.orm import Session
from app.database import get_db
from app.models import Admin, Sweet
from passlib.context import CryptContext
from jose import jwt
from fastapi.security import OAuth2PasswordBearer

router = APIRouter(prefix="/admin")

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")
SECRET_KEY = "your-secret-key"
ALGORITHM = "HS256"

oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/admin/login")

class AdminLogin(BaseModel):
    email: str
    password: str

@router.post("/login")  # final path: POST /admin/login
def admin_login(data: AdminLogin, db: Session = Depends(get_db)):
    admin = db.query(Admin).filter(Admin.email == data.email).first()
    if not admin:
        raise HTTPException(status_code=401, detail="Admin not found")
    if not pwd_context.verify(data.password, admin.password):
        raise HTTPException(status_code=401, detail="Incorrect password")
    token_data = {"sub": admin.email}
    token = jwt.encode(token_data, SECRET_KEY, algorithm=ALGORITHM)
    return {"access_token": token, "token_type": "bearer"}


# Get current admin
def get_current_admin(token: str = Depends(oauth2_scheme)):
    try:
        payload = jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
        email = payload.get("sub")
        if email is None:
            raise HTTPException(status_code=401, detail="Invalid token")
        return email
    except:
        raise HTTPException(status_code=401, detail="Invalid token")

# Fetch sweets (admin)
@router.get("/sweets")
def admin_get_sweets(current_admin: str = Depends(get_current_admin), db: Session = Depends(get_db)):
    return db.query(Sweet).all()

# Delete sweet (admin)
@router.delete("/sweets/{sweet_id}")
def admin_delete_sweet(sweet_id: int, current_admin: str = Depends(get_current_admin), db: Session = Depends(get_db)):
    sweet = db.query(Sweet).filter(Sweet.id == sweet_id).first()
    if not sweet:
        raise HTTPException(status_code=404, detail="Sweet not found")
    db.delete(sweet)
    db.commit()
    return {"detail": "Sweet deleted successfully"}
