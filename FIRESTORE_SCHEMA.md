# Firestore Schema — Nix (Zero-Waste Digital Agent)

**Sprint 1 · Users, Sessions, Credits**

---

## Overview

| Collection        | Purpose                                      | Owner field | Deletes      |
|-------------------|----------------------------------------------|-------------|--------------|
| `users`           | User profile, credit balance, settings       | doc id = uid| ❌ Disabled   |
| `users/{uid}/credits` | Optional credit ledger (audit)          | parent      | ❌ Cloud Functions only |
| `scan_sessions`   | Scan runs (junk detection, summaries)        | `userId`    | Via `action_jobs` |
| `action_jobs`     | Queue for destructive actions (Rule #1)      | `userId`    | ✅ Allowed    |
| `assets`          | Digital assets (thumbnails only — Rule #2)   | `userId`    | Via `action_jobs` |
| `trash`           | Soft-deleted items (Trash album)             | `userId`    | ✅ Allowed    |

**Core rules:** No silent deletes (→ `action_jobs` or `trash`); privacy-first (256px thumbnails only); structured AI JSON; credit ledger checked before AI.

---

## 1. Users

**Path:** `users/{userId}`  
**Document ID:** Firebase Auth `uid`

| Field             | Type     | Required | Description |
|-------------------|----------|----------|-------------|
| `credits`         | `number` | ✅       | Available AI credits. Check before any AI command (Rule #4). |
| `createdAt`       | `timestamp` | ✅   | First write (e.g. on sign-up). |
| `lastCreditUpdate`| `timestamp` | ❌   | Last credit change (deduct/grant). |
| `plan`            | `string` | ❌       | e.g. `free`, `pro_monthly`. |
| `settings`        | `map`    | ❌       | `vaultEnabled`, `scanBatchSize`, etc. |
| `metadata`        | `map`    | ❌       | Extra app-specific fields. |

**Initialization:** Set on first sign-up via `CreditService.initializeUserCredits` (e.g. `credits: 10`).  
**Credits:** Prefer server-side updates (Cloud Functions). Client may write only when allowed by rules.

---

## 2. Credits (Ledger)

**Path:** `users/{userId}/credits/{creditId}`  
**Purpose:** Optional audit log of credit changes. Balance lives on `users/{userId}.credits`.

| Field       | Type       | Required | Description |
|------------|------------|----------|-------------|
| `delta`    | `number`   | ✅       | Change (+/-). |
| `reason`   | `string`   | ❌       | e.g. `ai_scan`, `purchase`, `grant`. |
| `createdAt`| `timestamp`| ✅       | When the change occurred. |

**Access:** Read by owner; write only via Cloud Functions (rules enforce this).

---

## 3. Sessions (Scan Sessions)

**Path:** `scan_sessions/{sessionId}`  
**Owner:** `userId`

| Field       | Type       | Required | Description |
|------------|------------|----------|-------------|
| `userId`   | `string`   | ✅       | Owner (Firebase Auth `uid`). |
| `status`   | `string`   | ✅       | e.g. `pending`, `processing`, `completed`, `failed`. |
| `startedAt`| `timestamp`| ✅       | Session start. |
| `endedAt`  | `timestamp`| ❌       | Session end. |
| `summary`  | `map`      | ❌       | `junkCount`, `bytesSaved`, `cloudCostSaved`, etc. |
| `metadata` | `map`      | ❌       | Extra session-specific fields. |

**Indexes:** Composite on `userId` + `startedAt` (desc) for “my sessions” queries.  
**Deletes:** Not allowed directly; use `action_jobs` (e.g. `delete_session`, `move_to_trash`).

---

## 4. Action Jobs (No Silent Deletes — Rule #1)

**Path:** `action_jobs/{jobId}`

| Field              | Type       | Required | Description |
|--------------------|------------|----------|-------------|
| `userId`           | `string`   | ✅       | Owner. |
| `type`             | `string`   | ✅       | `delete_asset`, `delete_session`, `move_to_trash`, `permanent_delete`. |
| `targetId`         | `string`   | ✅       | Document or asset id. |
| `targetCollection` | `string`   | ❌       | `assets`, `scan_sessions`, etc. |
| `status`           | `string`   | ✅       | `pending`, `processing`, `completed`, `failed`, `cancelled`. |
| `metadata`         | `map`      | ❌       | Reason, `originalCollection`, etc. |
| `createdAt`        | `timestamp`| ✅       | |
| `updatedAt`        | `timestamp`| ✅       | |

**Indexes:** Composite on `userId`, `status`, `createdAt` (desc) for pending-job and activity queries.

---

## 5. Assets & Trash

**Assets** (`assets/{assetId}`): `userId`, `sessionId`, `localAssetId`, `thumbHash`, `metadata`, `labels`, `reviewDecision`.  
**Trash** (`trash/{itemId}`): Soft-deletes; same ownership and indexing patterns as assets.  
**Privacy (Rule #2):** Store only 256px thumbnails (or references); no full-res uploads.

---

## 6. Naming & Conventions

- **Collections:** `users`, `scan_sessions`, `action_jobs`, `assets`, `trash`. Use `userId` (not `uid`) in documents for ownership when querying.
- **Timestamps:** `createdAt`, `updatedAt`, `startedAt`, `endedAt`, `lastCreditUpdate` — Firestore `timestamp`.
- **No silent deletes:** Direct `delete` on users, sessions, assets disabled; use `action_jobs` or `trash`.

---

## 7. Security Rules Summary

| Collection        | Read        | Create       | Update       | Delete        |
|-------------------|------------|--------------|--------------|---------------|
| `users/{userId}`  | Owner      | Auth + own id| Owner        | ❌            |
| `users/.../credits` | Owner    | ❌           | ❌           | ❌            |
| `scan_sessions`   | Owner      | Auth + `userId` | Owner    | ❌            |
| `action_jobs`     | Owner      | Auth + `userId` | Owner    | Owner         |
| `assets`          | Owner      | Auth + `userId` | Owner    | ❌            |
| `trash`           | Owner      | Auth + `userId` | Owner    | Owner         |

---

## 8. Credit Flow (Rule #4)

1. Before running an AI command: **read** `users/{uid}.credits` and ensure `credits >= required`.
2. Deduct/grant credits via Cloud Functions (or allowed client writes); update `lastCreditUpdate`.
3. Optionally append a `users/{uid}/credits` ledger doc per change.
