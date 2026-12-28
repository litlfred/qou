import QOU.Transcendental.MathlibExt.QAlien.MeroTools.MeromorphicAtLogU

/-!
# Meromorphic functions with values in an algebra

Archimedean step: T1 analyticAt_logU
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- The logarithm series, cut at a fixed degree, of an analytic function is analytic. -/
theorem analyticAt_logU [Algebra ℚ B] {f : ℂ → B} {x : ℂ} (hf : AnalyticAt ℂ f x) (n : ℕ) :
    AnalyticAt ℂ (fun z => logU n (f z)) x := by
  refine Finset.analyticAt_fun_sum _ fun j _ => ?_
  have h1 : ∀ (a : ℚ) (b : B), a • b = (a : ℂ) • b := fun a b => (Rat.cast_smul_eq_qsmul ℂ a b).symm
  simp only [h1]
  exact (analyticAt_const (v := (((-1 : ℚ) ^ j / (j + 1) : ℚ) : ℂ))).smul
    ((hf.sub analyticAt_const).pow _)

end MathlibExt.QAlien
