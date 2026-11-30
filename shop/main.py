from pathlib import Path

from fastapi import FastAPI, Request
from fastapi.responses import HTMLResponse, PlainTextResponse
from fastapi.templating import Jinja2Templates

SHOP_NAME = "Coffee Anytime"

COFFEES = [
    {"name": "Ethiopia Yirgacheffe", "origin": "Ethiopia", "roast": "Light", "price_ron": 52},
    {"name": "Colombia Huila", "origin": "Colombia", "roast": "Medium", "price_ron": 45},
    {"name": "Brazil Santos", "origin": "Brazil", "roast": "Dark", "price_ron": 39},
]

app = FastAPI(title=SHOP_NAME)
templates = Jinja2Templates(directory=Path(__file__).parent / "templates")


@app.get("/", response_class=HTMLResponse)
def home(request: Request):
    return templates.TemplateResponse(
        request, "index.html", {"shop_name": SHOP_NAME, "coffees": COFFEES}
    )


@app.get("/health", response_class=PlainTextResponse)
def health():
    return "ok"
