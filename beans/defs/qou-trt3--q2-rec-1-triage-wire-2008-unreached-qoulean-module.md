---
# qou-trt3
$schema: bean/1.0.0
title: 'Q2-Rec-1: Triage & wire 2,008 unreached QOU/*.lean modules into paper exposition (L6 reachability ratchet)'
status: in-progress
type: task
priority: high
created_at: 2026-12-09T16:44:56Z
updated_at: 2026-12-27T14:45:00Z
parent: qou-aajn
---

Owner-approved Q2 Option 1 (2026-12-09): Classify all 2,008 QOU/*.lean modules unreached from .ts lean.ref or chapter sibling .lean files (Transcendental 693, MassTheory 373, Nuclear 234, BraidsAndKnots 152, Core 126, StandardModel 86, BringsSurface 84, ...) into: (a) substantive theorems -> author thm+proof triples or attach lean.ref; (b) strangler helper splits -> wire parent imports; (c) superseded experiments -> retire. Ratchet lean-root-coverage-audit.py downward.

## 2026-12-14 — re-measured, stays open (Stability backlog drain, qou-sfms batch D, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Re-measured at main bef0c2941d with `python3 scripts/lean-root-coverage-audit.py`: 7511 modules on disk, 5584 in the root closure, 1927 not in the root (26%; worst Transcendental 678, MassTheory 437, BraidsAndKnots 151, Nuclear 130, Core 115). The 2026-12-09 wiring commits (a509e3c9e3, 4bc428ea96, a4199490e4, 2aaea93820) took it from 2,008; the classification is far from done.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: content/exposition (owner-scoped). Verdict: open; content-wide reorg or QA drain under its own owner card. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-27 14:09Z — claimed by thread "Drain the stability epic" (session https://claude.ai/code/session_0151ZZJxkGoRHFMVuZf5E8hd)

Re-measured on main 801f7d798f with a static import walk: 23,827 modules, 20,844 in the root closure, 2,983 outside (13%; `scripts/lean-root-coverage-audit.py` gives 2,991). Of the 2,983: 131 are `lean.ref` targets of paper blocks that the root does not import; 1,208 are imported by nothing (cluster heads; 244 carry a `sorry`, 4 an `axiom`); 1,644 are imported only by other unreached modules. Classifying next; siblings please leave this bean to this thread.

## 2026-12-27 14:45Z — PR #20776: 2,991 -> 47 outside the root

PR #20776 (issue #20775), branch claude/project-thread-rx1xkx, head 6ace289ab6. Root imports added for 1,329 modules (131 named by paper lean.ref, 1,198 orphans); closure 20,836 -> 23,778 of 23,827. Two superseded MassTheory copies of Core modules retired to fsh-guts (c84d3a5c84). Static clash check clean; not compiled (needs the Lean lane on the root). The 240 "sorry" orphans were false positives: the word is in docstrings only. Left: 47 modules behind four real duplicate names (hasSubst_F in LiftingDescent; sin_sub_mul_cos_pos in the LogSine chain; reweight_is_coefficient_ratio in S5So3; Archimedean.NuclearConfig in skein_finiteness_bound), each needing a compiled Lean rename. Ledger /mnt/project-files/stability-epic-trt3/orphan-classification.tsv. Attaching each library module to the paper (part (a)) is the job of epic qou-qm2d, not this bean. Close once #20776 merges and the four clashes are fixed.
