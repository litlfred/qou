import QOU.Transcendental.MathlibExt.QAlien.MeroTools.MeromorphicAtMul

/-!
# Meromorphic functions with values in an algebra: `meromorphicAt_pow`

A step of `MeroTools`.

Archimedean step: T1 meromorphicAt_pow
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- A power of a meromorphic function is meromorphic. -/
theorem meromorphicAt_pow {f : ℂ → B} {x : ℂ} (hf : MeromorphicAt f x) (n : ℕ) :
    MeromorphicAt (fun z => f z ^ n) x := by
  induction n with
  | zero => simpa using MeromorphicAt.const (1 : B) x
  | succ n ih => simp only [pow_succ]; exact meromorphicAt_mul ih hf

end MathlibExt.QAlien
