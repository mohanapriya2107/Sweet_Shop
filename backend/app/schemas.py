from pydantic import BaseModel, EmailStr
from typing import Optional

# -------- User Schemas --------
class UserCreate(BaseModel):
    username: str
    email: EmailStr
    password: str

class UserLogin(BaseModel):
    email: EmailStr
    password: str

class UserOut(BaseModel):
    id: int
    username: str
    email: EmailStr
    is_admin: bool

    class Config:
        orm_mode = True

# -------- Token Schemas --------
class Token(BaseModel):
    access_token: str
    token_type: str = "bearer"

# -------- Sweet Schemas --------
class SweetBase(BaseModel):
    name: str
    category: str
    price: float
    quantity: int

class SweetCreate(SweetBase):
    pass

class SweetUpdate(BaseModel):
    name: Optional[str]
    category: Optional[str]
    price: Optional[float]
    quantity: Optional[int]

class SweetOut(SweetBase):
    id: int

    class Config:
        orm_mode = True

# -------- Purchase/Restock Schemas --------
class PurchaseCreate(BaseModel):
    sweet_id: int
    quantity: int

class RestockCreate(BaseModel):
    sweet_id: int
    quantity: int
