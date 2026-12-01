# F14j: derive the Einstein −½ (Bianchi route) — pre-registration

Committed before the Lean. Sibling F14, 2026-12-01. Owner ruling, relayed by the lead: derive the Einstein −½ (Bianchi
route); keep N26 meanwhile (owner-rulings, #10778). Formalise first; no fitting.

## (1) Generic lemma — `QOU/Gravity/EinsteinBianchiHalf.lean` (or nearest existing namespace)

Abstract setting: no manifolds.
- R is a commutative ring with ⅟2; `Fld` is an R-module.
- ∇ᵃ : Fld →ₗ[R] Fld for a ∈ ι (finite). Index raising is absorbed into ∇ᵃ.
- div_b X = Σ_a ∇ᵃ(X a b), which is linear in X.
- Hypotheses:
  - contracted Bianchi: div_b Ric = ⅟2 • ∇_b Scal;
  - metric term: div_b (g·Scal) = ∇_b Scal;
  - field equation: Ric_ab + c•(g Scal)_ab = κ•T_ab;
  - conservation: div_b T = 0.
- Conclusion: (⅟2 + c) • ∇_b Scal = 0 for every b. Over a field with `NoZeroSMulDivisors`: if some ∇_b Scal ≠ 0, then c = −⅟2.

## (2) Categorical contracted Bianchi for R_∫ — research, stated before trying

Object: R_∫ ∈ End(A), defined as (id ⊗ ∫_A) ∘ F_{∇_∫} (`categorical-action-notation.md`). The categorical Einstein equation
`R_∫ − ½ tr(R_∫) id = T_q` is postulated in `variational-equations.md`, item 1. The corpus has no divergence on End(A).

Pre-registered expectations (either outcome is reported):
- E1 (inner derivations: a negative, expected provable). For δ_X = [X, ·] on an algebra 𝔼 = End(A), δ_X kills every scalar
  multiple of id. So δ_X(R + c·tr(R)·id) = δ_X(R) for EVERY c: the Bianchi route through inner derivations places
  no constraint on c.
- E2 (conditional). For a linear δ on 𝔼 that acts on the scalar line by a map d (δ(a·id) = d(a)·id), with the categorical
  contracted Bianchi δ(R_∫) = ⅟2·d(tr R_∫)·id stated as a HYPOTHESIS and δ(T_q) = 0, the same algebra as (1) gives
  (⅟2 + c)·d(tr R_∫) = 0.
- Whether the categorical Bianchi hypothesis holds for R_∫ is reported as OPEN unless derived. Nothing in the corpus
  supplies it; a derivation would need an outer (trace-changing) δ built from ∇_∫, which the corpus does not define.

Coordination: F19 (conservation of T_q) and F12 (Palatini block) are told what (1) and (2) assume.
