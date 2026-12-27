import QOU.Transcendental.MathlibExt.QAlien.Twist.JointPow

/-!
# The operators `t^μ` and conjugation by them

`σ.w t` is the operator `t^μ` on the part of slope `μ`. For a block triangular `X` the conjugate
`(t^μ)⁻¹ X t^μ` is a polynomial in `t`. It is written `low t X`.

Archimedean step: T1 Joint.low
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E']

/-- The conjugate `low t X` is holomorphic where `t` and `X` are, also at the zeros of `t`. -/
theorem Joint.low (σ : Slopes ℂ E) (τ : Slopes ℂ E') {D : Set ℂ} {t : ℂ → ℂ → ℂ} (ht : Joint D t)
    {X : ℂ → ℂ → E →L[ℂ] E'} (hX : Joint D X) : Joint D fun c z => σ.low τ (t c z) (X c z) :=
  Joint.sum fun μ _ => Joint.sum fun ν _ => (ht.pow _).smul
    (Joint.comp (Joint.ofLeft (differentiableOn_const (τ.P μ)))
      (hX.comp (Joint.ofLeft (differentiableOn_const (σ.P ν)))))

end MathlibExt.QAlien
