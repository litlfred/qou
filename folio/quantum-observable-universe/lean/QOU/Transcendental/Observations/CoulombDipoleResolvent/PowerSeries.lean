import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# The Coulomb dipole resolvent: `power_series`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 power_series
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `∫₀¹ s^{a−1} (1 − xs)^{−(k+1)} ds = Σ_n C(n+k, k) xⁿ/(n + a)`. -/
theorem power_series {a x : ℝ} (ha : 0 < a) (hx : |x| < 1) (k : ℕ) :
    HasSum (fun n : ℕ => ((n + k).choose k : ℝ) * x ^ n / (n + a))
      (∫ s in (0:ℝ)..1, s ^ (a - 1) * (1 / (1 - x * s) ^ (k + 1))) := by
  have hterm : ∀ n : ℕ, ((n + k).choose k : ℝ) * x ^ n / (n + a)
      = ∫ s in (0:ℝ)..1, s ^ (a - 1) * (((n + k).choose k : ℝ) * (x * s) ^ n) := by
    intro n
    have hn : (0:ℝ) < n + a := by positivity
    have : ∫ s in (0:ℝ)..1, s ^ (a - 1) * (((n + k).choose k : ℝ) * (x * s) ^ n)
        = ∫ s in (0:ℝ)..1, ((n + k).choose k : ℝ) * x ^ n * s ^ (n + a - 1) := by
      rw [intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_of_le zero_le_one]
      refine setIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
      have e : s ^ ((n:ℝ) + a - 1) = s ^ (a - 1) * s ^ n := by
        rw [← rpow_natCast s n, ← rpow_add hs.1]; ring_nf
      simp only [e, mul_pow]; ring
    rw [this, intervalIntegral.integral_const_mul, integral_rpow (Or.inl (by linarith))]
    simp only [sub_add_cancel, one_rpow, zero_rpow hn.ne', sub_zero]
    ring
  simp only [hterm]
  have hnorm : ∀ s ∈ uIoc (0:ℝ) 1, 0 < s ∧ |x * s| ≤ |x| := by
    intro s hs
    rw [uIoc_of_le zero_le_one] at hs
    refine ⟨hs.1, ?_⟩
    rw [abs_mul, abs_of_pos hs.1]
    exact mul_le_of_le_one_right (abs_nonneg _) hs.2
  have hsum : Summable fun n : ℕ => ((n + k).choose k : ℝ) * |x| ^ n :=
    summable_choose_mul_geometric_of_norm_lt_one k (by rwa [Real.norm_eq_abs, abs_abs])
  refine intervalIntegral.hasSum_integral_of_dominated_convergence
    (fun n s => s ^ (a - 1) * (((n + k).choose k : ℝ) * |x| ^ n))
    (fun n => ?_) (fun n => Eventually.of_forall fun s hs => ?_)
    (Eventually.of_forall fun s _ => hsum.mul_left _) ?_
    (Eventually.of_forall fun s hs => ?_)
  · apply Measurable.aestronglyMeasurable; fun_prop
  · obtain ⟨h0, h1⟩ := hnorm s hs
    rw [norm_mul, norm_mul, Real.norm_of_nonneg (rpow_nonneg h0.le _),
      Real.norm_of_nonneg (Nat.cast_nonneg _), norm_pow, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (abs_nonneg _) h1 n) (Nat.cast_nonneg _)) (rpow_nonneg h0.le _)
  · simp only [tsum_mul_left]
    exact (intervalIntegrable_rpow' (by linarith)).mul_const _
  · obtain ⟨_, h1⟩ := hnorm s hs
    have hg := hasSum_choose_mul_geometric_of_norm_lt_one (𝕜 := ℝ) (r := x * s) k
      (by rw [Real.norm_eq_abs]; linarith)
    exact hg.mul_left _

end QOU.Observations.CoulombDipoleResolvent
