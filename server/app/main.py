from fastapi import FastAPI, Depends
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session

from app.database.connection import Base, engine, get_db
from app.database.crud import (
    create_memory,
    get_all_memories,
    delete_memory,
    search_memories,
    update_memory,
)
from app.schemas import MemoryCreate
from app.ai.summarizer import summarize

# Create database tables
Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="WhisperMarks API",
    version="1.0.0"
)

# -----------------------------
# CORS Configuration
# -----------------------------
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Development only
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# -----------------------------
# Routes
# -----------------------------

@app.get("/")
def home():
    return {
        "message": "Welcome to WhisperMarks 🚀"
    }


@app.post("/memory")
def add_memory(memory: MemoryCreate, db: Session = Depends(get_db)):
    return create_memory(db, memory)


@app.get("/memories")
def get_memories(db: Session = Depends(get_db)):
    return get_all_memories(db)


@app.put("/memory/{memory_id}")
def edit_memory(
    memory_id: int,
    memory: MemoryCreate,
    db: Session = Depends(get_db),
):
    return update_memory(db, memory_id, memory)

@app.delete("/memory/{memory_id}")
def remove_memory(
    memory_id: int,
    db: Session = Depends(get_db),
):
    return delete_memory(db, memory_id)

@app.get("/search")
def search(keyword: str, db: Session = Depends(get_db)):
    return search_memories(db, keyword)


@app.post("/summarize")
def summarize_text(text: str):
    return {
        "summary": summarize(text)
    }