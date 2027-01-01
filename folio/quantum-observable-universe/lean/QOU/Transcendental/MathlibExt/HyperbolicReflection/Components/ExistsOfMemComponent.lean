import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Group

/-!
# Components of an open set that is invariant under a reflection group

Archimedean step: T3 `exists_of_mem_component`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} {cs : CoxeterSystem M W}
variable {X : Type*} [MetricSpace X] [MulAction W X] {l : B → X → ℝ} {c : B → B → ℝ}

namespace IsReflectionAction

/-- The component of `x₀` consists of images of points of the chamber that are joined to `x₀`
inside the chamber, under products of reflections in walls that these points touch. -/
theorem exists_of_mem_component (h : IsReflectionAction cs l c)
    [Finite B] [ProperSpace X] {o : X}
    (ho : ∀ i, 0 < l i o) {Ω : Set X} (hΩ : IsOpen Ω)
    (hinv : ∀ (w : W) (x : X), w • x ∈ Ω ↔ x ∈ Ω)
    (hloc : ∀ t ∈ Ω ∩ chamber l, ∃ δ > 0, ∀ t' ∈ chamber l, dist t t' < δ →
      JoinedIn (Ω ∩ chamber l) t t')
    {H : Subgroup W} {x₀ : X} (hx₀ : x₀ ∈ Ω ∩ chamber l)
    (hH : ∀ i t, JoinedIn (Ω ∩ chamber l) x₀ t → l i t = 0 → cs.simple i ∈ H) {y : X}
    (hy : y ∈ connectedComponentIn Ω x₀) :
    ∃ u ∈ H, ∃ t, JoinedIn (Ω ∩ chamber l) x₀ t ∧ u • t = y := by
  set S : Set X := {y | ∃ u ∈ H, ∃ t, JoinedIn (Ω ∩ chamber l) x₀ t ∧ u • t = y} with hS
  have hcl : ∀ t, JoinedIn (Ω ∩ chamber l) x₀ t →
      Subgroup.closure (cs.simple '' {i | l i t = 0}) ≤ H := by
    intro t ht
    rw [Subgroup.closure_le]
    rintro _ ⟨i, hi, rfl⟩
    exact hH i t ht hi
  have key : ∀ y ∈ Ω, ∃ δ > 0, ∀ y' ∈ Ω, dist y y' < δ → (y ∈ S ↔ y' ∈ S) := by
    intro y hy
    obtain ⟨v, hv⟩ := h.exists_smul_mem ho y
    have ht : v • y ∈ Ω ∩ chamber l := ⟨(hinv v y).2 hy, hv⟩
    obtain ⟨δ₁, hδ₁, h1⟩ := h.exists_local ho hv
    obtain ⟨δ₂, hδ₂, h2⟩ := hloc _ ht
    -- one description of membership in `S` through the representative in the chamber
    have mem : ∀ (v : W) (y : X), v • y ∈ chamber l →
        (y ∈ S ↔ v ∈ H ∧ JoinedIn (Ω ∩ chamber l) x₀ (v • y)) := by
      intro v y hv
      constructor
      · rintro ⟨u, hu, t, h3, rfl⟩
        rw [← mul_smul] at hv ⊢
        have h4 := h.smul_eq h3.target_mem.2 hv
        rw [h4.1]
        exact ⟨by simpa using mul_mem (hcl t h3 h4.2) (inv_mem hu), h3⟩
      · rintro ⟨h3, h4⟩
        exact ⟨v⁻¹, inv_mem h3, _, h4, inv_smul_smul v y⟩
    refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y' hy' hd => ?_⟩
    obtain ⟨v', hv'⟩ := h.exists_smul_mem ho y'
    have h3 := h1 _ hv' (v * v'⁻¹) (by
      rw [← mul_smul, inv_mul_cancel_right, h.isometry]
      exact hd.trans_le (min_le_left _ _))
    have h4 : JoinedIn (Ω ∩ chamber l) (v • y) (v' • y') := by
      refine h2 _ hv' ?_
      have := h.dist_le hv hv' _ (v * v'⁻¹) rfl
      rw [← mul_smul, inv_mul_cancel_right, h.isometry] at this
      exact this.trans_lt (hd.trans_le (min_le_right _ _))
    rw [mem v y hv, mem v' y' hv']
    constructor
    · rintro ⟨h5, h6⟩
      refine ⟨?_, h6.trans h4⟩
      have := mul_mem (inv_mem (hcl _ h6 h3.2)) h5
      simpa using this
    · rintro ⟨h5, h6⟩
      have h7 := h6.trans h4.symm
      refine ⟨?_, h7⟩
      have := mul_mem (hcl _ h7 h3.2) h5
      simpa using this
  have hsub := connectedComponentIn_subset Ω x₀
  have h5 : IsOpen (Ω ∩ S) := by
    rw [Metric.isOpen_iff]
    rintro y ⟨h6, h7⟩
    obtain ⟨δ, hδ, h8⟩ := key y h6
    obtain ⟨ε, hε, h9⟩ := Metric.isOpen_iff.1 hΩ y h6
    refine ⟨min δ ε, lt_min hδ hε, fun z hz => ?_⟩
    have h10 := h9 (ball_subset_ball (min_le_right _ _) hz)
    exact ⟨h10, (h8 z h10 (by rw [dist_comm]; exact hz.trans_le (min_le_left _ _))).1 h7⟩
  have h6 : IsOpen (Ω \ S) := by
    rw [Metric.isOpen_iff]
    rintro y ⟨h6, h7⟩
    obtain ⟨δ, hδ, h8⟩ := key y h6
    obtain ⟨ε, hε, h9⟩ := Metric.isOpen_iff.1 hΩ y h6
    refine ⟨min δ ε, lt_min hδ hε, fun z hz => ?_⟩
    have h10 := h9 (ball_subset_ball (min_le_right _ _) hz)
    exact ⟨h10, fun h11 =>
      h7 ((h8 z h10 (by rw [dist_comm]; exact hz.trans_le (min_le_left _ _))).2 h11)⟩
  have h7 := (isPreconnected_connectedComponentIn (x := x₀) (F := Ω)).subset_left_of_subset_union
    h5 h6 (disjoint_sdiff_right.mono_left inter_subset_right)
    (fun z hz => by by_cases hzS : z ∈ S
                    · exact Or.inl ⟨hsub hz, hzS⟩
                    · exact Or.inr ⟨hsub hz, hzS⟩)
    ⟨x₀, mem_connectedComponentIn hx₀.1, hx₀.1, 1, one_mem _, x₀, JoinedIn.refl hx₀, one_smul _ _⟩
  exact (h7 hy).2

end IsReflectionAction

end MathlibExt.CoxeterChamber
