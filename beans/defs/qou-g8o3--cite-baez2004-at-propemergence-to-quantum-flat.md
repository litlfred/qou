---
# qou-g8o3
$schema: bean/1.0.0
title: 'Cite [baez2004] at prop:emergence-to-quantum-flat'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:34:21Z
updated_at: 2026-11-21T12:54:01Z
parent: qou-1qhv
---

Replace or supplement the [baez2004] citation on the quantum-flatness/fake-curvature claim with [baez-schreiber2007], which actually contains the 2-connection and vanishing-fake-curvature material; keep [baez2004] only where 2-group structure per se is invoked.

Source: `baez2004` (bib key; PDF not committed to this repo)
Relevance: **tangential** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

## 2026-11-21 — cite-intake drain (wave 1)

Verdict: **done** (commit `7d4bc51ac`, branch `claude/cite-intake-drain-2026-11-21`, PR #8818, issue #8814). Same commit: baez2004 kept only for 2-groups; wrong ATMP DOI in Lean docstring replaced by arXiv math/0307200.

Superseded-premise check: the edited text was read against `docs/coordination/owner-rulings.md` (photon 1+φ₀σ₀+φ₁σ₁+φ₀₁σ₀σ₁⁻¹; electron σ₀σ₁σ₀ with Hopf closure; up quark an unknot strand; two-term Lagrangian trace; T(2,n_s) withdrawn; no virtual photons). None of these forms is asserted or relied on in the cited sentences.

Status stays in-progress until PR #8818 merges.

## 2026-11-21 — PR #8818 merged

The cite-intake work above landed on main. Status set to completed.
