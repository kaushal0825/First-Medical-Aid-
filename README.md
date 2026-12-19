# 🩺 Symptom Awareness & Care Routing Platform

A polyglot health-awareness and pre-arrival care-routing web platform combining a **C++ deterministic scoring & guardrail engine**, a **TypeScript/React web interface**, and **server-proxied Map & Routing APIs**. Users can check overlapping symptom clusters, inspect short verified articles and allowlisted video explainers, route from **any typed origin location** to nearby hospitals or 24-hour pharmacies, and review pre-arrival first-aid steps.

> **Educational Notice:** This project is an informational awareness and navigation tool—not a medical device, clinical diagnosis, or prescription guide. For life-threatening emergencies, contact local emergency services immediately (e.g., **112 / 108** in India).

---

## ✨ Core Features

1. **Structured Symptom Intake:** Guided selection, autocomplete, synonym mapping, onset, duration, and severity.
2. **Deterministic Matching & Tiered Output:** C++-backed rule/weight scoring grouped into educational match bands.
3. **Emergency Red-Flag Override:** Immediate urgent-care/ER routing that bypasses standard quizzes.
4. **Origin-Agnostic Map & Facility Routing:** Geocodes any user-supplied origin (address, city, landmark, PIN, or map pin—plus optional GPS) and computes distance, ETA, and directions to hospitals, clinics, and 24/7 pharmacies.
5. **Disease-Intersection First-Aid Matrix:** Pre-arrival steps and escalation signs across overlapping symptom clusters.
6. **Curated Short Articles:** Scannable overviews, home-care basics, and escalation criteria (no dosing tables).
7. **Vetted Video Explainers:** Allowlisted educational video cards with source labels and fallback handling.
8. **Respectful Nonsense / Implausible-Input Guardrail:** Catches joke or contradictory inputs with a brief satirical opener and a concise, non-shaming note on real illnesses.
9. **Plain-Language & Readability Toggle:** Switches between everyday phrasing and light anatomical terms.
10. **Anonymized Input Audit & Replay:** Shows which inputs influenced each match tier.
11. **Saved Checklists & Export:** Printable/JSON/text summary for clinician visits (no default PII storage).
12. **API Key, Caching & Rate-Limit Security:** Server-side API proxy, caching, and degraded-mode fallbacks.
13. **Automated Evaluation Suite:** Regression fixtures for emergencies, comorbidities, ambiguous locations, and guardrail cases.

---

## 🧩 Architecture

```text
[ React / TypeScript Web GUI (Vercel) ]
        │                    │
        ▼ (Wasm / API)       ▼ (HTTPS + Proxy)
[ C++ Triage & Guardrail ]  [ Backend API (Node / FastAPI) ]
                             ├── Geocoding, Places & Routing APIs (server-held keys)
                             ├── Curated Condition & First-Aid Store
                             └── Cache & Anonymized Telemetry
🔐 Environment Variables
Configure keys on the server/proxy (and Vercel Project Environment Variables), never in client bundles:

Code snippet
MAPS_API_KEY=your_server_maps_api_key
ROUTING_API_KEY=your_routing_api_key
CACHE_TTL_SECONDS=900
🗺️ Build Roadmap
Weeks 1–2: Symptom/condition JSON schemas, source-cited seed data, API contracts, safety copy.

Weeks 3–4: C++ scoring & guardrail module (Wasm/service), backend proxy, caching, unit tests.

Weeks 5–6: React/TypeScript UI, origin-to-facility map routing, article/video drawers, fallback states.

Weeks 7–8: Golden test suite, privacy/rate-limit audit, architecture deck, demo video.

👤 Author
Kaushal Joshi — Systems & Web Developer
