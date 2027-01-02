import QOU.MathlibExt.CoveringAction.SurjectiveToTopMap

/-!
# CoveringAction: `exists_isOpen_label`

* `exists_isOpen_label`: every point has a neighbourhood that is moved off itself, if the action
  on the labels is free.

Archimedean step: T3 `exists_isOpen_label`
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

namespace SSet

open TopCat

variable {G : Type v} [Group G] {E K : SSet.{u}} {D : Type u} (ρ : G →* End E)

variable {ρ} {p : E ⟶ K}

/-- Every point has a neighbourhood that is moved off itself, if the action on the labels is free. -/
theorem exists_isOpen_label (l : E ⟶ indiscrete D) (σ : G → D → D)
    (hσ : ∀ g, g ≠ 1 → ∀ d, σ g d ≠ d) (hl : ∀ g, (ρ g).asHom ≫ l = l ≫ indiscrete.map (σ g))
    (a : toTop.obj E) : ∃ U : Set (toTop.obj E), IsOpen U ∧ a ∈ U ∧
      ∀ g, g ≠ 1 → ∀ b ∈ U, toTop.map (ρ g).asHom b ∉ U := by
  obtain ⟨U, hU, ha, h⟩ := exists_isOpen_disjoint (toTop.map l a)
  refine ⟨toTop.map l ⁻¹' U, hU.preimage (toTop.map l).hom.continuous, ha, fun g hg b hb hb' => ?_⟩
  refine h (σ g) (hσ g hg) _ hb ?_
  have e : toTop.map (ρ g).asHom ≫ toTop.map l = toTop.map l ≫ toTop.map (indiscrete.map (σ g)) := by
    rw [← toTop.map_comp, ← toTop.map_comp]
    exact congrArg _ (hl g)
  exact (ConcreteCategory.congr_hom e b) ▸ hb'

end SSet
