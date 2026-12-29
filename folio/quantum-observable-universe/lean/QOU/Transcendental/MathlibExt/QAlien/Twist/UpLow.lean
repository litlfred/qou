import QOU.Transcendental.MathlibExt.QAlien.Twist.UpLowEq

/-!
# The operators `t^μ` and conjugation by them: `Up.low`

A step of `Twist`.

Archimedean step: T1 Up.low
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

namespace Slopes

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E''] [NormedSpace ℂ E'']

variable (σ : Slopes ℂ E) (τ : Slopes ℂ E') (ρ : Slopes ℂ E'')

variable {σ τ ρ}

/-- `low t X` lowers the slope as `X` does. -/
theorem Up.low {k : ℤ} {X : E →L[ℂ] E'} (hX : Up σ τ k X) (t : ℂ) : Up σ τ k (low σ τ t X) :=
  fun μ ν hν x => by rw [blk_low, hX μ ν hν, smul_zero]

end Slopes

end MathlibExt.QAlien
