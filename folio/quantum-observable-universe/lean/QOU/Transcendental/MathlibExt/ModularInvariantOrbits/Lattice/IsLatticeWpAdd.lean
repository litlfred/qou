import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.IsLatticeHasSumDeriv

/-!
# The Weierstrass function of a lattice: `IsLattice.wp_add`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.wp_add`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The Weierstrass function is periodic.** -/
theorem IsLattice.wp_add (h : IsLattice ω) {z : ℂ} (hz : z ∈ off ω) (a : G) :
    wp ω (z + ω a) = wp ω z := by
  have hd : ∀ w ∈ off ω, HasDerivAt (fun w => wp ω (w + ω a) - wp ω w) 0 w := fun w hw => by
    have h1 :=
      (h.differentiableAt_wp (RangeComplement.add_mem hw a)).hasDerivAt.comp_add_const w (ω a)
    have h2 := (h.differentiableAt_wp hw).hasDerivAt
    refine (h1.sub h2).congr_deriv ?_
    rw [sub_eq_zero]
    refine (h.hasSum_deriv (RangeComplement.add_mem hw a)).unique ?_
    refine ((Equiv.subRight a).hasSum_iff.2 (h.hasSum_deriv hw)).congr_fun fun g => ?_
    simp only [Function.comp_apply, Equiv.subRight_apply, map_sub]
    rw [show w - (ω g - ω a) = w + ω a - ω g by ring]
  obtain ⟨C, hC⟩ := h.isOpen_off.exists_is_const_of_deriv_eq_zero
    (show IsConnected (off ω) from by
      haveI := h.countable
      refine (Set.countable_range ω).isConnected_compl_of_one_lt_rank ?_
      rw [Complex.rank_real_complex]; norm_num).isPreconnected
    (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).deriv)
  have h1 := hC _ hz
  have h2 := hC _ (RangeComplement.neg_mem (RangeComplement.add_mem hz a))
  have wp_neg : ∀ z, wp ω (-z) = wp ω z := fun z => by
    rw [wp, ← Equiv.tsum_eq (Equiv.neg G)]
    refine tsum_congr fun g => ?_
    simp only [term, Equiv.neg_apply, map_neg, neg_sq]
    rw [show -z - -ω g = -(z - ω g) by ring, neg_sq]
  simp only at h1 h2
  rw [show -(z + ω a) + ω a = -z by ring, wp_neg, wp_neg] at h2
  have h3 : C = 0 := by linear_combination -(h1 + h2) / 2
  rw [h3] at h1
  exact sub_eq_zero.1 h1

end

end MathlibExt.ModularInvariantOrbits
