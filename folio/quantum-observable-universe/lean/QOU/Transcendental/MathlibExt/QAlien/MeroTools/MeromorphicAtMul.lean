import QOU.Transcendental.MathlibExt.QAlien.MeroTools.MeromorphicAtSum

/-!
# Meromorphic functions with values in an algebra: `meromorphicAt_mul`

A step of `MeroTools`.

Archimedean step: T1 meromorphicAt_mul
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- The product of two meromorphic functions with values in a normed algebra. -/
theorem meromorphicAt_mul {f g : ℂ → B} {x : ℂ} (hf : MeromorphicAt f x) (hg : MeromorphicAt g x) :
    MeromorphicAt (fun z => f z * g z) x := by
  obtain ⟨m, hm⟩ := hf
  obtain ⟨n, hn⟩ := hg
  refine ⟨m + n, (hm.mul hn).congr (.of_forall fun z => ?_)⟩
  change ((z - x) ^ m • f z) * ((z - x) ^ n • g z) = (z - x) ^ (m + n) • (f z * g z)
  rw [smul_mul_smul_comm, pow_add]

end MathlibExt.QAlien
