import QOU.Transcendental.MassTheory.RootHalfTurn.TranspSegment

/-!
# `mem_goodArrows`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 mem_goodArrows
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The arrows on which the transport is equivariant, and equal to `1` at `κ = 0`. -/
def goodArrows (π : Equiv.Perm (Fin 3)) : Subgroupoid (FundamentalGroupoid (confSet 3)) where
  arrows x y := {p | transpQ ρ κ c ((FundamentalGroupoid.map (permC π)).map p) =
    (permU ρ π)⁻¹ * transpQ ρ κ c p * permU ρ π ∧ (κ = 0 → transpQ ρ κ c p = 1)}
  inv := by
    rintro x y p ⟨h1, h2⟩
    refine ⟨?_, fun h0 => by rw [transpQ_inv, h2 h0, inv_one]⟩
    rw [Groupoid.inv_eq_inv, Functor.map_inv, ← Groupoid.inv_eq_inv, ← Groupoid.inv_eq_inv,
      transpQ_inv, transpQ_inv, h1]
    group
  mul := by
    rintro x y z p ⟨h1, h2⟩ q ⟨h3, h4⟩
    refine ⟨?_, fun h0 => by rw [transpQ_comp, h2 h0, h4 h0, one_mul]⟩
    rw [Functor.map_comp, transpQ_comp, transpQ_comp, h1, h3]
    group

/-- Every arrow is equivariant. -/
lemma mem_goodArrows (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) :
    (⟦γ⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈
      (goodArrows ρ κ c π).arrows _ _ := by
  refine mem_of_segments _ (fun {x y} γ h => ?_) γ
  obtain ⟨h1, h2⟩ := transp_segment ρ κ c π γ h
  refine ⟨Units.ext ?_, fun h0 => Units.ext (h2 h0)⟩
  rw [← permU_inv]
  exact h1

end QOU.Mass.RootHalfTurn
