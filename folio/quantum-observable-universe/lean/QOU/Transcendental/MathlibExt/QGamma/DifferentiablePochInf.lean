import QOU.Transcendental.MathlibExt.QGamma.EqConstOfPeriodic

/-!
# `QGamma`, step 2 of 16: `differentiable_pochInf`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 differentiable_pochInf
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

/-- `z ↦ (z;q)_∞` is entire for `‖q‖ < 1`. -/
theorem differentiable_pochInf {q : ℂ} (hq : ‖q‖ < 1) : Differentiable ℂ (pochInf q) := by
  intro z
  have e : pochInf q = fun z => ∑' n, eulerTerm q z n :=
    funext fun z => pochInf_eq_tsum_eulerTerm hq z
  rw [e]
  have hopen := Metric.isOpen_ball (x := (0 : ℂ)) (ε := ‖z‖ + 1)
  have hsum := summable_eulerTerm hq ((‖z‖ + 1 : ℝ) : ℂ)
  refine (differentiableOn_tsum_of_summable_norm hsum (fun n => ?_) hopen ?_).differentiableAt
    (hopen.mem_nhds (by simp))
  · unfold eulerTerm; fun_prop
  · intro n w hw
    have hw' : ‖w‖ ≤ ‖z‖ + 1 := by simpa using (mem_ball_zero_iff.mp hw).le
    have hpos : (0 : ℝ) ≤ ‖z‖ + 1 := by positivity
    simp only [eulerTerm, norm_div, norm_mul, norm_pow, norm_real, Real.norm_of_nonneg hpos]
    gcongr

end MathlibExt.QGamma
