import QOU.Transcendental.Zeta.CarlsonReduction.NormZetaNegOddGe

/-!
# The Carlson reduction: `ζ` on the left half-plane from its rational values

Carlson's theorem says a function holomorphic on `Re z > 0`, continuous on `Re z ≥ 0`, of
exponential type `< π` there, and zero at every natural number, is zero (Carlson 1914; Boas,
*Entire functions*, §9.2). It is not in Mathlib; it is proved in
`QOU.Transcendental.Zeta.CarlsonTheorem` from Mathlib's Phragmén–Lindelöf principle, and
recorded here as `carlsonTheorem : CarlsonTheorem`.

* `eq_of_eq_on_nat`: two such functions with the same values at `ℕ` agree on `Re z ≥ 0`.
* `zetaCarlson s = ζ(−s)/Γ(1+s)` is holomorphic on `Re s > −1` (`differentiableAt_zetaCarlson`),
  and its values at `n ∈ ℕ` are the rational numbers `(−1)ⁿ B_{n+1}/((n+1)·n!)`
  (`zetaCarlson_nat`), with no analysis.
* `zeta_neg_eq_of_interpolation`: given the growth bound `ZetaCarlsonType`
  (`ζ(−s)/Γ(1+s)` has type `< π` on `Re s ≥ 0`; proved in `ZetaGrowth.lean`), `ζ` on
  `Re s ≤ 0` is `Γ(1+s)` times the unique type-`< π` interpolation of those rational values.
* `not_exp_type_zeta_neg`: the normalisation by `Γ(1+s)` is needed. `ζ(−n)` grows like a
  factorial, `‖ζ(−(2j+1))‖ ≥ (2j+1)!/(π (2π)^{2j+1})` (`norm_zeta_neg_odd_ge`), so no bound
  `‖ζ(−n)‖ ≤ C e^{τ n}` holds and Carlson cannot be applied to `ζ(−s)` itself.

`ZetaCarlsonType` is stated here as a named hypothesis and **proved** in
`QOU.Transcendental.Zeta.ZetaGrowth` (`zetaCarlsonType`, with type `π/2 + 1`), from the functional
equation `ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` and the Abel-summation bound
`‖ζ(w) − w/(w−1)‖ ≤ ‖w‖/Re w` on `Re w ≥ 1`, `w ≠ 1`. The unconditional form of
`zeta_neg_eq_of_interpolation` is `ZetaGrowth.zeta_neg_eq_of_interpolation'`. (The growth proof
lives in its own file because it needs Mathlib's Abel summation for `L`-series.)

The analytic inputs are therefore one theorem of complex analysis (Carlson, proved in
`CarlsonTheorem.lean` from Phragmén–Lindelöf) and one growth bound (proved in `ZetaGrowth.lean`).
The data being interpolated are rational.

(proved; `ZetaCarlsonType` is no longer an open hypothesis of the route).

Sorry-free, no axioms. In this file `ZetaCarlsonType` appears as a hypothesis of
`zeta_neg_eq_of_interpolation`; it is discharged in `ZetaGrowth.lean`.

The earlier steps of this file are a chain of modules under `CarlsonReduction/`, one
archimedean step each (issue #12834).

Archimedean step: T3 not_exp_type_zeta_neg
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- **`ζ(−s)` is not of exponential type**: no bound `‖ζ(−n)‖ ≤ C e^{τ n}` holds on the natural
numbers. So Carlson's theorem cannot be applied to `ζ(−s)` directly; it needs the
normalisation by `Γ(1+s)`. -/
theorem not_exp_type_zeta_neg :
    ¬ ∃ C τ : ℝ, ∀ n : ℕ, ‖riemannZeta (-(n : ℂ))‖ ≤ C * Real.exp (τ * n) := by
  rintro ⟨C, τ, h⟩
  set a : ℝ := 2 * Real.pi * Real.exp τ with ha
  have hpi := Real.pi_pos
  -- for every j, (2j+1)! ≤ C π a^{2j+1}
  have key : ∀ j : ℕ, ((2 * j + 1).factorial : ℝ) ≤ C * Real.pi * a ^ (2 * j + 1) := by
    intro j
    have h1 := (norm_zeta_neg_odd_ge j).trans (h (2 * j + 1))
    have hp : (0 : ℝ) < Real.pi * (2 * Real.pi) ^ (2 * j + 1) := by positivity
    rw [div_le_iff₀ hp] at h1
    have : Real.exp (τ * ((2 * j + 1 : ℕ) : ℝ)) = Real.exp τ ^ (2 * j + 1) := by
      rw [mul_comm, ← Real.exp_nat_mul]
    rw [this] at h1
    calc ((2 * j + 1).factorial : ℝ) ≤ C * Real.exp τ ^ (2 * j + 1) *
          (Real.pi * (2 * Real.pi) ^ (2 * j + 1)) := h1
      _ = C * Real.pi * a ^ (2 * j + 1) := by rw [ha, mul_pow]; ring
  have hC : 0 < C * Real.pi := by
    have := key 0
    have ha0 : 0 < a ^ (2 * 0 + 1) := by positivity
    by_contra hneg
    push_neg at hneg
    have : C * Real.pi * a ^ (2 * 0 + 1) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hneg ha0.le
    have hf : (0 : ℝ) < ((2 * 0 + 1).factorial : ℝ) := by positivity
    linarith
  have ht := FloorSemiring.tendsto_pow_div_factorial_atTop a
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.mp ht) (1 / (C * Real.pi)) (by positivity)
  have hm := hN (2 * N + 1) (by omega)
  rw [Real.dist_eq, sub_zero] at hm
  have hf : (0 : ℝ) < ((2 * N + 1).factorial : ℝ) := by positivity
  have hk := key N
  rw [abs_of_nonneg (by positivity), div_lt_div_iff₀ hf hC, one_mul] at hm
  nlinarith [hk, hm]

end QOU.Transcendental.Zeta.CarlsonReduction
