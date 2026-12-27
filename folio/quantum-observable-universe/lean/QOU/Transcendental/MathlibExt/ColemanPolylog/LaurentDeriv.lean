/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import MathlibExt.ColemanPolylog.Algebra
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvDeriv
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvOfPoints
import QOU.Transcendental.MathlibExt.ColemanPolylog.ConvSummable
import QOU.Transcendental.MathlibExt.ColemanPolylog.HasDerivAtSeries

/-!
# The derivative of a Laurent series

Archimedean step: T3 `laurent_deriv`

Split the series into a power series in `x` and one in `1/x`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

/-- A function given on the punctured open unit disc by a Laurent series is differentiable there,
and `x` times its derivative is given by the series with coefficients `m c m`. -/
theorem laurent_deriv (hden : ∀ a b : ℝ, 0 < a → a < b → ∃ x : K, a < ‖x‖ ∧ ‖x‖ < b)
    {c : ℤ → K} {f : K → K}
    (h : ∀ x, x ≠ 0 → ‖x‖ < 1 → HasSum (fun m : ℤ => c m * x ^ m) (f x)) {x : K} (h0 : x ≠ 0)
    (hx : ‖x‖ < 1) :
    ∃ D, HasDerivAt f D x ∧ HasSum (fun m : ℤ => ((m : K) * c m) * x ^ m) (x * D) := by
  set a : ℕ → K := fun k => c k with ha
  set b : ℕ → K := fun k => if k = 0 then 0 else c (-(k : ℤ)) with hb
  have hSa (y : K) (hy0 : y ≠ 0) (hy : ‖y‖ < 1) : Summable fun k => a k * y ^ k := by
    have := (h y hy0 hy).summable.comp_injective (Nat.cast_injective (R := ℤ))
    simpa [Function.comp_def] using this
  have hSb (y : K) (hy0 : y ≠ 0) (hy : ‖y‖ < 1) : Summable fun k => b k * y⁻¹ ^ k := by
    rw [← summable_nat_add_iff 1]
    have hinj : Function.Injective fun k : ℕ => -((k : ℤ) + 1) := fun a b h => by
      simp only at h; omega
    have := (h y hy0 hy).summable.comp_injective hinj
    convert this using 1
    funext k
    simp only [hb, Nat.add_eq_zero, one_ne_zero, and_false, if_false, Function.comp]
    push_cast
    rw [zpow_neg_natCast_succ]
  have hca : Conv 1 a := conv_of_points fun s h0 hs => by
    obtain ⟨y, h1, h2⟩ := hden s 1 h0 hs
    exact ⟨y, h1.le, hSa y (norm_pos_iff.1 (h0.trans h1)) h2⟩
  have hcb (R : ℝ) : Conv R b := conv_of_points fun s h0 _ => by
    obtain ⟨y, h1, h2⟩ := hden (max s 1) (max s 1 + 1) (by positivity) (by linarith)
    have h3 : 1 < ‖y‖ := (le_max_right _ _).trans_lt h1
    have hy0 : y ≠ 0 := norm_pos_iff.1 (by linarith)
    refine ⟨y, (le_max_left _ _).trans h1.le, ?_⟩
    simpa using hSb y⁻¹ (inv_ne_zero hy0) (by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ h3)
  set R : ℝ := ‖x⁻¹‖ + 1 with hR
  have hxR : ‖x⁻¹‖ < R := by rw [hR]; linarith
  have e (y : K) (hy0 : y ≠ 0) (hy : ‖y‖ < 1) :
      f y = (∑' k, a k * y ^ k) + ∑' k, b k * y⁻¹ ^ k := by
    refine (h y hy0 hy).unique (HasSum.of_nat_of_neg_add_one ?_ ?_)
    · simpa using (hSa y hy0 hy).hasSum
    · have h1 := (hasSum_nat_add_iff' 1).2 (hSb y hy0 hy).hasSum
      simp only [hb, range_one, sum_singleton, if_pos, zero_mul, sub_zero, Nat.add_eq_zero,
        one_ne_zero, and_false, if_false] at h1
      convert h1 using 1
      funext k
      push_cast
      rw [zpow_neg_natCast_succ]
  have h1 := hasDerivAt_series hca (f := fun y => ∑' k, a k * y ^ k)
    (fun y hy => (hca.summable hy).hasSum) hx (hca.deriv.summable hx).hasSum
  have h2 := hasDerivAt_series (hcb R) (f := fun y => ∑' k, b k * y ^ k)
    (fun y hy => ((hcb R).summable hy).hasSum) hxR ((hcb R).deriv.summable hxR).hasSum
  have h3 := h1.add (HasDerivAt.comp (h₂ := fun y => ∑' k, b k * y ^ k) (h := fun y : K => y⁻¹) x h2
    (hasDerivAt_inv h0))
  refine ⟨_, h3.congr_of_eventuallyEq ?_, ?_⟩
  · filter_upwards [isOpen_ne.mem_nhds h0, Metric.isOpen_ball.mem_nhds
      (show x ∈ Metric.ball (0 : K) 1 by simpa using hx)] with y hy0 hy
    exact e y hy0 (by simpa using hy)
  · rw [mul_add]
    refine HasSum.of_nat_of_neg_add_one ?_ ?_
    · rw [← hasSum_nat_add_iff' 1]
      have h4 := (hca.deriv.summable hx).hasSum.mul_left x
      convert h4 using 1
      · funext k; simp only [ha]; push_cast;
            rw [show ((k : ℤ) + 1) = ((k + 1 : ℕ) : ℤ) by push_cast; rfl, zpow_natCast]; ring
      · simp
    · have h4 := ((hcb R).deriv.summable hxR).hasSum.mul_left (x * -(x ^ 2)⁻¹)
      convert h4 using 1
      · funext k
        simp only [hb, Nat.add_eq_zero, one_ne_zero, and_false, if_false]
        push_cast
        rw [zpow_neg_natCast_succ, pow_succ]; field_simp
      · ring

end MathlibExt.ColemanPolylog
