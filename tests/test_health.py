from fastapi.testclient import TestClient

from shop.main import app

client = TestClient(app)


def test_health_returns_200_and_ok():
    response = client.get("/health")

    assert response.status_code == 200
    assert response.text == "ok"
