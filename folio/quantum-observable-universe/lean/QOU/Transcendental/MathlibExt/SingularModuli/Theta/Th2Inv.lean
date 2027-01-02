import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th4Inv

/-!
# Theta nullvalues: `th2_inv`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th2_inv`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

theorem th2_inv {τ : ℂ} (h : τ ≠ 0) : th2 τ = 1 / (-I * τ) ^ (1 / 2 : ℂ) * th4 (-1 / τ) := by
  rw [th4, th2, jacobiTheta₂_functional_equation (τ / 2) τ,
    show τ / 2 / τ = 1 / 2 by field_simp, ← mul_assoc, mul_left_comm, ← Complex.exp_add,
    show π * I * τ / 4 + -π * I * (τ / 2) ^ 2 / τ = 0 by field_simp; ring,
    Complex.exp_zero, mul_one]

end

end MathlibExt.SingularModuli
