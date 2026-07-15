# 🏗 WhisperMarks Architecture

## Overview

WhisperMarks follows a modular architecture consisting of three primary layers:

1. Flutter Client
2. FastAPI Backend
3. AI Processing Layer

The architecture is intentionally designed to allow future expansion from a manual vocabulary assistant into an intelligent on-device vocabulary learning companion.

---

# High Level Architecture

```
                    ┌──────────────────────────────┐
                    │        Flutter App           │
                    │                              │
                    │  Search • Save • AI Summary  │
                    └──────────────┬───────────────┘
                                   │
                           REST API Calls
                                   │
                    ┌──────────────▼───────────────┐
                    │        FastAPI Server        │
                    │                              │
                    │ CRUD • Search • Summarize    │
                    └───────┬───────────┬──────────┘
                            │           │
                     SQLAlchemy      AI Engine
                            │           │
                            ▼           ▼
                     SQLite Database  Text Summarizer
```

---

# Current System Workflow

## 1. Vocabulary Capture

The user manually saves a newly encountered word.

Example:

Word:
```

Superficial

```

Context:
```

His argument was superficial.

```

Category:
```

Reading

```

The Flutter client sends this information to the FastAPI backend.

---

## 2. Data Storage

The backend validates the request before storing it inside a SQLite database using SQLAlchemy ORM.

Stored information includes:

- Word
- Context
- Category
- Timestamp
- Unique ID

---

## 3. Search

Users can instantly search saved vocabulary.

The backend performs keyword-based retrieval and returns matching vocabulary entries.

---

## 4. AI Summarization

Whenever requested,

Flutter sends the vocabulary context to the summarization endpoint.

```
Flutter

↓

POST /summarize

↓

FastAPI

↓

AI Summarizer

↓

Summary

↓

Flutter UI
```

The generated summary is displayed without modifying the original entry.

---

# Database Architecture

```
Memory Table

──────────────────────────────

id

title

content

category

created_at

──────────────────────────────
```

Current implementation stores each vocabulary entry as an individual record.

Future versions will extend this schema with:

- Encounter frequency
- Last seen timestamp
- Confidence score
- Learning status
- Revision schedule

---

# API Architecture

Current REST APIs

```
GET      /

GET      /memories

POST     /memory

PUT      /memory/{id}

DELETE   /memory/{id}

GET      /search

POST     /summarize
```

The API layer remains independent from the Flutter client, making future desktop or browser clients possible.

---

# AI Pipeline (Current)

```
User Content

↓

FastAPI

↓

Summarization Module

↓

AI Summary

↓

Flutter
```

The AI component currently focuses on summarization.

---

# AI Pipeline (Future Vision)

The long-term architecture expands WhisperMarks into a proactive vocabulary companion.

```
Reading PDF

↓

Browsing Chrome

↓

Watching YouTube

↓

Reading Articles

↓

OCR / Browser Extension

↓

Vocabulary Detection

↓

Repeated Word Tracking

↓

Encounter Counter

↓

AI Importance Scoring

↓

Vocabulary Recommendation

↓

Meaning

↓

Pronunciation

↓

Examples

↓

Memory Tricks

↓

Revision Scheduler

↓

User Learns Naturally
```

Instead of relying on manual input, WhisperMarks will recognize repeated vocabulary encounters across supported applications and intelligently recommend the optimal moment for learning.

---

# Data Flow

```
User

↓

Flutter UI

↓

REST API

↓

FastAPI Backend

↓

SQLite Database

↓

AI Engine

↓

Response

↓

Flutter UI
```

---

# Privacy Design

Current MVP

- Vocabulary stored locally
- No third-party analytics
- User controls saved entries

Future Goal

- Maximum on-device AI inference
- Minimal cloud dependency
- User vocabulary never shared without permission

---

# Scalability

The modular architecture enables easy integration of:

- Browser extensions
- OCR engines
- Offline LLMs
- On-device embedding models
- Semantic search
- Cross-device synchronization

without requiring major architectural changes.

---

# Future System Architecture

```
                 Browser Extension
                        │
                        ▼
             Vocabulary Detector
                        │
                        ▼
          Encounter Frequency Tracker
                        │
                        ▼
               AI Importance Engine
                        │
      ┌─────────────────┴────────────────┐
      ▼                                  ▼

 Vocabulary Database          Learning Profile

      │                                  │
      └──────────────┬───────────────────┘
                     ▼

            WhisperMarks AI

                     ▼

     Personalized Vocabulary Learning
```

---

# Design Philosophy

Traditional vocabulary applications require users to remember what they want to learn.

WhisperMarks reverses this process.

Instead of asking users to study intentionally, it aims to observe repeated exposure, identify meaningful vocabulary, and help users learn naturally through intelligent AI assistance.

The current MVP validates the interaction model, while the architecture is intentionally designed to support this long-term vision with minimal changes.