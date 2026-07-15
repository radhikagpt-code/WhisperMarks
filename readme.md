# 🧠 WhisperMarks

### *Never forget a word you almost learned.*

WhisperMarks is an AI-powered vocabulary companion that transforms repeated encounters with unfamiliar words into lasting knowledge.

---

# 📖 Overview

Every day, we come across unfamiliar words while scrolling social media, reading articles, studying PDFs, watching videos, or chatting with friends.

The first time, we ignore them.

The second time, they seem familiar.

The third time, we experience that frustrating feeling:

> **"I've definitely seen this word before... but I still don't know what it means."**

WhisperMarks was born to solve exactly this problem.

Instead of expecting users to memorize vocabulary intentionally, WhisperMarks aims to recognize words that naturally appear multiple times across a user's digital life and intelligently bring them back when they matter.

Imagine seeing the word **"superficial"** while browsing Chrome.

Then encountering it again in a PDF.

Then reading it in an Instagram caption.

Instead of letting those encounters disappear, WhisperMarks would quietly notice the repetition and say:

> **You've encountered "superficial" 4 times this week. Ready to finally learn it?**

With one tap, the user receives:

- Meaning
- Pronunciation
- Contextual examples
- Synonyms
- AI-generated explanation
- Revision reminders

Learning vocabulary becomes effortless because it follows curiosity instead of forcing memorization.

---

# 🚀 Current MVP

The current prototype demonstrates the core learning workflow.

Users can:

- Save unfamiliar words manually
- Store context or sentences
- Organize vocabulary
- Search saved words instantly
- Generate AI summaries
- Edit and delete entries

This validates the overall experience while providing a functional AI-assisted vocabulary manager.

---

# 🌟 Product Vision

Our long-term vision goes far beyond manual note-taking.

Future versions of WhisperMarks aim to become an intelligent vocabulary companion capable of:

- Detecting unfamiliar or repeatedly encountered words across supported applications
- Identifying learning patterns automatically
- Tracking vocabulary exposure frequency
- Recommending the perfect moment to learn a word
- Creating personalized revision schedules
- Building a user's vocabulary profile over time
- Supporting completely on-device AI processing for privacy-first learning

Rather than asking users to create notes, WhisperMarks aspires to quietly work in the background and transform repeated exposure into genuine understanding.

---

# 💡 Why WhisperMarks?

Most vocabulary apps require users to actively study.

WhisperMarks follows a different philosophy.

People don't struggle because they never see new words.

They struggle because they see them repeatedly without ever connecting those encounters into learning.

WhisperMarks bridges that gap.

It turns déjà vu into knowledge.

---

# 🛠 Technology Stack

### Frontend
- Flutter
- Dart
- Material Design 3

### Backend
- FastAPI
- Python

### Database
- SQLite
- SQLAlchemy

### AI
- Local AI summarization module

---

# 📂 Project Structure

```text
WhisperMarks/
│
├── client/
├── docs/
├── mobile/
├── screenshots/
├── scripts/
├── server/
├── shared/
├── storage/
├── tests/
├── whispermarks_app/
└── readme.md
└── architecture.md
```

---

# ⚙️ Setup

## Backend

```bash
cd server
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Backend:

```
http://127.0.0.1:8000
```

Swagger:

```
http://127.0.0.1:8000/docs
```

---

## Flutter

```bash
cd mobile
flutter pub get
flutter run
```

---

# 📷 Demo

A demonstration video is included with the project submission showcasing:

- Adding vocabulary
- AI summarization
- Search
- Editing
- Deleting
- Overall application workflow

---

# 🔒 Privacy

Current MVP stores vocabulary locally.

The long-term vision is to perform vocabulary recognition and AI processing primarily on-device wherever possible, minimizing the need for cloud processing and keeping users in control of their learning data.

---

# 🔮 Future Roadmap

- Automatic vocabulary detection
- Background learning assistant
- Browser integration
- PDF vocabulary extraction
- OCR from images
- Cross-platform synchronization
- AI-generated quizzes
- Spaced repetition
- Smart revision reminders
- Personalized vocabulary analytics

---

# 📷 Screenshots

## 🏠 Home Screen

The landing page of WhisperMarks displaying the application branding, search bar, and saved vocabulary list.

![Home](screenshots/home.png)

---

## ➕ Add Word

Users can save a newly encountered vocabulary word along with its context and category.

![Add Word](screenshots/add.png)

---

## 🔍 Search

Instantly search previously saved words using the built-in search functionality.

![Search](screenshots/search.png)

---

## ✨ AI Summary

Generate a concise AI-powered explanation of a saved vocabulary entry to make revision quicker and easier.

![AI Summary](screenshots/summary.png)

---

## ✏ Edit Word

Modify previously saved vocabulary entries whenever new information or better context becomes available.

![Edit](screenshots/edit.png)

---

## 🗑 Delete Word

Remove vocabulary entries that are no longer required using the delete option.

![Delete](screenshots/delete.png)

---

# 👨‍💻 Built For

On-Device AI Hackathon 2026

WhisperMarks is an evolving project focused on redefining vocabulary learning through intelligent AI assistance.

Our current submission represents the MVP. The vision is to evolve it into a proactive, privacy-first vocabulary companion that learns alongside its users.

---

*"The best vocabulary app shouldn't ask you to study more—it should help you remember what life has already tried to teach you."*