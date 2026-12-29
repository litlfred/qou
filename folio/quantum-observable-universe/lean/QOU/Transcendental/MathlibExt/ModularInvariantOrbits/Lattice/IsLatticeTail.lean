import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.DifferentiableAtTerm

/-!
# The Weierstrass function of a lattice: `IsLattice.tail`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.tail`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- Off a finite set of summands, the series is holomorphic on a disc. -/
theorem IsLattice.tail (h : IsLattice ω) (a : G) {R : ℝ} (hR : 0 < R) :
    ∃ (t : Finset G) (ha : a ∉ t) (s : Finset G), s = t.cons a ha ∧ (∀ g ∉ s, 2 * R < ‖ω g‖) ∧
      (∀ z ∈ Metric.ball (0 : ℂ) R, Summable fun g : {g // g ∉ s} => term ω g z) ∧
      DifferentiableOn ℂ (fun z => ∑' g : {g // g ∉ s}, term ω g z) (Metric.ball 0 R) := by
  have hfin : ({g | ‖ω g‖ ≤ 2 * R} \ {a}).Finite := (h.finite (2 * R)).diff
  have ha : a ∉ hfin.toFinset := by simp
  have hs : ∀ g ∉ hfin.toFinset.cons a ha, 2 * R < ‖ω g‖ := fun g hg => by
    simp only [Finset.mem_cons, Set.Finite.mem_toFinset, not_or] at hg
    by_contra hn
    exact hg.2 ⟨not_lt.1 hn, hg.1⟩
  have hb : ∀ (g : {g // g ∉ hfin.toFinset.cons a ha}) (z : ℂ), z ∈ Metric.ball (0 : ℂ) R →
      ‖term ω g z‖ ≤ 10 * R * (‖ω g‖ ^ 3)⁻¹ := fun g z hz =>
    norm_term_le hR (by simpa using (mem_ball_zero_iff.1 hz).le) (hs g g.2)
  have hsum : Summable fun g : {g // g ∉ hfin.toFinset.cons a ha} =>
      10 * R * (‖ω g‖ ^ 3)⁻¹ := (h.summable.subtype _).mul_left _
  refine ⟨_, ha, _, rfl, hs, fun z hz => .of_norm_bounded hsum fun g => hb g z hz, ?_⟩
  refine Complex.differentiableOn_tsum_of_summable_norm hsum (fun g z hz => ?_)
    Metric.isOpen_ball hb
  refine (differentiableAt_term fun e => ?_).differentiableWithinAt
  have h1 := hs g g.2
  rw [← e] at h1
  have := mem_ball_zero_iff.1 hz
  linarith

end

end MathlibExt.ModularInvariantOrbits
