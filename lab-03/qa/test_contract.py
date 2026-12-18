import os

import requests


BASE = os.environ.get("QA_BASE_URL", "http://localhost:8080")


def test_ready_uses_postgres():
    response = requests.get(f"{BASE}/ready", timeout=5)
    assert response.status_code == 200
    assert response.json()["store"] == "postgres"


def test_visits_rejects_post():
    response = requests.post(f"{BASE}/visits", timeout=5)
    assert response.status_code == 405
    assert "GET" in response.headers["Allow"]


def test_price_preserves_sku_and_currency_or_reports_failure():
    response = requests.get(f"{BASE}/price/MK-II", timeout=10)
    body = response.json()
    assert body["sku"] == "MK-II"
    if os.environ.get("QA_PROFILE") == "partner":
        assert response.status_code == 200
        assert body["price"] == "1234.56"
        assert body["currency"] == "UAH"
    else:
        assert response.status_code == 502
        assert body["error"]
        assert "price" not in body
