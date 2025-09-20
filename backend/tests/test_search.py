def test_search_sweets(test_client):
    res = test_client.get("/sweets/search", params={"name": "Lollipop"})
    assert res.status_code == 200
    data = res.json()
    assert any("Lollipop" in s["name"] for s in data)
