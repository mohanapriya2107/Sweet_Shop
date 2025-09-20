# -*- coding: utf-8 -*-

from sqlalchemy.orm import Session
from app.database import SessionLocal, engine, Base
from app.models import Admin
from app.utils.security import hash_password

Base.metadata.create_all(bind=engine)  # ensure tables exist

def create_admin(email: str, password: str):
    db: Session = SessionLocal()
    hashed = hash_password(password)
    admin = Admin(email=email, password=hashed)
    db.add(admin)
    db.commit()
    db.refresh(admin)
    db.close()
    print(f"Admin created: {email}")

if __name__ == "__main__":
    email = input("Enter admin email: ")
    password = input("Enter admin password: ")
    create_admin(email, password)
