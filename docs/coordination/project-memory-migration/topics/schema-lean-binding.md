---
name: schema-lean-binding
description: Tying JSON schemas/APIs to Lean decls — issue #11069; A now/B later; step 1 #11070 merged; markovZ CommRing + tags PR #11120 (2026-12-03)
metadata:
  type: project
  modified: 2026-12-03T22:20:00Z
---
Owner asked (2026-12-03) to tie APIs/JSON schemas to Lean definitions, reusing harness UML/JSON. Issue litlfred/qou#11069; mockups https://claude.ai/artifact/R7JT6P2hgFEcrRUEtW7mHT. Owner chose "A now, B later" (A = x-leanRef / `lean-ref:` tags + scripts/lean-ref-check.py; B = generate schemas from Lean structures later).

Step 1 PR #11070 merged. Canonical markovZ = QOU.MathlibExt.MarkovBondRule.markovZ (owner card). Owner then ruled CommRing, "weakest assumption": PR #11120 states it as q³·Ring.inverse(q²+1), IsUnit hypotheses only, IsUnit 6 replaces CharZero, and tags Rust/Python markov_z.

**Why:** copies of Lean names drift; checked links hold.
**How to apply:** qou-mass vendor mirror is stale (sync rewrites 141 files), so re-sync it separately. UML `<<lean:>>` stereotype needs cat-harness-tools push access. Related [[decision-card-format]].
