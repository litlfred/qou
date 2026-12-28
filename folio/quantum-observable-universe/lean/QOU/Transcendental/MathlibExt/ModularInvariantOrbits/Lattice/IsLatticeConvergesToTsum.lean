import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeSummableTerm

/-!
# The Weierstrass function of a lattice: `IsLattice.convergesTo_tsum`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.convergesTo_tsum`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **A sum over the lattice is a pair of located cuts**: the partial sums over the points of
absolute value at most `n` converge to it. -/
theorem IsLattice.convergesTo_tsum (h : IsLattice ω) {F : G → ℂ} (hF : Summable F) :
    QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, F g).re)
        (∑' g, F g).re ∧
      QOU.Core.CutLimit.ConvergesTo (fun n : ℕ => (∑ g ∈ (h.finite n).toFinset, F g).im)
        (∑' g, F g).im := by
  have h1 : Tendsto (fun n : ℕ => ∑ g ∈ (h.finite n).toFinset, F g) atTop (𝓝 (∑' g, F g)) := by
    refine hF.hasSum.comp (tendsto_atTop_finset_of_monotone (fun m n hmn g hg => ?_) fun g => ?_)
    · rw [Set.Finite.mem_toFinset, Set.mem_setOf_eq] at hg ⊢
      exact hg.trans (by exact_mod_cast hmn)
    · obtain ⟨n, hn⟩ := exists_nat_ge ‖ω g‖
      exact ⟨n, by simpa using hn⟩
  constructor <;> refine QOU.Core.CutLimit.convergesTo_of_tendstoEps fun ε hε => ?_ <;>
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 h1 ε hε <;>
    refine ⟨N, fun n hn => lt_of_le_of_lt ?_ (hN n hn)⟩ <;> rw [dist_eq_norm]
  · rw [← Complex.sub_re]; exact Complex.abs_re_le_norm _
  · rw [← Complex.sub_im]; exact Complex.abs_im_le_norm _

end

end MathlibExt.ModularInvariantOrbits
