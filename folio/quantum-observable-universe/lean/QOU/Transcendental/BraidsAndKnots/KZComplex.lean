import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The three-point KZ equation in the complex domain

First brick of the hexagon for `Φ_KZ` (Step 1 of
`docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`). The hexagon compares solutions of

  `G'(z) = Ω(z) G(z)`,   `Ω(z) = A/z + B/(z − 1)`,

continued into the upper half-plane, so the real-variable theory of `QOU.KZ.FuchsianAnalytic` and
`QOU.KZ.AssociatorKZ` is redone here with a **complex** variable, in a complete normed
`ℂ`-algebra `R`.

* `cseries H z = ∑ z^k H_k` is complex-differentiable inside its radius (`hasDerivAt_cseries`);
  the convergence estimates of `QOU.KZ.FuchsianConvergence` are reused unchanged.
* `cpowA A z = exp(log z · A)` with the principal logarithm, `d/dz z^A = z⁻¹ A z^A` on the slit
  plane (`hasDerivAt_cpowA`).
* `G₀(z) = H₀(z) z^A` solves KZ on the slit unit disc `D₀`, and `G₁(z) = H₁(1 − z)(1 − z)^B` on
  the slit disc `D₁` about `1` (`isKZSolOn_G₀`, `isKZSolOn_G₁`).
* **Uniqueness on convex sets** (`eqOn_of_convex`): for any `Ω` continuous on a convex `U`, two
  solutions agreeing at a point agree on `U`. Restrict to the real segment from that point and
  apply Mathlib's Gronwall uniqueness `ODE_solution_unique_of_mem_Icc_right`. With one invertible
  value this gives the connection constant (`eqOn_mul_of_isUnit`).

Base: complete normed `ℂ`-algebra (archimedean by necessity). Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1, §5

Archimedean step: T3 `summable_norm_cseries`. The remaining 10 statement(s) of this file are one per module in the `KZComplex/` chain; import `QOU.Transcendental.BraidsAndKnots.KZComplex.EqOnMulOfIsUnit` for all of them.

-/

namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- Mathlib's `NormedSpace.exp` API now takes a `ℚ`-normed-algebra structure; it is the
restriction of scalars from `ℂ`. -/
noncomputable local instance (priority := 10) normedAlgebraRatOfC1 : NormedAlgebra ℚ R :=
  NormedAlgebra.restrictScalars ℚ ℂ R

/-- The sum `H(z) = ∑ z^k H_k` for complex `z`. -/
noncomputable def cseries (H : ℕ → R) (z : ℂ) : R := ∑' k, z ^ k • H k

section Bounds

variable {H : ℕ → R} {r : ℝ}

omit [CompleteSpace R] in
theorem summable_norm_cseries (hb : BoundedOn H r) {z : ℂ} (hz : ‖z‖ < r) :
    Summable fun k => ‖z ^ k • H k‖ := by
  set s := (‖z‖ + r) / 2
  have hs0 : 0 < s := by have := norm_nonneg z; simp only [s]; linarith
  obtain ⟨D, hD⟩ := hb s hs0 (by simp only [s]; linarith)
  have hq0 : 0 ≤ ‖z‖ / s := div_nonneg (norm_nonneg z) hs0.le
  have hq1 : ‖z‖ / s < 1 := (div_lt_one hs0).2 (by simp only [s]; linarith)
  clear_value s
  refine Summable.of_nonneg_of_le (fun k => norm_nonneg _) (fun k => ?_)
    ((summable_geometric_of_lt_one hq0 hq1).mul_left D)
  have hsk : 0 < s ^ k := pow_pos hs0 k
  calc ‖z ^ k • H k‖ = (‖H k‖ * s ^ k) * (‖z‖ / s) ^ k := by
        rw [norm_smul, norm_pow, div_pow]; field_simp
    _ ≤ D * (‖z‖ / s) ^ k := by gcongr; exact hD k

omit [CompleteSpace R] in
theorem summable_norm_n_cseries (hb : BoundedOn H r) {z : ℂ}
    (hz : ‖z‖ < r) : Summable fun n : ℕ => ‖((n : ℂ) * z ^ n) • H n‖ := by
  set s := (‖z‖ + r) / 2
  have hs0 : 0 < s := by have := norm_nonneg z; simp only [s]; linarith
  have hsr : s < r := by simp only [s]; linarith
  have hzs : ‖z‖ ≤ s := by simp only [s]; linarith
  refine Summable.of_nonneg_of_le (fun n => norm_nonneg _) (fun n => ?_)
    ((summable_deriv_bound hb hs0 hsr).mul_left ‖z‖)
  rw [norm_smul, norm_mul, Complex.norm_natCast, norm_pow]
  rcases n with _ | n
  · simp
  · have : ‖z‖ ^ (n + 1) ≤ ‖z‖ * s ^ n := by
      rw [pow_succ']; gcongr
    simp only [Nat.add_sub_cancel]
    calc ((n + 1 : ℕ) : ℝ) * ‖z‖ ^ (n + 1) * ‖H (n + 1)‖
        ≤ ((n + 1 : ℕ) : ℝ) * (‖z‖ * s ^ n) * ‖H (n + 1)‖ := by gcongr
      _ = ‖z‖ * (((n + 1 : ℕ) : ℝ) * s ^ n * ‖H (n + 1)‖) := by ring

end Bounds

/-- **Termwise complex differentiation** of `H(z) = ∑ z^k H_k` inside the radius. -/
theorem hasDerivAt_cseries {H : ℕ → R} {r : ℝ} (hb : BoundedOn H r) {z : ℂ} (hz : ‖z‖ < r) :
    HasDerivAt (cseries H) (∑' n : ℕ, ((n : ℂ) * z ^ (n - 1)) • H n) z := by
  set s := (‖z‖ + r) / 2
  have hs0 : 0 < s := by have := norm_nonneg z; simp only [s]; linarith
  have hsr : s < r := by simp only [s]; linarith
  have hzs : z ∈ Metric.ball (0 : ℂ) s := by
    rw [Metric.mem_ball, dist_zero_right]; simp only [s]; linarith
  unfold cseries
  refine hasDerivAt_tsum_of_isPreconnected (g := fun n y => y ^ n • H n)
    (g' := fun n y => ((n : ℂ) * y ^ (n - 1)) • H n) (summable_deriv_bound hb hs0 hsr)
    Metric.isOpen_ball (convex_ball _ _).isPreconnected
    (fun n y _ => (hasDerivAt_pow n y).smul_const (H n)) (fun n y hy => ?_)
    (Metric.mem_ball_self hs0) ?_ hzs
  · rw [Metric.mem_ball, dist_zero_right] at hy
    rw [norm_smul, norm_mul, Complex.norm_natCast, norm_pow]
    gcongr
  · simpa using (summable_norm_cseries hb (z := 0) (by rw [norm_zero]; linarith)).of_norm

omit [CompleteSpace R] in
theorem smul_deriv_cseries (H : ℕ → R) (z : ℂ) :
    z • ∑' n : ℕ, ((n : ℂ) * z ^ (n - 1)) • H n = ∑' n : ℕ, ((n : ℂ) * z ^ n) • H n := by
  rw [← tsum_const_smul'']
  refine tsum_congr fun n => ?_
  rw [smul_smul]
  rcases n with _ | n
  · simp
  · congr 1; simp only [Nat.add_sub_cancel]; push_cast; ring

omit [CompleteSpace R] in
theorem natCast_mul_eq_csmul (k : ℕ) (X : R) : (k : R) * X = (k : ℂ) • X := by
  rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul]


end QOU.KZ.KZComplex
