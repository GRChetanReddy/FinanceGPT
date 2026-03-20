"""Pydantic schemas for request/response validation."""

from pydantic import BaseModel, EmailStr, Field
from typing import Optional
from datetime import datetime


class UserBase(BaseModel):
    """Base user schema."""

    email: EmailStr
    username: str
    full_name: Optional[str] = None


class UserCreate(UserBase):
    """User creation schema."""

    password: str


class User(UserBase):
    """User response schema."""

    id: int
    is_active: bool
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True


class DocumentBase(BaseModel):
    """Base document schema."""

    filename: str
    document_type: str


class DocumentCreate(DocumentBase):
    """Document creation schema."""

    pass


class Document(DocumentBase):
    """Document response schema."""

    id: int
    user_id: int
    file_path: str
    processed: bool
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True


class BankAccountBase(BaseModel):
    """Base bank account schema."""

    account_name: str
    institution_name: str


class BankAccountCreate(BankAccountBase):
    """Bank account creation schema."""

    plaid_account_id: str


class BankAccount(BankAccountBase):
    """Bank account response schema."""

    id: int
    user_id: int
    balance: Optional[float]
    created_at: datetime
    updated_at: datetime

    class Config:
        from_attributes = True


class TransactionBase(BaseModel):
    """Base transaction schema."""

    amount: float
    description: str
    category: Optional[str] = None


class Transaction(TransactionBase):
    """Transaction response schema."""

    id: int
    user_id: int
    bank_account_id: int
    transaction_date: datetime
    created_at: datetime

    class Config:
        from_attributes = True


class InsightBase(BaseModel):
    """Base insight schema."""

    title: str
    content: str
    category: str


class Insight(InsightBase):
    """Insight response schema."""

    id: int
    user_id: int
    confidence: float
    created_at: datetime

    class Config:
        from_attributes = True
