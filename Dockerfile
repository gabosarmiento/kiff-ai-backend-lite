FROM python:3.12-slim

WORKDIR /app

# Install minimal system dependencies
RUN apt-get update && apt-get install -y \
    libgomp1 \
    curl \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Install proven working dependencies in layers for better caching
# Core FastAPI dependencies
RUN pip install --no-cache-dir \
    fastapi==0.104.1 \
    uvicorn[standard]==0.24.0 \
    python-multipart==0.0.6 \
    python-dotenv==1.0.0

# Database and Redis
RUN pip install --no-cache-dir \
    sqlalchemy==2.0.23 \
    asyncpg==0.30.0 \
    psycopg2-binary==2.9.9 \
    redis==5.0.1

# Authentication and security
RUN pip install --no-cache-dir \
    pydantic==2.5.0 \
    pydantic-settings==2.1.0 \
    python-jose[cryptography]==3.3.0 \
    passlib[bcrypt]==1.7.4 \
    cryptography==45.0.5

# HTTP and utilities
RUN pip install --no-cache-dir \
    httpx==0.25.2 \
    requests==2.31.0 \
    aiofiles==23.2.1 \
    websockets==12.0 \
    jinja2==3.1.2 \
    email-validator==2.1.0

# AGNO and LLM providers - your proven working versions
RUN pip install --no-cache-dir \
    groq==0.4.1 \
    openai==1.6.1 \
    lancedb==0.15.0 \
    agno==1.7.8

# Minimal data processing
RUN pip install --no-cache-dir \
    numpy==1.26.4 \
    pandas==2.1.4

# Copy the backend app code
COPY app /app/app

# Create necessary directories for your functionality
RUN mkdir -p /app/lancedb_data /app/generated_apps /app/tmp /app/knowledge_db

# Set environment variables
ENV PYTHONPATH=/app
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

EXPOSE 8000

HEALTHCHECK --interval=30s --timeout=10s --start-period=15s --retries=3 \
    CMD curl -f http://localhost:8000/health || exit 1

CMD ["python", "-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]