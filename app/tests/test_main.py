from fastapi.testclient import TestClient
from main import app
client = TestClient(app)
def test_healthz(): assert client.get("/healthz").json() == {"status": "ok"}
def test_readyz(): assert client.get("/readyz").status_code == 200
def test_root(): assert "3 a.m." in client.get("/").json()["message"]
def test_metrics():
    client.get("/healthz")
    body = client.get("/metrics").text
    assert "http_requests_total" in body
    assert 'route="/healthz"' in body
def test_unmatched_route_label():
    client.get("/does-not-exist-123")
    assert 'route="unmatched"' in client.get("/metrics").text
