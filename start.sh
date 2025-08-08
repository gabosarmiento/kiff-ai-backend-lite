#!/bin/bash
# Quick start script for backend-lite

echo "Starting Kiff AI Backend Lite..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

# Install dependencies
echo "Installing dependencies..."
pip install --no-cache-dir \
    fastapi==0.104.1 \
    uvicorn[standard]==0.24.0 \
    python-multipart==0.0.6 \
    python-dotenv==1.0.0 \
    sqlalchemy==2.0.23 \
    asyncpg==0.30.0 \
    psycopg2-binary==2.9.9 \
    redis==5.0.1 \
    pydantic==2.5.0 \
    pydantic-settings==2.1.0 \
    python-jose[cryptography]==3.3.0 \
    passlib[bcrypt]==1.7.4 \
    cryptography==45.0.5 \
    httpx==0.25.2 \
    requests==2.31.0 \
    aiofiles==23.2.1 \
    websockets==12.0 \
    jinja2==3.1.2 \
    email-validator==2.1.0 \
    groq==0.4.1 \
    openai==1.6.1 \
    lancedb==0.15.0 \
    agno==1.7.8 \
    numpy==1.26.4 \
    pandas==2.1.4

echo "Starting server on localhost:8000..."
export PYTHONPATH=$PWD
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload