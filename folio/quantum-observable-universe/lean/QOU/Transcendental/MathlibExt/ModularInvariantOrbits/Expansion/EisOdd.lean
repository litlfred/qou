import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.IsLatticeConvergesToEis

/-!
# The expansion of the Weierstrass function at `0`: `eis_odd`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `eis_odd`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The Eisenstein sums of odd weight vanish. -/
theorem eis_odd (ω : G →+ ℂ) {k : ℕ} (hk : Odd k) : ∑' g, ((ω g) ^ k)⁻¹ = 0 := by
  have h : ∑' g, ((ω g) ^ k)⁻¹ = -∑' g, ((ω g) ^ k)⁻¹ := by
    rw [← tsum_neg, ← Equiv.tsum_eq (Equiv.neg G)]
    exact tsum_congr fun g => by rw [Equiv.neg_apply, map_neg, hk.neg_pow, inv_neg]
  linear_combination h / 2

end

end MathlibExt.ModularInvariantOrbits
