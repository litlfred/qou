import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs

/-!
# `GaroufalidisWheelerStateSeries`, step 5 of 6: `tendsto_geometric_tail`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: T2 tendsto_geometric_tail
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- A function differentiable at `0`, along a geometric sequence. -/
theorem tendsto_geometric_tail {f : ℂ → ℂ} (hf : DifferentiableAt ℂ f 0) {q y : ℂ} {R : ℝ}
    (hR : 1 ≤ R) (hq : R * ‖q‖ < 1) :
    Tendsto (fun k : ℕ => ((k : ℂ) + 1) * R ^ k * (f (y * q ^ k) - f 0)) atTop (𝓝 0) := by
  have h1 : ‖(R : ℂ) * q‖ < 1 := by
    rwa [norm_mul, norm_real, Real.norm_of_nonneg (by linarith)]
  have h2 : ‖q‖ < 1 := by nlinarith [norm_nonneg q]
  have t1 : Tendsto (fun k : ℕ => y * q ^ k) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one h2).const_mul y
  have t2 := (continuousAt_dslope_same.2 hf).tendsto.comp t1
  have t3 : Tendsto (fun k : ℕ => (k : ℂ) * ((R : ℂ) * q) ^ k) atTop (𝓝 0) := by
    have := tendsto_self_mul_const_pow_of_lt_one (norm_nonneg _) h1
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa using this
  have t4 := (t3.add (tendsto_pow_atTop_nhds_zero_of_norm_lt_one h1)).mul (t2.const_mul y)
  rw [add_zero, zero_mul] at t4
  refine t4.congr fun k => ?_
  have := sub_smul_dslope f 0 (y * q ^ k)
  rw [sub_zero, smul_eq_mul] at this
  rw [← this]
  simp only [Function.comp, mul_pow]
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
