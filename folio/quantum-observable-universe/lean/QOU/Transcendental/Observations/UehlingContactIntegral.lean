import QOU.Observations.UehlingContactTerm
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The Uehling integral

The integral whose algebra is `QOU.Observations.UehlingContactTerm`.

Archimedean step: T2 uehling_integral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.UehlingContactTerm

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `∫₄^∞ (1 + 2/t) √(1 − 4/t) dt/t² = 1/5`, so the slope of the vacuum polarisation is `1/15` in units `α/(π m²)` and its part of the Lamb bracket is `−1/5`. -/
theorem uehling_integral :
    ∫ t in Ioi (4:ℝ), (1 + 2 / t) * √(1 - 4 / t) / t ^ 2 = 1 / 5 := by
  set P : ℝ → ℝ := fun t => (5 * √(1 - 4 / t) ^ 3 - √(1 - 4 / t) ^ 5) / 20 with hP
  have hcont : ContinuousWithinAt P (Ici 4) 4 := by
    apply ContinuousAt.continuousWithinAt
    have : (4:ℝ) ≠ 0 := by norm_num
    simp only [hP]
    fun_prop (disch := assumption)
  have hder : ∀ t ∈ Ioi (4:ℝ), HasDerivAt P ((1 + 2 / t) * √(1 - 4 / t) / t ^ 2) t := by
    intro t ht
    have ht4 : (4:ℝ) < t := ht
    have ht0 : t ≠ 0 := by linarith
    have hpos : 0 < 1 - 4 / t := by
      rw [sub_pos, div_lt_one (by linarith)]; exact ht4
    have h1 : HasDerivAt (fun t : ℝ => 1 - 4 / t) (4 / t ^ 2) t := by
      have := ((hasDerivAt_inv ht0).const_mul 4).const_sub 1
      refine (this.congr_deriv (by field_simp)).congr_of_eventuallyEq
        (Eventually.of_forall fun x => by simp [div_eq_mul_inv])
    have hs := h1.sqrt hpos.ne'
    have h := (((hs.pow 3).const_mul 5).sub (hs.pow 5)).div_const 20
    refine h.congr_deriv ?_
    have h2 : √(1 - 4 / t) ^ 2 = 1 - 4 / t := Real.sq_sqrt hpos.le
    have h0 : √(1 - 4 / t) ≠ 0 := (Real.sqrt_pos.2 hpos).ne'
    generalize √(1 - 4 / t) = u at *
    have e : 2 / t = (1 - u ^ 2) / 2 := by rw [h2]; ring
    rw [e]
    field_simp
    push_cast
    ring
  have hnn : ∀ t ∈ Ioi (4:ℝ), 0 ≤ (1 + 2 / t) * √(1 - 4 / t) / t ^ 2 := by
    intro t ht
    have : (0:ℝ) < t := by have : (4:ℝ) < t := ht; linarith
    positivity
  have hlim : Tendsto P atTop (𝓝 (1 / 5)) := by
    have h1 : Tendsto (fun t : ℝ => √(1 - 4 / t)) atTop (𝓝 (√(1 - 0))) :=
      ((tendsto_const_nhds.div_atTop tendsto_id).const_sub 1).sqrt
    rw [sub_zero, Real.sqrt_one] at h1
    have h := (((h1.pow 3).const_mul 5).sub (h1.pow 5)).div_const 20
    convert h using 2; norm_num
  rw [integral_Ioi_of_hasDerivAt_of_nonneg hcont hder hnn hlim]
  simp [hP]

end QOU.Observations.UehlingContactTerm
