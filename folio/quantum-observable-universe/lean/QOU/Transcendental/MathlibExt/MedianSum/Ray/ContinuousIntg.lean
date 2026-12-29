import QOU.Transcendental.MathlibExt.MedianSum.Ray.FactorLower

/-!
# The ray integrals `∫ G(t) (t - w)^p dt`: `continuous_intg`

A step of `Ray`.

Archimedean step: T2 continuous_intg
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem continuous_intg {G : ℂ → ℂ} (hG : RayDecay G) (a p : ℝ) {β : ℝ} (hβ : 0 < Real.sin β)
    {w : ℂ} (hw : -(w * exp (-(β * I))) ∈ slitPlane) :
    Continuous fun x : ℝ => intg G a p w (x + β * I) := by
  rw [continuous_iff_continuousAt]
  intro x
  have h1 : ContinuousAt G (exp (x + β * I)) := (hG.holo _ (by
    rw [exp_im]; simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
      sub_self, add_zero, add_im, mul_im, zero_add]; positivity)).continuousAt
  have h2 : ContinuousAt (fun x : ℝ => exp ((x : ℂ) + β * I)) x := by fun_prop
  have h3 : ContinuousAt (fun x : ℝ => 1 - w * exp (-((x : ℂ) + β * I))) x := by fun_prop
  exact ((ContinuousAt.comp (f := fun x : ℝ => exp ((x : ℂ) + β * I)) h1 h2).mul
    (by fun_prop)).mul (h3.cpow continuousAt_const (factor_mem_slitPlane hw x))

end MathlibExt.MedianSum
