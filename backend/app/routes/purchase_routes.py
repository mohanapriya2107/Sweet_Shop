from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from app import models, schemas, database

router = APIRouter()
db = database.SessionLocal()

# -------- Purchase sweet --------
@router.post("/purchase")
def purchase_sweet(purchase: schemas.PurchaseCreate, db: Session = Depends(database.get_db)):
    sweet = db.query(models.Sweet).filter(models.Sweet.id == purchase.sweet_id).first()
    if not sweet:
        raise HTTPException(404, "Sweet not found")
    if sweet.quantity < purchase.quantity:
        raise HTTPException(400, "Not enough stock")
    sweet.quantity -= purchase.quantity
    purchase_record = models.Purchase(
        user_id=1,  # For now: default user; later replace with authenticated user_id
        sweet_id=sweet.id,
        quantity=purchase.quantity,
        price_at_purchase=sweet.price
    )
    db.add(purchase_record)
    db.commit()
    db.refresh(purchase_record)
    return {"detail": "Purchase successful", "purchase_id": purchase_record.id}

# -------- Restock sweet (Admin only) --------
@router.post("/restock")
def restock_sweet(restock: schemas.RestockCreate, db: Session = Depends(database.get_db)):
    sweet = db.query(models.Sweet).filter(models.Sweet.id == restock.sweet_id).first()
    if not sweet:
        raise HTTPException(404, "Sweet not found")
    sweet.quantity += restock.quantity
    restock_record = models.Restock(
        admin_id=1,  # For now: default admin user; replace with auth later
        sweet_id=sweet.id,
        quantity=restock.quantity
    )
    db.add(restock_record)
    db.commit()
    db.refresh(restock_record)
    return {"detail": "Restock successful", "restock_id": restock_record.id}
