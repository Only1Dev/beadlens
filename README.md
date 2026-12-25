# BeadLens

**Pocket-grade visual weld screening, backed by a shared quality ledger.**

Built for **Challenge 02: Superpowers in Your Pocket** (LightHouse × Serverpod Hackathon) with Flutter, Riverpod, Serverpod 4, PostgreSQL, and Serverpod Cloud.

---

## Live Links
- **Web App:** https://beadlens.serverpod.space/
- **API:** https://beadlens.api.serverpod.space/
- **Repository:** https://github.com/Only1Dev/beadlens

## Key Features
- **Guided Weld Capture:** Live camera viewfinder with precision corner-bracket optical reticle, real-time accelerometer tilt and steadiness guidance (digital spirit-level bubble), lighting/glare pre-check, and optional photo upload for saved weld specimens.
- **Surface Screening & Annotation:** Automated visual surface defect screening (surface crack, surface porosity, undercut, weld spatter, slag/inclusion, overlap) with normalized pinch-to-zoom bounding boxes, overlay mode toggle (`All Boxes` / `Confirmed` / `Raw Photo`), manual tap-to-pin defect boxes, and editable category/severity/note reviews.
- **NDT Impact & Area Coverage:** Calculates affected frame area % from localized defect regions and attaches structured NDT engineering impact guidance for Pass / Review / Fail verdicts.
- **Synchronized Workshop Ledger:** Multi-user team workspaces connected via a 6-character join code, private signed image storage, live updates via Serverpod Streams, search by weld tag/material, **Leave / Switch Workshop**, and **Before / After Re-Weld Comparison**.
- **Analytics & Reports:** Reviewed weld pass-rate arc gauge, surface defect distribution chart, and formatted shareable inspection reports.

## Architecture
```text
Flutter App (Web / Mobile)
  -> Generated Type-Safe Client (cu_conquist_client)
  -> Serverpod 4 Endpoints (cu_conquist_server, login + workshop-scoped auth)
  -> Private Cloud Storage & PostgreSQL (+ real-time Streams)
  -> Typed Response
```

### Packages
- `cu_conquist_server/` — Serverpod 4.2.0 backend, `.spy.yaml` models & PostgreSQL migrations, Email Auth, signed private file storage, real-time `WorkshopEvent` stream, screening service, KPI analytics, and report generation.
- `cu_conquist_client/` — Generated type-safe RPC client.
- `cu_conquist_flutter/` — Responsive Warm Ivory Flutter + Riverpod app (desktop sidebar & 2-column split views, mobile bottom navigation & guided camera capture).

## Technical Scope
- **Current scope:** Visible **surface** weld features captured in standard RGB imagery.
- **Out of scope for RGB cameras:** Internal/subsurface discontinuities (e.g., subsurface porosity, lack of penetration), which require radiographic (RT) or ultrasonic (UT) non-destructive testing.

## Local Setup & Security
1. Open the repository with **Serverpod App Studio** (or Flutter 3.44+ & Serverpod CLI 4.2.0).
2. Run database migrations via App Studio (`Ctrl+M`) or `serverpod create-migration` / start.
3. Configure API credentials strictly via `cu_conquist_server/config/passwords.yaml` (gitignored) locally or via `serverpod cloud password set <NAME>` in production. No secrets are committed to this repository or bundled in the client app.

## Project Summary File
See [PROJECT_DESCRIPTION.txt](PROJECT_DESCRIPTION.txt) for a concise plain-text overview ready for sharing.
