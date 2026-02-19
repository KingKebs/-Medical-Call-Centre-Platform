# 🏥 Medical Call Centre Platform (POC)

Compliance-first, department-based medical call centre system built for cloud-native deployment.

This project is a Proof of Concept (POC) for a scalable medical call centre SaaS platform designed for:

- Clinics
- Private hospitals
- Healthcare BPO providers
- Medical outsourcing centres

The system supports structured departmental routing, secure call logging, recording storage, and audit-ready compliance architecture.

---

## 🚀 Features (POC Scope)

### Core Capabilities

- Department-based call routing
- Call logging & metadata storage
- Secure recording storage (S3-compatible)
- Role-based access control (RBAC)
- Audit trail logging
- Dockerized deployment
- Cloud-ready architecture

---

## 🏥 Medical Department Support

Designed to support:

- General Enquiries
- Appointments
- Emergency / Triage
- Clinical Nurse Desk
- Lab Results
- Prescription Desk
- Billing & Insurance

Each department can have:
- Dedicated queue
- Priority routing
- Restricted access permissions

---

## 🏗 Architecture Overview

```
Client / Agent Browser
        │
        ▼
FastAPI Backend (Docker)
        │
        ├── PostgreSQL (Call metadata)
        ├── Redis (Queue layer)
        └── MinIO (Recording storage)
```

---

## 🧰 Tech Stack

| Layer | Technology |
|-------|------------|
| Backend API | FastAPI |
| Database | PostgreSQL |
| Cache / Queue | Redis |
| Object Storage | MinIO (S3 compatible) |
| Containerization | Docker |
| Orchestration | Docker Compose |

---

## 📦 Project Structure

```
medical-callcentre-poc/
│
├── app/
│   ├── api/
│   ├── models/
│   ├── services/
│   ├── db/
│   ├── schemas/
│   └── main.py
│
├── docker-compose.yml
├── Dockerfile
├── requirements.txt
└── .env
```

---

## 🐳 Local Deployment (Docker)

### 1️⃣ Clone Repository

```bash
git clone https://github.com/yourusername/medical-callcentre-poc.git
cd medical-callcentre-poc
```

### 2️⃣ Configure Environment

Edit `.env` if needed.

### 3️⃣ Build & Run

```bash
docker compose up --build
```

### 4️⃣ Access API

```
http://localhost:8000
```

API docs:
```
http://localhost:8000/docs
```

---

## 🌍 Cloud Deployment (VPS)

Recommended minimum server:

- 2 vCPU
- 4–8 GB RAM
- Ubuntu 22.04

### Server Setup

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install docker.io docker-compose -y
```

Clone project:

```bash
git clone https://github.com/yourusername/medical-callcentre-poc.git
cd medical-callcentre-poc
docker compose up -d --build
```

---

## 🔐 Security & Compliance Considerations

This POC is structured to evolve toward:

- Encrypted storage at rest
- HTTPS-only deployment
- Role-based department isolation
- Full audit logging
- Recording retention policies
- POPIA-aligned architecture (South Africa context)

⚠️ This POC is not production-hardened.

Before handling real patient data:

- Enable SSL (Let's Encrypt / Nginx)
- Disable public DB ports
- Use strong secrets
- Implement authentication
- Enable encryption policies

---

## 📊 Future Roadmap

Planned enhancements:

- JWT Authentication
- Department-based RBAC middleware
- Call queue engine
- IVR integration
- SIP provider integration
- SLA monitoring dashboard
- Multi-tenant SaaS architecture
- Billing module

---

## 🧠 Vision

This project is the foundation for:

> “Compliance-First Medical Call Centre SaaS for Emerging Markets”

Designed to scale from:
- Single clinic
- Multi-branch healthcare group
- National medical outsourcing provider

---

## ⚖️ License

MIT (or choose appropriate license)

---

## 👨‍💻 Author

Built as a Proof of Concept for a scalable healthcare call centre platform.

---

## ⚠️ Disclaimer

This is a Proof of Concept and should not be used in production without proper security hardening and compliance review.

---

