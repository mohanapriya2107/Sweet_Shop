from passlib.context import CryptContext

pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

def hash_password(password: str) -> str:
    return pwd_context.hash(password)

def verify_password(plain_password: str, hashed_password: str) -> bool:
    return pwd_context.verify(plain_password, hashed_password)
from passlib.hash import bcrypt
print(hash_password("21072004"))

hashed = "$2b$12$pZyPVQLTsPzYPNuvAylNrOci9ZrUbHJYoEa2GeJijYriTA09PjSM6"
print(bcrypt.verify("21072004", hashed))  # Should print True
