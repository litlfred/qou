import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.ThTAddFive

/-!
# Families of forms: `thT_sub_one`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_sub_one`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem thT_sub_one (τ : ℂ) : thT (τ - 1) = -I * thT τ := by
  have := thT_add_one (τ - 1)
  rw [sub_add_cancel] at this
  rw [this]; linear_combination thT (τ - 1) * I_sq

end

end MathlibExt.BringSchottkyZeros
