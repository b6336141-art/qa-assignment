"""ข้อ 3: ทดสอบ GET user API ด้วย pytest + requests"""
import os

import requests

BASE_URL = os.getenv("API_BASE_URL", "https://reqres.in")
# ถ้า reqres.in ตอบ 401/403 ให้สมัคร API key แล้วตั้งค่า REQRES_API_KEY
API_KEY = os.getenv("REQRES_API_KEY")
HEADERS = {"x-api-key": API_KEY} if API_KEY else {}


def get_user(user_id):
    return requests.get(f"{BASE_URL}/api/users/{user_id}", headers=HEADERS, timeout=15)


def test_get_user_profile_success():
    response = get_user(12)
    assert response.status_code == 200
    data = response.json()["data"]
    assert data["id"] == 12
    assert data["email"] == "rachel.howell@reqres.in"
    assert data["first_name"] == "Rachel"
    assert data["last_name"] == "Howell"
    assert data["avatar"] == "https://reqres.in/img/faces/12-image.jpg"


def test_get_user_profile_not_found():
    response = get_user(1234)
    assert response.status_code == 404
    assert response.json() == {}
