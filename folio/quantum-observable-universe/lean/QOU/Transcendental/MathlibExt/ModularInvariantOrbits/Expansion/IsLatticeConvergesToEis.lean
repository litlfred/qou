import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.IsLatticeSummableEis

/-!
# The expansion of the Weierstrass function at `0`: `IsLattice.convergesTo_eis`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.convergesTo_eis`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The Eisenstein sums are pairs of located cuts. -/
theorem IsLattice.convergesTo_eis (h : IsLattice ω) {k : ℕ} (hk : 3 ≤ k) :
    QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, ((ω g) ^ k)⁻¹).re)
        (eis ω k).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, ((ω g) ^ k)⁻¹).im)
        (eis ω k).im := h.convergesTo_tsum (h.summable_eis hk)

end

end MathlibExt.ModularInvariantOrbits
