import re

from fastapi.testclient import TestClient

from shop.main import app

client = TestClient(app)


def coffee_blocks():
    response = client.get("/")
    assert response.status_code == 200
    return re.findall(r'<li class="coffee">(.*?)</li>', response.text, re.DOTALL)


def test_home_lists_exactly_three_coffees():
    assert len(coffee_blocks()) == 3


def fields(block):
    text = re.sub(r"<[^>]+>", "\n", block)
    return [line.strip() for line in text.splitlines() if line.strip()]


def test_home_coffees_have_details_in_order():
    assert [fields(b) for b in coffee_blocks()] == [
        [
            "Ethiopia Yirgacheffe",
            "Origin: Ethiopia",
            "Roast: light",
            "250 g bag: 52 RON",
        ],
        [
            "Colombia Huila",
            "Origin: Colombia",
            "Roast: medium",
            "250 g bag: 45 RON",
        ],
        [
            "Brazil Santos",
            "Origin: Brazil",
            "Roast: dark",
            "250 g bag: 39 RON",
        ],
    ]
