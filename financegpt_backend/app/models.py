"""Database models for FinanceGPT."""

from sqlalchemy import Column, Integer, String, DateTime, Boolean, Float, Text
from sqlalchemy.ext.declarative import declarative_base
from datetime import datetime

Base = declarative_base()


class User(Base):
    """User model."""

    __tablename__ = "users"

    id = Column(Integer, primary_key=True, index=True)
    email = Column(String, unique=True, index=True)
    username = Column(String, unique=True, index=True)
    hashed_password = Column(String)
    full_name = Column(String, nullable=True)
    is_active = Column(Boolean, default=True)
    is_admin = Column(Boolean, default=False)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class Document(Base):
    """Document model for financial documents."""

    __tablename__ = "documents"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, index=True)
    filename = Column(String)
    file_path = Column(String)
    document_type = Column(String)  # tax_form, bank_statement, etc.
    extracted_text = Column(Text, nullable=True)
    processed = Column(Boolean, default=False)
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class BankAccount(Base):
    """Bank account linked via Plaid."""

    __tablename__ = "bank_accounts"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, index=True)
    plaid_account_id = Column(String, unique=True)
    account_name = Column(String)
    account_type = Column(String)  # checking, savings, credit_card, etc.
    account_subtype = Column(String)
    institution_name = Column(String)
    balance = Column(Float, nullable=True)
    currency = Column(String, default="USD")
    created_at = Column(DateTime, default=datetime.utcnow)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)


class Transaction(Base):
    """Transaction model."""

    __tablename__ = "transactions"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, index=True)
    bank_account_id = Column(Integer, index=True)
    plaid_transaction_id = Column(String, unique=True)
    amount = Column(Float)
    currency = Column(String, default="USD")
    description = Column(String)
    category = Column(String, nullable=True)
    transaction_date = Column(DateTime)
    created_at = Column(DateTime, default=datetime.utcnow)


class Insight(Base):
    """AI-generated financial insights."""

    __tablename__ = "insights"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, index=True)
    title = Column(String)
    content = Column(Text)
    category = Column(String)  # spending, tax, investment, etc.
    confidence = Column(Float, default=0.0)
    created_at = Column(DateTime, default=datetime.utcnow)
