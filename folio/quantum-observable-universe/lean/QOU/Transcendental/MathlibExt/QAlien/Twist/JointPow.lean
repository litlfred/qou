import QOU.Transcendental.MathlibExt.QAlien.Twist.JointW

/-!
# The operators `t^μ` and conjugation by them: `Joint.pow`

A step of `Twist`.

Archimedean step: T1 Joint.pow
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- A power of a jointly holomorphic function is jointly holomorphic. -/
theorem Joint.pow {D : Set ℂ} {t : ℂ → ℂ → ℂ} (ht : Joint D t) (n : ℕ) :
    Joint D fun c z => t c z ^ n :=
  ⟨ht.cont.pow n, fun z hz => (ht.left z hz).pow n, fun c hc => (ht.right c hc).pow n⟩

end MathlibExt.QAlien
