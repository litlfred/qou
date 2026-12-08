---
# qou-qc8k
$schema: bean/1.0.0
title: Cite [habiro2002] at QOU.BraidKnot.HabiroNewtonLadder
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:35:10Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

HabiroNewtonLadder.lean:59 cites [habiro2002] for the Habiro-Le colored-Jones double-Pochhammer formula; the same file already cites habiro2004cyclotomic correctly at line 18. Align line 59 with line 18.

Source: `habiro2002` (bib key; PDF not committed to this repo)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `6045aa23b`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). habiro2000 §3 eq(2), held

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
