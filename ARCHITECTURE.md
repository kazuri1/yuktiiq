# Architecture & Roadmap: Financial Tracker

This document outlines the technical architecture, design philosophy, and future roadmap for the Financial Tracker application.

## 🏗️ Technical Architecture

The application follows **Clean Architecture** principles to maintain a strict separation of concerns, ensuring scalability and ease of testing.

### 1. Presentation Layer (Frontend)
- **Framework**: Flutter (Material 3).
- **State Management**: **Riverpod** (Functional & Type-safe).
- **Design System**: Shadcn-inspired **Dark Mode** (Zinc palette) with minimalist 1px borders and high-contrast typography.
- **Key Folders**: `lib/presentation/pages/`, `lib/presentation/providers/`.

### 2. Domain Layer (Logic)
- **Purpose**: Contains the core business logic and repository interfaces.
- **Key Folders**: `lib/domain/entities/`, `lib/domain/repositories/`.

### 3. Data Layer (Backend)
- **Database**: **Isar** (High-performance, local-first NoSQL database for $0 cost).
- **External Integration**: `telephony` plugin for Android-native SMS detection.
- **Key Folders**: `lib/data/models/`, `lib/data/repositories/`.

## ✨ Core Features: Deep Dive

### 1. Local-First Database (Isar)
- **Concept**: We use **Isar** as our primary source of truth. As a non-relational, high-performance database, it allows for sub-millisecond queries while keeping all user data strictly on-device.
- **Why?**: This ensures **zero operational costs** (no server fees) and maximum **privacy**.
- **Implementation**: Models like `Account` and `Transaction` are annotated with `@collection`. We use **Riverpod** to provide a reactive stream of data to the UI.

### 2. SMS Detection Engine
- **Concept**: Automated transaction tracking via incoming bank notifications.
- **Implementation**:
    - **Telephony Plugin**: Listens for incoming SMS in the background (Android only).
    - **Staging Area**: Detected transactions are stored as "Drafts". Users MUST confirm these before they are committed to the main ledger, preventing accidental double-entry.
    - **Regex Parsing**: Optimized patterns detect amounts (e.g., `INR 500.00`) and merchants from common Indian bank formats.

### 3. Shadcn Design System
- **Concept**: A minimalist, high-end "Dark Mode" inspired by modern web design.
- **Implementation**:
    - **Zinc Palette**: Custom color tokens (`#09090b` background) ensure a professional, clutter-free environment.
    - **Component Design**: Every card uses a 1px border (`#27272a`) rather than heavy elevations, reducing visual noise and emphasizing content.

### 4. Smart Summaries
- **Concept**: Real-time financial health overview.
- **Implementation**: Automated computation of Total Balance and Monthly Income/Expense ratios across all linked accounts.

---

## 🚀 Future Roadmap

### Phase 1: AI Integration (Groq)
- **Smart Categorization**: Using Groq LLM (LLaMA 3) to accurately categorize transactions from SMS snippets.
- **AI Financial Advisor**: A chat interface providing insights on spending habits and debt management.

### Phase 2: Advanced Financial Tools
- **Amortization Calculator**: Interactive sliders for loan interest rates and tenures.
- **Preclosure Planner**: Automated logic to calculate savings from early loan payments.
- **Multi-Currency Support**: Real-time conversion for international tracking.

### Phase 3: Visual Analytics
- **Dynamic Charts**: Interactive spending trends using `fl_chart`.
- **Budgeting Alerts**: Real-time notifications when reaching category limits.

### Phase 4: Cloud Sync (Self-Hosted)
- Option to sync data to a private Supabase or Appwrite instance while maintaining local-first speed.
