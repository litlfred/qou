import QOU.Transcendental.MassTheory.RootHalfTurn.ExistsArrow

/-!
# `mem_braidArrows`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage`,
where the overview is.

Archimedean step: T1 mem_braidArrows
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- Every arrow from the base configuration to one of its orders acts as a braid. -/
lemma mem_braidArrows (π : Equiv.Perm (Fin 3))
    (p : FundamentalGroupoid.mk (bp 1) ⟶ FundamentalGroupoid.mk (bp π)) :
    p ∈ braidArrows.arrows _ _ := by
  have hle : ∀ {x y} (q : x ⟶ y), q ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ →
      q ∈ braidArrows.arrows _ _ := fun q hq =>
    Subgroupoid.mem_sInf_arrows.mp hq braidArrows halfTurn_mem
  have ha := exists_arrow π 1
  rw [mul_one] at ha
  obtain ⟨h, hh⟩ := ha
  have hl : p ≫ Groupoid.inv h ∈ braidArrows.arrows _ _ := by
    have e : bp 1 = basePt₁ 2 := Subtype.ext (by rw [bp_val]; rfl)
    refine hle _ ?_
    have := artin_generation (m := 2) two_pos
    rw [← e] at this
    exact this _
  have := Subgroupoid.mul _ hl (hle _ hh)
  rwa [Category.assoc, Groupoid.inv_comp, Category.comp_id] at this

end QOU.Mass.RootHalfTurn
