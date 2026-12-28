import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.IsFamF

/-!
# Families of forms: `thT_inv`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_inv`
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

/-- The square of the product of the three nullvalues. -/
def thT (τ : ℂ) : ℂ := (th3 τ * th4 τ * th2 τ) ^ 2

theorem thT_inv {τ : ℂ} (h : τ ≠ 0) : thT (-1 / τ) = I * τ ^ 3 * thT τ := by
  obtain ⟨w, hw, a1, a2, a3⟩ := th_inv h
  rw [thT, thT, a1, a2, a3, show (w * th3 τ * (w * th2 τ) * (w * th4 τ)) ^ 2 =
    (w ^ 2) ^ 3 * (th3 τ * th4 τ * th2 τ) ^ 2 by ring, hw]
  linear_combination -I * τ ^ 3 * (th3 τ * th4 τ * th2 τ) ^ 2 * I_sq

end

end MathlibExt.BringSchottkyZeros
