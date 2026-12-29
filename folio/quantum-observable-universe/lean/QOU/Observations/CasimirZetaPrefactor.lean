import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.Tactic

/-!
# QOU.AppendixSurreals.CasimirZetaPrefactor — the π²/720 prefactor's arithmetic core

Stage B of the `N_⊙`-construction workplan
(`docs/workplans/2026-06-12-n-odot-construction-scoping.md`) for
[`conj:casimir-epsilon-vacuum`](../../../quantum-observable-universe/appendix-surreals/casimir-epsilon-vacuum.md).

The leading parallel-plate Casimir energy per unit area is
`−(π²ℏc/720)·d⁻³`. Under the free-field ↔ disjoint-unknot
identification (audit `2026-06-01-casimir-free-field-disjoint-grounding.md`),
the mode-count functional is the bare disjoint-unknot count (the unique
`n`-stable functional, `CasimirNStability.lean`), carrying no `y_λ`
Hecke weighting, so the prefactor is `q`-free and reduces to

  `(π²/6) · |ζ(−3)|  =  (π²/6) · (1/120)  =  π²/720`,

where `π²/6` is the transverse (`k_⊥`) geometric factor and
`ζ(−3) = 1/120` is the regularised cubic mode-sum.

This file formalises the **number-theoretic core** of that prefactor:

* `riemannZeta_neg_three : riemannZeta (−3) = 1/120`, from Mathlib's
  `riemannZeta_neg_nat_eq_bernoulli'` together with
  `bernoulli' 4 = −1/30`. Previously the value entered the witness only
  as a 40-digit numerical `mp.zeta(-3)` check; it is now a Mathlib
  theorem.
* `casimir_prefactor_factorization : (π²/6)·(1/120) = π²/720`.

**Honest scope.** What is machine-checked here is (i) the exact value
`ζ(−3) = 1/120` and (ii) its combination with the geometric factor into
`π²/720`. What is **not** formalised — and is not elementary — is the
ζ-regularisation step itself (the identification of the divergent
cubic mode-sum `Σ n³` with `ζ(−3)`); the regulator-independence of that
identification is checked numerically in
`computations/casimir_n_unknot_construction.py` (the
exponential-cutoff route gives the same `1/120` via the same
`B₄ = −1/30`). And the categorical mode-count object `N_⊙(A, d)` — the
genuine blocker of the conjecture (Stage C) — is not constructed here.
This file pins one input; it does not close the conjecture.

Ref: [casimir1948] https://dwc.knaw.nl/DL/publications/PU00018547.pdf
-/

namespace QOU.AppendixSurreals

/-- **`ζ(−3) = 1/120`.** The Riemann zeta value at `−3`, from Mathlib's
negative-integer Bernoulli formula `riemannZeta (−k) = −B'_{k+1}/(k+1)`
with `B'_4 = −1/30`. This is the regularised value of the cubic mode
tower `Σ_{n≥1} n³` that sets the Casimir prefactor. -/
theorem riemannZeta_neg_three : riemannZeta (-3 : ℂ) = 1 / 120 := by
  have h := riemannZeta_neg_nat_eq_bernoulli' 3
  have h3 : ((3 : ℕ) : ℂ) = 3 := by norm_num
  rw [h3] at h
  rw [h]
  norm_num [bernoulli'_four]

/-- The real part of `ζ(−3)` is the rational `1/120` used downstream in
the (real-valued) energy prefactor. -/
theorem riemannZeta_neg_three_re : (riemannZeta (-3 : ℂ)).re = 1 / 120 := by
  rw [riemannZeta_neg_three]
  norm_num

/-- **Prefactor factorisation.** `(π²/6) · |ζ(−3)| = π²/720`: the
transverse geometric factor `π²/6` times the regularised cubic
mode-sum `|ζ(−3)| = 1/120` is the textbook Casimir energy prefactor.
The right-hand side is `q`-free — no Hecke `y_λ` enters, because the
leading-order modes are disjoint unknots.

`π` enters only as a magnitude, so it is a symbol `p` here. Over a commutative ring the
three denominators are carried as inverse atoms `i₆`, `i₁₂₀`, `i₇₂₀` (`6 i₆ = 1`, …); the
identity is then `720 = 6 · 120` (bean `qou-dk7p`). The field form is
`casimir_prefactor_factorization` below. -/
theorem casimir_prefactor_factorization_ring {K : Type*} [CommRing K] (p i6 i120 i720 : K)
    (h6 : 6 * i6 = 1) (h120 : 120 * i120 = 1) (h720 : 720 * i720 = 1) :
    p ^ 2 * i6 * i120 = p ^ 2 * i720 := by
  linear_combination p ^ 2 * (i720 * (120 * i120 * h6 + h120) - i6 * i120 * h720)

/-- The prefactor is strictly positive over any ordered commutative ring in which `720` has an
inverse `i₇₂₀`, for any nonzero symbol `p` standing for `π` (its sign as a *force* is fixed
separately by the `∂_d` of the energy; here we record the magnitude is nonzero, so the
leading Casimir term does not vanish). The field form is `casimir_prefactor_pos` below. -/
theorem casimir_prefactor_pos_ring {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (p i720 : K) (h720 : 720 * i720 = 1) (hp : p ≠ 0) :
    0 < p ^ 2 * i720 := by
  have hi : 0 < i720 :=
    (pos_iff_pos_of_mul_pos (by rw [h720]; exact one_pos)).mp (by norm_num)
  exact mul_pos (by positivity) hi

section FieldCorollaries

variable {K : Type*} [Field K]

/-- **Prefactor factorisation**, field form: `(p²/6) · (1/120) = p²/720` over any field of
characteristic zero. The ring identity `casimir_prefactor_factorization_ring` at
`i₆ = 6⁻¹`, `i₁₂₀ = 120⁻¹`, `i₇₂₀ = 720⁻¹`. -/
theorem casimir_prefactor_factorization [CharZero K] (p : K) :
    (p ^ 2 / 6) * (1 / 120) = p ^ 2 / 720 := by
  simp only [div_eq_mul_inv, one_mul]
  exact casimir_prefactor_factorization_ring p _ _ _ (mul_inv_cancel₀ (by norm_num))
    (mul_inv_cancel₀ (by norm_num)) (mul_inv_cancel₀ (by norm_num))

/-- The prefactor is strictly positive, field form: `0 < p²/720` for any nonzero symbol `p`
standing for `π` in an ordered field. The ring statement `casimir_prefactor_pos_ring` at
`i₇₂₀ = 720⁻¹`. -/
theorem casimir_prefactor_pos [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (hp : p ≠ 0) : 0 < p ^ 2 / 720 := by
  rw [div_eq_mul_inv]
  exact casimir_prefactor_pos_ring p _ (mul_inv_cancel₀ (by norm_num)) hp

end FieldCorollaries

end QOU.AppendixSurreals
