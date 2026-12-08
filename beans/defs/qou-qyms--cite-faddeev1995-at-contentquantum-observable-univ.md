---
# qou-qyms
$schema: bean/1.0.0
title: Cite [faddeev1995] at folio/quantum-observable-universe/lean/QOU/QBeta/FaddeevPhiFullUniqueness…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-08T23:34:19Z
updated_at: 2026-11-28T23:31:27Z
parent: qou-1qhv
---

Retag FaddeevPhiFullUniqueness.lean:43 — the growth-based uniqueness characterisation is credited in the file's own docstring to the joint Faddeev–Kashaev work (a separate registered key), while this document supplies the solution and its functional equation, not a uniqueness theorem.

Source: `library/arxiv-hep-th-9504111v1/9504111v1.pdf` (`faddeev1995`)
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done-partial** (commit `17a9cf4e0`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). no held source states growth uniqueness; Ref now honest, uniqueness source still needed

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. The verdict was done-partial, so the residual named in the note stays open: status set to todo.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10205 (DeTurck-Gluck + Faddeev uniqueness citation drain) (`221f27296d7b303da28a5b787ae758e61e91b4bd`).
