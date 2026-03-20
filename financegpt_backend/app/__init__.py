"""Application initialization."""

from app import models
from app.database import engine

# Create tables
models.Base.metadata.create_all(bind=engine)

__all__ = ["models"]
