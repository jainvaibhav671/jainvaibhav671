# Hi there, I'm Vaibhav Jain 👋

**AI Engineer @ [AI Planet](https://aiplanet.com) — Hyderabad, India**

I build production LLM apps and agentic workflows — RAG, multi-agent orchestration, MCP tool servers, evals and observability — backed by solid Python backends.

- 🤖 Currently: local-first **meetings assistant** (Whisper STT, live captions, LLM MoMs with action items) and a **BRD/FSD generation pipeline** on the Microsoft Agent Framework
- 🧩 Agentic stack: AutoGen orchestrators, MCP servers, tool/function calling, embeddings + vector-DB grounding, approval-gated workflows
- 🧪 Rigor: system-prompt iteration, structured outputs, guardrails + grounding, test-case design, LLM-output evals, trace / token-cost tracking
- 📫 Reach me: **jainvaibhav671@gmail.com** · [LinkedIn](https://linkedin.com/in/jainvaibhav671)

---

## 🤖 AI Engineering

**LLMs & Agents**
![OpenAI](https://img.shields.io/badge/OpenAI-412991?style=flat&logo=openai&logoColor=white)
![Anthropic](https://img.shields.io/badge/Anthropic-D45A2C?style=flat&logo=anthropic&logoColor=white)
![Gemini](https://img.shields.io/badge/Gemini-1E96C8?style=flat&logo=googlegemini&logoColor=white)
![LangChain](https://img.shields.io/badge/LangChain-1C3C3C?style=flat&logo=langchain&logoColor=white)
![LangGraph](https://img.shields.io/badge/LangGraph-1A1A1A?style=flat&logo=langchain&logoColor=white)
![AutoGen](https://img.shields.io/badge/AutoGen-0078D4?style=flat&logo=microsoft&logoColor=white)
![MCP](https://img.shields.io/badge/MCP-000000?style=flat&logo=modelcontextprotocol&logoColor=white)
![Whisper](https://img.shields.io/badge/Whisper-412991?style=flat&logo=openai&logoColor=white)

**Python & Backend**
![Python](https://img.shields.io/badge/python-3670A0?style=flat&logo=python&logoColor=ffdd54)
![FastAPI](https://img.shields.io/badge/FastAPI-005571?style=flat&logo=fastapi)
![Django](https://img.shields.io/badge/django-%23092E20.svg?style=flat&logo=django&logoColor=white)
![Celery](https://img.shields.io/badge/Celery-37814A?style=flat&logo=celery&logoColor=white)
![TypeScript](https://img.shields.io/badge/typescript-%23007ACC.svg?style=flat&logo=typescript&logoColor=white)
![React](https://img.shields.io/badge/react-%2320232a.svg?style=flat&logo=react&logoColor=%2361DAFB)
![Next.js](https://img.shields.io/badge/Next-black?style=flat&logo=next.js&logoColor=white)

**Data & Infra**
![PostgreSQL](https://img.shields.io/badge/postgres-%23316192.svg?style=flat&logo=postgresql&logoColor=white)
![MongoDB](https://img.shields.io/badge/MongoDB-%234ea94b.svg?style=flat&logo=mongodb&logoColor=white)
![Redis](https://img.shields.io/badge/redis-%23DD0031.svg?style=flat&logo=redis&logoColor=white)
![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=flat&logo=docker&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=flat&logo=amazon-aws&logoColor=white)

---

## 🧠 What I'm working on @ AI Planet

- **Meetings assistant (local-first)** — detects active Meet/Zoom/Teams sessions, records locally with no bot joining; Whisper STT for live captions, LLM-powered MoMs with action items + entity extraction, shareable to folders/teammates/email. Calendar integrations auto-categorize meetings and share folder context.
- **BRD/FSD pipeline** — clarifying-question workflow drafts specs on the Microsoft Agent Framework, with admin/manager approval gates and auto project/ticket creation via tool calling. Grounded with embeddings + vector-DB retrieval over past specs.
- **Agents & tools** — multiple AutoGen multi-agent orchestrators and MCP tool servers (Python functions as callable tools), hardened against tool-call errors and runaway loops.
- **Evals & observability** — in-house tracing for token usage/cost and event tracking; test-case-driven evals of LLM output quality against source data. Python backends (FastAPI, Celery, SSE streaming, async) with unit tests, Dockerized deploys.

---

## 🚀 Featured AI Projects

| Project | What it is | Stack |
|---|---|---|
| [**agentic-profile-matching**](https://github.com/jainvaibhav671/agentic-profile-matching) | LangGraph agent screening 100 resumes against a JD in 3 narrowing rounds (25 → 10 → 5 → hire/hold/no-hire), human-in-the-loop approve/refine, conversational re-ranking. | Python, LangGraph, RAG, Streamlit, Ollama |
| [**task-master**](https://github.com/jainvaibhav671/task-master) | Team task API with **AI-written task descriptions and summaries** (Anthropic SDK), SSE live notifications, Redis pub/sub, horizontally scalable stateless API. | Express 5, PostgreSQL + pg_trgm, Redis, S3, JWT |
| [**LegalEase**](https://github.com/jainvaibhav671/LegalEase) | Document upload → AI summarization with structured JSON handling + auth. · [Live](https://legal-ease-eight.vercel.app/) | React, TypeScript, Flask, Gemini API, Docker |
| [**pdf-chatbot**](https://github.com/jainvaibhav671/pdf-chatbot) | Chat with your PDFs — RAG over uploaded documents. | Python |
| [**mail-client**](https://github.com/jainvaibhav671/mail-client) | Unified Gmail/Outlook + Chat/Teams/Slack client (AI summaries planned). | Next.js 16, Hono, Bun, PostgreSQL + Drizzle |
| [**price-tracker**](https://github.com/jainvaibhav671/price-tracker) | Price tracking across Flipkart/Amazon/eBay, cron scraping + alerts. · [Live](https://price-tracker-livid.vercel.app/) | Next.js, tRPC, PostgreSQL, Docker |

Backend depth: [**subledger**](https://github.com/jainvaibhav671/subledger) (Django clean-architecture billing) · [**collab-docs**](https://github.com/jainvaibhav671/collab-docs) (multi-workspace docs backend) · [**pulse-notify**](https://github.com/jainvaibhav671/pulse-notify) (DRF + Celery Beat)

---

## 💼 Experience

**AI Planet — Software Developer (AI Engineering)** · Jun 2025 – Present, Hyderabad
- Meetings assistant + BRD/FSD pipeline + AutoGen/MCP work described above
- LLM eval systems grading submissions on build/run correctness; codebase-health service ranking issues and opening fix PRs (PR-review bot)
- FastAPI REST APIs, OAuth 2.0, Celery async inference, Docker, third-party integrations

**AI Planet — Backend Intern** · Dec 2024 – Jun 2025 · **AnkTech — Web Dev Intern** · 2023 · **Innomatics — Data Science Intern** · 2023

🎓 B.Tech CS, BML Munjal University (2021–2025)

---

## 📊 GitHub Stats

![](https://github-readme-stats.vercel.app/api?username=jainvaibhav671&theme=tokyonight&hide_border=false&include_all_commits=true&count_private=true)
![](https://streak-stats.demolab.com?user=jainvaibhav671&theme=tokyonight&hide_border=false)
![](https://github-readme-stats.vercel.app/api/top-langs/?username=jainvaibhav671&theme=tokyonight&hide_border=false&include_all_commits=true&count_private=true&layout=compact)

---

## 🔗 Connect

[![LinkedIn](https://img.shields.io/badge/LinkedIn-%230077B5.svg?logo=linkedin&logoColor=white)](https://linkedin.com/in/jainvaibhav671)
[![Gmail](https://img.shields.io/badge/Gmail-D14836?logo=gmail&logoColor=white)](mailto:jainvaibhav671@gmail.com)
[![GitHub](https://img.shields.io/badge/GitHub-100000?logo=github&logoColor=white)](https://github.com/jainvaibhav671)
