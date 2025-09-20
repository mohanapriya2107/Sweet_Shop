def test_add_update_delete_sweet(test_client):
    # Add sweet
    res = test_client.post("/sweets", json={
        "name": "Chocolate",
        "category": "Candy",
        "price": 2.5,
        "quantity": 20
    })
    assert res.status_code == 200
    sweet_id = res.json()["id"]

    # Update sweet
    res = test_client.put(f"/sweets/{sweet_id}", json={
        "name": "Dark Chocolate",
        "category": "Candy",
        "price": 3.0,
        "quantity": 25
    })
    assert res.status_code == 200
    assert res.json()["name"] == "Dark Chocolate"

    # Delete sweet (admin only)
    admin_token = "fake_admin_token_here"
    res = test_client.delete(f"/sweets/{sweet_id}", headers={"Authorization": f"Bearer {admin_token}"})
    assert res.status_code == 200
