import os

import requests

BASE = os.environ.get("QA_BASE_URL", "http://localhost:8080")
PARTNER = os.environ.get("QA_PROFILE", "") == "partner"


def test_visits_are_stored_in_postgres():
    r = requests.get(f"{BASE}/visits", timeout=5)
    assert r.status_code == 200
    assert r.json()["store"] == "postgres"


def test_price_without_sku_is_404():
    r = requests.get(f"{BASE}/price/", timeout=5)
    assert r.status_code == 404


def test_price_echoes_the_sku_it_was_asked_for():
    r = requests.get(f"{BASE}/price/ABC-1", timeout=10)
    assert r.json()["sku"] == "ABC-1"


def test_price_explains_a_partner_outage():
    r = requests.get(f"{BASE}/price/MK-II", timeout=10)
    body = r.json()
    if PARTNER:
        assert r.status_code == 200
        assert body["currency"] == "UAH"
    else:
        assert r.status_code == 502
        assert body["error"]
