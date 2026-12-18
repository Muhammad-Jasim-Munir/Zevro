# ZEVRO – Gaming Discovery and Management Platform

Zevro is a Flutter-based Android application with a Firebase backend, separated **User Panel** and **Admin Panel** interfaces, and a Python/FastAPI AI recommendation service.

## Architecture
- `mobile_app/` — Flutter + Dart Android application (User Panel + Admin Panel)
- `ai_engine/` — Python ML, Collaborative Filtering, and Neural Network training & evaluation
- `ai_api/` — FastAPI inference microservice (Docker-ready for Hugging Face Spaces / Render)
- `firebase/` — Firestore security rules, composite indexes, and storage rules
- `docs/` — Architecture diagrams, screenshots, and reports

## Quick Start (Local AI API via Docker)
```bash
docker compose up --build
```
FastAPI docs will be available at `http://localhost:8000/docs` (or `http://10.0.2.2:8000` from the Android emulator).
