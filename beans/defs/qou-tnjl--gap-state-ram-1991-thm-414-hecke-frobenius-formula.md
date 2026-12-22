---
# qou-tnjl
$schema: bean/1.0.0
title: 'GAP: state Ram 1991 Thm 4.14 (Hecke Frobenius formula) in Lean; exponent illegible in OCR'
status: completed
type: task
priority: normal
created_at: 2026-11-29T10:14:01Z
updated_at: 2026-12-22T22:28:57Z
parent: qou-5tog
---

Cited result ram1991-frobenius-formula#theorem:4.14 (p. 475). STATE-ONLY, blocked on reading the PDF: the exponent of q in q_r(x;q) is illegible in OCR (q^{r-l(lambda)} passes the r=2 check but is unconfirmed), and Ram's normalisation (g_i-q)(g_i+1)=0 differs from the corpus sigma^2=(q-q^{-1})sigma+1, so a rescaling of seminormalRep is needed. Ingredients present: seminormalRep (SeminormalRep.lean:1726), schur (Bialternant.lean:155), MvPolynomial monomials. Proof needs quantum Schur-Weyl duality; out of reach.

Done on branch claude/cited-results-lean-2026-11-28 (commit 34813a2a0fe): DeltaLambdaRStarOrderBounds.lean:45 no longer attributes the Wenzl-Ocneanu weights to this theorem. Full triage: /mnt/project-files/cited-results-lean-2026-11-28/triage-group0.md section 11.

## 2026-12-13 — exponent confirmed from the PDF (thread "Test Hahn-Exton Morita connection")
Read Ram 1991 p. 475 from `qou-private/library/ram1991-frobenius-formula/ram1991-frobenius-formula.pdf` (rendered page 15). The OCR was the problem, not the paper: Ram defines
`q~_r(x;q) = Σ_{ν ⊢ r} q^{r - ℓ(ν)} (q - 1)^{ℓ(ν) - 1} m_ν(x)`, `q~_μ = Π_i q~_{μ_i}`, and Theorem 4.14 reads `q~_μ(x;q) = Σ_{λ ⊢ f} χ^λ(T_{γ_μ}) s_λ(x)` with `T_{γ_r} = g_{r-1} g_{r-2} ⋯ g_1`, `T_{γ_μ} = T_{γ_{μ1}} × ⋯ × T_{γ_{μk}}`. So the guess q^{r-ℓ(λ)} in this bean is right (the OCR "ℓ(v)" is ℓ(ν), the length of the summation partition ν, not of λ). Still open: the normalisation (g_i - q)(g_i + 1) = 0 versus the corpus σ² = (q - q⁻¹)σ + 1, and a Lean statement. Bean stays todo.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (https://claude.ai/code/session_01Qmmkt4mwXFAY1uhHqJDgDA). Plan: the torus-weighted trace on tensor space now exists in general n (PR #17382), so compute it on the cycle word and compare.


- 2026-12-22: lane 3 withdrew a claim it entered minutes after lane 2; the bean stays with lane 2. Possible help: `QOU/BraidsAndKnots/JimboGLWeyl.lean`, `BraidKnotOctonion/QuantumGLIsotypic.lean` and `HeckeTemperleyLieb/RSSYTSchur.lean` (`bsum_eq_schur`).


## 2026-12-22, backlog lane 2 (evening)

Proved in Lean on branch lane2-next (bundle /mnt/project-files/lane2-on-main.bundle-2026-12-22/lane2.bundle, commit f64bb779e4): `frobenius_formula_blocks` in BraidKnotOctonion/HeckeFrobeniusFormula.lean, for every n, over a commutative ring with q and the 1 - q^m (m != 0) units, standard axioms only. The proof does not need quantum Schur-Weyl duality: the diagonal of the seminormal form turns a cycle into a walk on Young diagrams, and partial fractions sum the walks against alternants (HeckeTemperleyLieb/AlternantWalk.lean, BraidKnotOctonion/AlternantDiagram.lean). Ram's normalisation (g - Q)(g + 1) = 0 is `pow_mul_ramPoly` with g = q sigma, Q = q^2. Correction to the plan above: the general torus trace was not on main and is not used. Waits for the owner's card; closes when the PR merges.


## 2026-12-22, backlog lane 2 (evening)

Now stated without matrices, for the operator trace of the seminormal representation: lane2-next 963eed5939, HeckeFrobeniusFormula.lean (frobenius_formula_blocks). Compiles; standard axioms only. Waits for the owner card.


## 2026-12-22, backlog lane 2 (evening)

PR 17536 merged into main 2026-12-22T22:18Z (b2f27ad6ce). Ram 1991 Thm 4.14 is stated and proved: `frobenius_formula_blocks` (BraidKnotOctonion/HeckeFrobeniusFormula.lean:549), every n, over a commutative ring with q and the 1 - q^m units. Closed.
