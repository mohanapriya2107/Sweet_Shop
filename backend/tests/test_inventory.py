def test_purchase_and_restock(test_client):
    # Add sweet first
    res = test_client.post("/sweets", json={
        "name": "Lollipop",
        "category": "Candy",
        "price": 1.5,
        "quantity": 10
    })
    sweet_id = res.json()["id"]

    # Purchase
    res = test_client.post(f"/inventory/{sweet_id}/purchase", json={"quantity": 2})
    assert res.status_code == 200
    assert res.json()["new_quantity"] == 8

    # Restock (simulate admin token in headers)
    admin_token = "fake_admin_token_here"  # replace with real admin token fixture if needed
    res = test_client.post(f"/sweets/{sweet_id}/restock?amount=5", headers={"Authorization": f"Bearer {admin_token}"})
    assert res.status_code == 200
    assert res.json()["new_quantity"] == 13
