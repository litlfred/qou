import QOU.Transcendental.MathlibExt.SingularModuli.Theta.NormNomeLt

/-!
# Theta nullvalues: `nome_ne`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `nome_ne`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology
open scoped Real MatrixGroups ModularForm

namespace MathlibExt.SingularModuli

noncomputable section

theorem nome_ne (τ : ℂ) : nome τ ≠ 0 := exp_ne_zero _

end

end MathlibExt.SingularModuli
