#!/bin/bash

PROJECT_NAME="medical-callcentre-poc"

echo "Creating project structure..."

mkdir -p $PROJECT_NAME
cd $PROJECT_NAME

# =========================
# Backend Structure
# =========================
mkdir -p app/api
mkdir -p app/models
mkdir -p app/services
mkdir -p app/core
mkdir -p app/db
mkdir -p app/schemas

touch app/__init__.py
touch app/api/__init__.py
touch app/models/__init__.py
touch app/services/__init__.py
touch app/core/__init__.py
touch app/db/__init__.py
touch app/schemas/__init__.py

# =========================
# Requirements
# =========================
cat <<EOF > requirements.txt
fastapi
uvicorn
sqlalchemy
psycopg2-binary
python-dotenv
pydantic
passlib[bcrypt]
python-jose
redis
boto3
EOF

# =========================
# ENV Template
# =========================
cat <<EOF > .env
POSTGRES_USER=callcentre
POSTGRES_PASSWORD=callcentrepass
POSTGRES_DB=callcentre
DATABASE_URL=postgresql://callcentre:callcentrepass@db:5432/callcentre

REDIS_URL=redis://redis:6379

MINIO_ENDPOINT=minio:9000
MINIO_ACCESS_KEY=minio
MINIO_SECRET_KEY=minio123
MINIO_BUCKET=recordings

SECRET_KEY=supersecretkey
EOF

# =========================
# Docker Compose
# =========================
cat <<EOF > docker-compose.yml
version: "3.9"

services:
  api:
    build: .
    container_name: callcentre_api
    command: uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
    volumes:
      - .:/app
    ports:
      - "8000:8000"
    depends_on:
      - db
      - redis
      - minio
    env_file:
      - .env

  db:
    image: postgres:15
    container_name: callcentre_db
    restart: always
    environment:
      POSTGRES_USER: callcentre
      POSTGRES_PASSWORD: callcentrepass
      POSTGRES_DB: callcentre
    ports:
      - "5432:5432"

  redis:
    image: redis:7
    container_name: callcentre_redis
    ports:
      - "6379:6379"

  minio:
    image: minio/minio
    container_name: callcentre_minio
    command: server /data
    environment:
      MINIO_ROOT_USER: minio
      MINIO_ROOT_PASSWORD: minio123
    ports:
      - "9000:9000"
      - "9001:9001"
EOF

# =========================
# Dockerfile
# =========================
cat <<EOF > Dockerfile
FROM python:3.11

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
EOF

# =========================
# Main App Entry
# =========================
cat <<EOF > app/main.py
from fastapi import FastAPI

app = FastAPI(title="Medical Call Centre POC")

@app.get("/")
def health_check():
    return {"status": "ok"}
EOF

# =========================
# Basic Models
# =========================
cat <<EOF > app/models/user.py
from sqlalchemy import Column, String, Boolean
from sqlalchemy.dialects.postgresql import UUID
import uuid
from app.db.base import Base

class User(Base):
    __tablename__ = "users"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    email = Column(String, unique=True, nullable=False)
    hashed_password = Column(String, nullable=False)
    role = Column(String, nullable=False)
    is_active = Column(Boolean, default=True)
EOF

cat <<EOF > app/models/department.py
from sqlalchemy import Column, String
from sqlalchemy.dialects.postgresql import UUID
import uuid
from app.db.base import Base

class Department(Base):
    __tablename__ = "departments"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    name = Column(String, unique=True, nullable=False)
    description = Column(String)
EOF

cat <<EOF > app/models/call.py
from sqlalchemy import Column, String, DateTime, ForeignKey
from sqlalchemy.dialects.postgresql import UUID
from datetime import datetime
import uuid
from app.db.base import Base

class Call(Base):
    __tablename__ = "calls"

    id = Column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    department_id = Column(UUID(as_uuid=True), ForeignKey("departments.id"))
    agent_id = Column(UUID(as_uuid=True), ForeignKey("users.id"))
    status = Column(String, default="RINGING")
    priority = Column(String, default="NORMAL")
    recording_url = Column(String)
    created_at = Column(DateTime, default=datetime.utcnow)
EOF

# =========================
# DB Base
# =========================
cat <<EOF > app/db/base.py
from sqlalchemy.orm import declarative_base
Base = declarative_base()
EOF

echo "POC scaffold created successfully."
echo "Next steps:"
echo "1. docker compose up --build"
echo "2. Visit http://localhost:8000"
