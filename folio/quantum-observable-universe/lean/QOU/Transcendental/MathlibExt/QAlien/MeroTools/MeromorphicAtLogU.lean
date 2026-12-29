import QOU.Transcendental.MathlibExt.QAlien.MeroTools.MeromorphicAtPow

/-!
# Meromorphic functions with values in an algebra: `meromorphicAt_logU`

A step of `MeroTools`.

Archimedean step: T1 meromorphicAt_logU
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- The logarithm series, cut at a fixed degree, of a meromorphic function is meromorphic. -/
theorem meromorphicAt_logU [Algebra ℚ B] {f : ℂ → B} {x : ℂ} (hf : MeromorphicAt f x) (n : ℕ) :
    MeromorphicAt (fun z => logU n (f z)) x := by
  refine meromorphicAt_sum fun j _ => ?_
  have h1 : ∀ (a : ℚ) (b : B), a • b = (a : ℂ) • b := fun a b => (Rat.cast_smul_eq_qsmul ℂ a b).symm
  simp only [h1]
  exact (MeromorphicAt.const (𝕜 := ℂ) (_ : ℂ) x).smul
    (meromorphicAt_pow (hf.sub (MeromorphicAt.const (1 : B) x)) _)

end MathlibExt.QAlien
