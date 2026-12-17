---
# qou-o6x4
$schema: bean/1.0.0
title: 'Cite [habiro2000] at prop:habiro-pochhammer-bridge'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:30Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

Five Lean sites attach DOI 10.2140/gt.2000.4.227 to a key whose registry entry states it has no DOI and is unrefereed RIMS proceedings. Remove or correct the DOI at habiro-pochhammer-bridge.lean:12, a8-partition-function-identity.lean:58, cyclotomic-strand-doubling.lean:34,100.

Source: `library/1172-3/1172-3.pdf` (`habiro2000`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `d9222fc77`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). 3 sites; s002220000013 DOI on habiro2000 in DeltaLambdaSignRule/TwoRoutesProtonMass left (different claim, needs key decision)

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
