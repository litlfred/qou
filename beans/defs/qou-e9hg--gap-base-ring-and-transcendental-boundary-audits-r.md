---
# qou-e9hg
title: 'GAP: base-ring and transcendental-boundary audits red on main (grew past baseline)'
status: todo
type: bug
created_at: 2026-12-01T09:02:31Z
updated_at: 2026-12-01T09:02:31Z
---

Post-merge QA, 2026-12-01 ~03:40Z, on main f8e0a142da8:
- scripts/base-ring-audit.py --check: exit 1. Algebraic side 1597 files (baseline 1253); grew 514, stale 11. Totals field-class 3151, field-tactic 3695.
- scripts/transcendental-boundary-audit.py --check: exit 1. 371 outside the boundary (baseline 303); 68 new, 0 gone. Examples: QOU/Observations/QCltMarkovJones{Positivity,Root}.lean and QCltMarkovSpectralMeasure.lean.
Both were ALREADY red before the 2026-11-30 merge batch: at 87c387e208e, base-ring grew 469 and transcendental 56 new. The day's merges (M_tower batch, ν_q, ASEP) added about +45 and +12.
Next: triage each NEW file (a genuine archimedean need, so move it behind the boundary or add it to the baseline with a reason; or a gratuitous ℝ/field, so fix it per AGENTS.md §7c), then run --shrink for the 11 stale entries. Do not widen a baseline to get green without the per-file reason.
Found by coordinator session_01EucfRmMzrEARLFNgZfhwsQ.
