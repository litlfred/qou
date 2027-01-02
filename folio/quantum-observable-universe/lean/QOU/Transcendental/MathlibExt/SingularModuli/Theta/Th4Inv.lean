import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th3Inv

/-!
# Theta nullvalues: `th4_inv`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th4_inv`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

theorem th4_inv (τ : ℂ) : th4 τ = 1 / (-I * τ) ^ (1 / 2 : ℂ) * th2 (-1 / τ) := by
  rw [th4, jacobiTheta₂_functional_equation, th2, ← jacobiTheta₂_neg_left (-1 / τ / 2), mul_assoc,
    show -(-1 / τ / 2) = 1 / 2 / τ by ring,
    show -π * I * (1 / 2) ^ 2 / τ = π * I * (-1 / τ) / 4 by ring]

end

end MathlibExt.SingularModuli
