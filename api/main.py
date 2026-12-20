import json
from pathlib import Path
from fastapi import FastAPI, Query
from fastapi.middleware.cors import CORSMiddleware

CARDS_FILE = Path(__file__).resolve().parent.parent / "web" / "cards.json"
app = FastAPI(title="Loop API")
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["GET"])

def load() -> list[dict]:
    return json.loads(CARDS_FILE.read_text(encoding="utf-8"))

@app.get("/health")
def health():
    return {"ok": True}

@app.get("/cards")
def cards(topic: str | None = Query(None), limit: int = Query(10, ge=1, le=50)):
    items = [c for c in load() if topic is None or c["topic"].lower() == topic.lower()]
    return items[:limit]
