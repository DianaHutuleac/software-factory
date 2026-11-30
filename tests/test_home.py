from fastapi.testclient import TestClient

from shop.main import app

client = TestClient(app)


def _entries():
    response = client.get("/")
    assert response.status_code == 200
    parts = response.text.split('<li class="coffee"')[1:]
    return [p.split("</li>")[0] for p in parts]


def _entry_for(name):
    matches = [e for e in _entries() if name in e]
    assert len(matches) == 1
    return matches[0]


def test_home_lists_exactly_three_coffees():
    assert len(_entries()) == 3


def test_ethiopia_yirgacheffe_entry():
    entry = _entry_for("Ethiopia Yirgacheffe")
    assert "Ethiopia" in entry and "Light" in entry and "52 RON" in entry and "250 g" in entry


def test_colombia_huila_entry():
    entry = _entry_for("Colombia Huila")
    assert "Colombia" in entry and "Medium" in entry and "45 RON" in entry and "250 g" in entry


def test_brazil_santos_entry():
    entry = _entry_for("Brazil Santos")
    assert "Brazil" in entry and "Dark" in entry and "39 RON" in entry and "250 g" in entry
