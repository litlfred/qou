---
# qou-02zy
$schema: bean/1.0.0
title: 'Δ₁ Hodge Laplacian on Bring 1-cochains: typed spectrum and Green function (60 = 29 + 23 + 8)'
status: completed
type: task
priority: normal
created_at: 2026-11-29T17:29:31Z
updated_at: 2026-12-19T02:06:49Z
parent: qou-tpzf
---

Thread 'Find QOU's version of Ampère and Biot–Savart' (2026-11-29). Build Δ₁ = d₀d₀ᵀ + d₁ᵀd₁ on the 60 edges of the Bring map from BringAmpereWire.d0M/d1M. Prove nonzero spec Δ₁ = nonzero spec Δ₀ ∪ nonzero spec Δ₂ with multiplicities 29 + 23, ker Δ₁ = 8 (cf. qou-xued), decompose by S₅ types, and give the Green function Δ₁⁺. This is the 1-form analogue of BringDiscreteSunset's Δ₀⁺, and the vector potential A = Δ₁⁺ (d₁ᵀ I-type sources) is the 1-form Biot–Savart. Exact, decide +kernel. No physical constant.
## Done when
Lean file with Δ₁ spectral identities and the Δ₁⁺ Green function, 0 sorry.

## 2026-11-29 progress (PR #10424)
BringHodgeOneForms.lean: Δ₁ built sparsely from d0M/d1M, Δ₀ = lapM, Green function Δ₁G₁ = 1 − P proved; intertwiners Δ₁d₀ = d₀Δ₀, Δ₁d₁ᵀ = d₁ᵀΔ₂ in WeightedAmpere.lean. Open: S₅-typed decomposition of Δ₁ (Δ₂ has eigenvalues 5 ± √5, mult 6 each, so the face side is not rational).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — S₅-typed spectrum computed (owner card "Open the probe PR"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Probe PR litlfred/qou#14877 (issue #14874), `computations/probes/bring_hodge_one_form_types/`, preregistered 4c37757733, exact. C¹ = sgn ⊕ 4 ⊕ 3·4′ ⊕ 2·5 ⊕ 3·5′ ⊕ 3·6; spec Δ₁ = 0⁸ 2¹¹ 4¹⁰ 5⁴ 6¹⁰ 7⁴ 10¹ (5±√5)⁶; harmonic space 4′ ⊕ 4′; 5±√5 entirely in type 6. Left open: a Lean statement of the typed decomposition (the "done when" asks for Lean).

## 2026-12-19 — completed (thread "Drain work items on epics")
PR #15379 (merge 3fa8048f39) adds the Lean the last open item asked for: c1_s5_typed_basis_orthogonality_and_characters, delta1_eigenvalues_and_hodge_provenance, type6_golden_zsqrt5_eigenspace_split (C¹ = sgn ⊕ 4 ⊕ 3·4′ ⊕ 2·5 ⊕ 3·5′ ⊕ 3·6, spec Δ₁ as in the probe). Green function was already on main (PR #10424). Done-when met.
