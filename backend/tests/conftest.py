import pytest
from fastapi.testclient import TestClient
from main import app
from app.database import Base, engine, get_db
from sqlalchemy.orm import sessionmaker

# Create a new session for tests
TestingSessionLocal = sessionmaker(bind=engine, autoflush=False, autocommit=False)

@pytest.fixture(scope="module")
def test_client():
    Base.metadata.create_all(bind=engine)  # create tables
    client = TestClient(app)
    yield client
    Base.metadata.drop_all(bind=engine)  # clean up

@pytest.fixture(scope="function")
def db_session():
    session = TestingSessionLocal()
    try:
        yield session
    finally:
        session.close()
