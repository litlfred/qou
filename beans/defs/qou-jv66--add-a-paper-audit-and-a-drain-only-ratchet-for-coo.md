---
# qou-jv66
$schema: bean/1.0.0
title: Add a paper audit and a drain-only ratchet for coordinates in definitions and statements
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:58:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-x2v3
---

No check covers the pages: `matrix-use-ratchet.py` and `pre-transcription-audit.py` read Lean only, and `vacuum-aether-axiom-audit.py` sorts pages by axioms, not by dependence on a basis.

Design:
- read labelled definitions first, statements second, proofs last;
- flag basis, matrix, determinant, normal form, ordering, ground vertex, chart, coordinate;
- skip a page declared as a chart, with a written reason;
- keep a baseline per page that may only shrink; a new page starts at zero;
- add a selftest with known positives and negatives, since this is a word matcher;
- warn first, and make it strict in `scripts/lean-qa.py` once the sorting task has reviewed the exceptions.

Reuse the reader in `vacuum-aether-axiom-audit.py` if it fits. Never raise a baseline. Follow `skills/local/strangler-guard.md`.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: built as scripts/chart-in-definition-audit.py (selftest, baseline, verdict file), a warning row in scripts/lean-qa.py; PR #21410. Reads definitions only. Left: statements and proofs, and making it strict once the 12 restatements are done.

Claimed by Swarm-1 (2026-12-31 15:29Z)
