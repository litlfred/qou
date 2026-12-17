---
# qou-2rad
$schema: bean/1.0.0
title: 'Cite [zhao2010-standard-relations] at conj:cl3-zeta5-geometric-realization'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:33Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

The reference exists and its own note names this block as the intended consumer, but no block cites it; the candidates list currently enumerates weight-3 level-5 forms with no relation-space bound.

**From the source**
- the standard-relations framework + the level dichotomy (abstract, and the d(w,N) discussion) — For standard levels (N = 1, 2, 3 or p^n with p >= 5) the four families of standard relations are conjectured to generate all Q-linear relations among MPVs of a given weight and level, improving the Deligne-Goncharov lower bound on d(w,N) for N > 3.
  Use here: Bounds the dimension of the weight-3, level-5 MPV space in which the Cl_3(2 pi / 5) closed-form candidates live, which is what conj:cl3-zeta5-geometric-realization enumerates without a stated independence bound.

Source: `library/zhao-standard-2010/Zhao_standard_2010.pdf` (`zhao2010-standard-relations`)
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `eefb8581c`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). Zhao §1.1,§6,§7.4 verified

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
