import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeWpAdd

/-!
# The expansion of the Weierstrass function at `0`: `IsLattice.summable_eis`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.summable_eis`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The Eisenstein sum `∑ (ω g) ^ (-k)` of the lattice, without the term of `0`. -/
def eis (ω : G →+ ℂ) (k : ℕ) : ℂ := ∑' g, ((ω g) ^ k)⁻¹

theorem IsLattice.summable_eis (h : IsLattice ω) {k : ℕ} (hk : 3 ≤ k) :
    Summable fun g => ((ω g) ^ k)⁻¹ := by
  obtain ⟨-, -, s, -, hs, -, -⟩ := h.tail 0 (R := 1) one_pos
  refine s.summable_compl_iff.1 ?_
  refine .of_norm_bounded (h.summable.subtype _) fun g => ?_
  have h1 : 1 ≤ ‖ω g‖ := by linarith [hs g g.2]
  rw [norm_inv, norm_pow]
  exact inv_anti₀ (by positivity) (pow_le_pow_right₀ h1 hk)

end

end MathlibExt.ModularInvariantOrbits
