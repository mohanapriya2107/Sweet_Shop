from fastapi import APIRouter, Depends, HTTPException,Query
from sqlalchemy.orm import Session
from app.database import get_db
from app.models import Sweet, Purchase,User
from app.schemas import SweetCreate, SweetUpdate,SweetOut
from fastapi.security import OAuth2PasswordBearer
from app.auth import get_current_user  # utility to get logged-in user

from sqlalchemy import and_, or_


router = APIRouter()

# GET all sweets
@router.get("/", response_model=list[SweetOut])
def get_sweets(db: Session = Depends(get_db)):
    sweets = db.query(Sweet).all()
    return sweets

# PURCHASE a sweet
@router.post("/{sweet_id}/purchase")
def purchase_sweet(
    sweet_id: int,
    quantity: int = 1,
    db: Session = Depends(get_db),
    current_user: int = None  # optional, if user is logged in
):
    # Get sweet
    sweet = db.query(Sweet).filter(Sweet.id == sweet_id).first()
    if not sweet:
        raise HTTPException(status_code=404, detail="Sweet not found")
    if sweet.quantity < quantity:
        raise HTTPException(status_code=400, detail="Not enough stock")

    # Reduce stock
    sweet.quantity -= quantity

    # Store purchase in purchases table
    purchase = Purchase(
        user_id=current_user.id if current_user else None,
        sweet_id=sweet.id,
        quantity=quantity,
        price_at_purchase=sweet.price
    )
    db.add(purchase)
    db.commit()

    return {"message": f"Purchased {quantity} {sweet.name}(s)"}


# -------------------- SEARCH SWEETS --------------------
@router.get("/search", response_model=list[SweetOut])
def search_sweets(
    name: str | None = Query(None, description="Partial name match"),
    category: str | None = Query(None, description="Exact category match"),
    min_price: float | None = Query(None, description="Minimum price"),
    max_price: float | None = Query(None, description="Maximum price"),
    db: Session = Depends(get_db)
):
    query = db.query(Sweet)

    # Name search (case-insensitive)
    if name:
        query = query.filter(Sweet.name.ilike(f"%{name}%"))

    # Category filter
    if category:
        query = query.filter(Sweet.category == category)

    # Price range filter
    if min_price is not None:
        query = query.filter(Sweet.price >= min_price)
    if max_price is not None:
        query = query.filter(Sweet.price <= max_price)

    results = query.all()
    if not results:
        raise HTTPException(status_code=404, detail="No sweets found matching criteria")

    return results


# ADD new sweet (any user)
@router.post("/add", response_model=SweetOut)
def add_sweet(sweet: SweetCreate, db: Session = Depends(get_db)):
    new_sweet = Sweet(
        name=sweet.name,
        category=sweet.category,
        price=sweet.price,
        quantity=sweet.quantity
    )
    db.add(new_sweet)
    db.commit()
    db.refresh(new_sweet)
    return new_sweet


# UPDATE sweet (any user)
@router.put("/{sweet_id}", response_model=SweetOut)
def update_sweet(sweet_id: int, sweet: SweetUpdate, db: Session = Depends(get_db)):
    db_sweet = db.query(Sweet).filter(Sweet.id == sweet_id).first()
    if not db_sweet:
        raise HTTPException(status_code=404, detail="Sweet not found")
    for key, value in sweet.dict(exclude_unset=True).items():
        setattr(db_sweet, key, value)
    db.commit()
    db.refresh(db_sweet)
    return db_sweet

# DELETE sweet (Admin only)
@router.delete("/{sweet_id}")
def delete_sweet(sweet_id: int, db: Session = Depends(get_db)):
    sweet = db.query(Sweet).filter(Sweet.id == sweet_id).first()
    if not sweet:
        raise HTTPException(status_code=404, detail="Sweet not found")
    db.delete(sweet)
    db.commit()
    return {"detail": "Sweet deleted successfully"}

@router.post("/{sweet_id}/restock")
def restock_sweet(sweet_id: int, amount: int = 1, db: Session = Depends(get_db)):
    """
    Increase the quantity of a sweet by `amount`.
    Default `amount` is 1 if not provided.
    """
    sweet = db.query(Sweet).filter(Sweet.id == sweet_id).first()
    if not sweet:
        raise HTTPException(status_code=404, detail="Sweet not found")
    
    sweet.quantity += amount
    db.commit()
    db.refresh(sweet)
    return {"detail": f"{sweet.name} restocked successfully", "new_quantity": sweet.quantity}

