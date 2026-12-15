---
# qou-trt3
$schema: bean/1.0.0
title: 'Q2-Rec-1: Triage & wire 2,008 unreached QOU/*.lean modules into paper exposition (L6 reachability ratchet)'
status: todo
type: task
priority: high
created_at: 2026-12-09T16:44:56Z
updated_at: 2026-12-15T13:00:00Z
parent: qou-aajn
---

Owner-approved Q2 Option 1 (2026-12-09): Classify all 2,008 QOU/*.lean modules unreached from .ts lean.ref or chapter sibling .lean files (Transcendental 693, MassTheory 373, Nuclear 234, BraidsAndKnots 152, Core 126, StandardModel 86, BringsSurface 84, ...) into: (a) substantive theorems -> author thm+proof triples or attach lean.ref; (b) strangler helper splits -> wire parent imports; (c) superseded experiments -> retire. Ratchet lean-root-coverage-audit.py downward.

## 2026-12-14 — re-measured, stays open (Stability backlog drain, qou-sfms batch D, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Re-measured at main bef0c2941d with `python3 scripts/lean-root-coverage-audit.py`: 7511 modules on disk, 5584 in the root closure, 1927 not in the root (26%; worst Transcendental 678, MassTheory 437, BraidsAndKnots 151, Nuclear 130, Core 115). The 2026-12-09 wiring commits (a509e3c9e3, 4bc428ea96, a4199490e4, 2aaea93820) took it from 2,008; the classification is far from done.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.
