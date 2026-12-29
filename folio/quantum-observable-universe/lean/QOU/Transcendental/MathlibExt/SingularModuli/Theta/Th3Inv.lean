import QOU.Transcendental.MathlibExt.SingularModuli.Theta.ThetaAddOne

/-!
# Theta nullvalues: `th3_inv`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th3_inv`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

theorem th3_inv (τ : ℂ) : th3 τ = 1 / (-I * τ) ^ (1 / 2 : ℂ) * th3 (-1 / τ) := by
  have := jacobiTheta₂_functional_equation 0 τ
  simpa [th3] using this

end

end MathlibExt.SingularModuli
