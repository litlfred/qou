import MathlibExt.BringSchottkyCoefficients.Identities
import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.ExistsPoly

/-!
# Convergence of the theta constants: `Ev.mul`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `Ev.mul`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology PowerSeries BringSiegelFixedLine BringSchottkyRelation
  MathlibExt.BringSchottkyCoefficients
open MathlibExt.SingularModuli
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The integral power series `f` converges on the unit disc to the function `F`. -/
def Ev (f : PowerSeries ℤ) (F : ℂ → ℂ) : Prop :=
  ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => ((coeff n f : ℤ) : ℂ) * z ^ n) (F z)

variable {f g : PowerSeries ℤ} {F G : ℂ → ℂ}

theorem Ev.mul (hf : Ev f F) (hg : Ev g G) : Ev (f * g) fun z => F z * G z := fun z hz => by
  refine (hasSum_mul (hf z hz) (hg z hz)).congr_fun fun n => ?_
  rw [coeff_mul, Int.cast_sum]
  simp only [Int.cast_mul]

end

end MathlibExt.BringSchottkyZeros
