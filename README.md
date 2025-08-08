# Kiff AI Backend Lite

Lightweight, production-ready backend for Kiff AI built with AGNO framework, Groq LLM integration, and LanceDB vector storage.

## Features

- 🚀 **AGNO 1.7.8** - Multi-agent framework with proven working version
- ⚡ **Groq Integration** - Ultra-fast LLM inference 
- 🗄️ **LanceDB** - High-performance vector database
- 🐳 **Docker Ready** - Lightweight container for fast deployment
- ☁️ **AWS Deployable** - AppRunner configuration included
- 🔐 **Multi-tenant** - Built-in tenant management
- 📊 **Token Tracking** - Real-time usage monitoring

## Quick Start

### Local Development
```bash
./start.sh
```

### Docker
```bash
docker compose up
```

### AWS Deployment
```bash
# Build and push to ECR
docker build -t kiff-ai-backend-lite .
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin {account}.dkr.ecr.us-east-1.amazonaws.com
docker tag kiff-ai-backend-lite:latest {account}.dkr.ecr.us-east-1.amazonaws.com/kiff-ai-backend:latest
docker push {account}.dkr.ecr.us-east-1.amazonaws.com/kiff-ai-backend:latest

# Deploy with Terraform
cd ../terraform
terraform apply
```

## Environment Variables

Copy `.env.template` to `.env` and configure:

- `GROQ_API_KEY` - Groq API key
- `DATABASE_URL` - PostgreSQL connection string  
- `REDIS_URL` - Redis connection string
- `JWT_SECRET_KEY` - JWT signing key

## API Documentation

Once running, visit:
- http://localhost:8000/docs - Swagger UI
- http://localhost:8000/redoc - ReDoc

## Architecture

Built on proven components:
- FastAPI 0.104.1
- AGNO 1.7.8 multi-agent framework
- Groq 0.4.1 for LLM inference
- LanceDB 0.15.0 for vector storage
- SQLAlchemy + PostgreSQL
- Redis for caching