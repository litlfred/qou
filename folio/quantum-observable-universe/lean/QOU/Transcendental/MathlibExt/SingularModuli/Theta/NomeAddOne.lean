import QOU.Transcendental.MathlibExt.SingularModuli.Theta.Th3Eq

/-!
# Theta nullvalues: `nome_add_one`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `nome_add_one`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem nome_add_one (τ : ℂ) : nome (τ + 1) = -nome τ := by
  rw [nome, nome, mul_add, Complex.exp_add, mul_one, Complex.exp_pi_mul_I]; ring

end

end MathlibExt.SingularModuli
