import QOU.Transcendental.MathlibExt.EllipticUniformization.DerivSq
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsWpEq

/-!
# Every point of the curve `y² = 4 x³ - 60 G₄ x - 140 G₆` is `(℘(z), ℘'(z))`

Take `z` with `℘(z) = x`. Then `℘'(z) = ± y`, and `℘` is even.

Archimedean step: T2 `IsLattice.exists_point`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

theorem IsLattice.exists_point (h : IsLattice ω) {a b : ℂ}
    (hab : b ^ 2 = 4 * a ^ 3 - 60 * eis ω 4 * a - 140 * eis ω 6) :
    ∃ z ∈ off ω, wp ω z = a ∧ deriv (wp ω) z = b := by
  have hn : ∀ z, wp ω (-z) = wp ω z := fun z => by
    rw [wp, wp, ← Equiv.tsum_eq (Equiv.neg G)]
    refine tsum_congr fun g => ?_
    simp only [term, Equiv.neg_apply, map_neg]
    ring_nf
  obtain ⟨z, hz, e⟩ := h.exists_wp_eq a
  have h1 := h.deriv_sq hz
  rw [e, ← hab] at h1
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h1 with h2 | h2
  · exact ⟨z, hz, e, h2⟩
  · refine ⟨-z, RangeComplement.neg_mem hz, by rw [hn, e], ?_⟩
    have h3 : (fun z => wp ω (-z)) = wp ω := funext hn
    have h4 := deriv_comp_neg (wp ω) (-z)
    rw [h3, neg_neg, h2, neg_neg] at h4
    exact h4

end

end MathlibExt.ModularInvariantOrbits
