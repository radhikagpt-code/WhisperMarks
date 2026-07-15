from pydantic import BaseModel
from typing import Optional


class MemoryCreate(BaseModel):
    title: str
    content: str
    category: Optional[str] = None