# BeadLens

**Pocket-grade visual weld screening, backed by a shared quality ledger.**

Built for **Challenge 02: Superpowers in Your Pocket** (LightHouse × Serverpod Hackathon) using Flutter, Riverpod, Serverpod 4, PostgreSQL, and Serverpod Cloud.

---

## Live Deployment
- **Web App:** https://beadlens.serverpod.space/
- **API:** https://beadlens.api.serverpod.space/

## Honest Technical Scope
- **What BeadLens screens today:** **Visible surface weld features** from smartphone RGB captures (e.g., surface cracks, surface porosity, undercut, spatter, overlap/slag).
- **What RGB cameras cannot detect:** Internal/subsurface defects such as subsurface porosity or lack of penetration. Those require radiographic (RT) or ultrasonic (UT) inspection (e.g., the RIAWELC 24,407-radiograph dataset in a future dual-modality pipeline).
- **Human-in-the-loop:** AI findings are clearly tagged with their model provenance (`roboflow_hosted` or `manual_review_fallback`), never fabricate confidence scores, and can be confirmed, edited, or supplemented manually by the inspector.

## Architecture
- `cu_conquist_server/`: Serverpod 4.2.0 backend with PostgreSQL ORM, Serverpod Auth (`serverpod_auth_idp_server`), private signed file storage (`serverpod_cloud_storage`), and `DefectAnalyzer`.
- `cu_conquist_client/`: Generated type-safe Serverpod RPC client.
- `cu_conquist_flutter/`: Flutter + Riverpod app with guided `camera` + `sensors_plus` tilt/stability HUD, on-device glare/brightness pre-check, interactive normalized bounding-box annotation, and shareable inspection reports.

## Request Flow
`Flutter App → Generated Client → Serverpod Endpoint (auth + workshop check) → Private Cloud Storage / PostgreSQL (+ DefectAnalyzer) → Typed Response`

## Secrets & Security
- API keys (`roboflowApiKey`, database credentials) are **never** committed to Git or bundled in Flutter.
- Local secrets live in `cu_conquist_server/config/passwords.yaml` (gitignored); production secrets live in Serverpod Cloud (`serverpod cloud password set`).
