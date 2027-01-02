import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.ThTAddOne

/-!
# Families of forms: `thT_add_five`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_add_five`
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

theorem thT_add_five (τ : ℂ) : thT (τ + 5) = I * thT τ := by
  rw [show τ + 5 = τ + 1 + 1 + 1 + 1 + 1 by ring]
  simp only [thT_add_one]
  linear_combination (I ^ 3 - I) * thT τ * I_sq

end

end MathlibExt.BringSchottkyZeros
