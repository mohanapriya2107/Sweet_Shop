def test_register_and_login(test_client):
    # Register
    res = test_client.post("/auth/register", json={
        "email": "testuser@example.com",
        "password": "password123"
    })
    assert res.status_code == 200
    assert "access_token" in res.json()

    # Login
    res = test_client.post("/auth/login", json={
        "email": "testuser@example.com",
        "password": "password123"
    })
    assert res.status_code == 200
    data = res.json()
    assert "access_token" in data
