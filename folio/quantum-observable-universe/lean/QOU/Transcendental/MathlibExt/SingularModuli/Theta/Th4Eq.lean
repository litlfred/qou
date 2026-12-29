import QOU.Transcendental.MathlibExt.SingularModuli.Theta.NomeAddOne

/-!
# Theta nullvalues: `th4_eq`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `th4_eq`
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

theorem th4_eq {τ : ℂ} (h : 0 < τ.im) : th4 τ = ser3 (-nome τ) := by
  rw [← (theta_add_one τ).2.1, th3_eq (by simpa using h), nome_add_one]

end

end MathlibExt.SingularModuli
