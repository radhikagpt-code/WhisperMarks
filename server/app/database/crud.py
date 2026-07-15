from app.ai.categorizer import predict_category
from sqlalchemy.orm import Session
from sqlalchemy import or_

from app.database.models import Memory
from app.schemas import MemoryCreate


def create_memory(db: Session, memory: MemoryCreate):
    new_memory = Memory(
        title=memory.title,
        content=memory.content,
        category=memory.category or predict_category(
            memory.title + " " + memory.content
        ),
    )

    db.add(new_memory)
    db.commit()
    db.refresh(new_memory)

    return new_memory


def get_all_memories(db: Session):
    return (
        db.query(Memory)
        .order_by(Memory.id.desc())
        .all()
    )


def delete_memory(db: Session, memory_id: int):
    memory = (
        db.query(Memory)
        .filter(Memory.id == memory_id)
        .first()
    )

    if memory:
        db.delete(memory)
        db.commit()
        return {"message": "Memory deleted successfully"}

    return {"message": "Memory not found"}

def update_memory(db: Session, memory_id: int, memory: MemoryCreate):
    existing = db.query(Memory).filter(Memory.id == memory_id).first()

    if not existing:
        return {"message": "Memory not found"}

    existing.title = memory.title
    existing.content = memory.content
    existing.category = memory.category

    db.commit()
    db.refresh(existing)

    return existing

def search_memories(db: Session, keyword: str):
    keyword = keyword.strip()

    return (
        db.query(Memory)
        .filter(
            or_(
                Memory.title.ilike(f"%{keyword}%"),
                Memory.content.ilike(f"%{keyword}%"),
                Memory.category.ilike(f"%{keyword}%"),
            )
        )
        .order_by(Memory.id.desc())
        .all()
    )