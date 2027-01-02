import QOU.MassTheory.BraidPullbackHecke
import QOU.Transcendental.MassTheory.RootHalfTurn.Segments

/-!
# `transpQ_mk`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 transpQ_mk
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- Relabelling of the points, `x ↦ x ∘ π`. -/
def permC (π : Equiv.Perm (Fin 3)) : C(confSet 3, confSet 3) where
  toFun x := ⟨x.1 ∘ π, x.2.comp π.injective⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact (continuous_apply _).comp continuous_subtype_val

/-- The transport on homotopy classes. -/
noncomputable def transpQ {x y : confSet 3} (q : Path.Homotopic.Quotient x y) : Aˣ :=
  ((flatCocycle (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)).transportQ q).unop

/-- The transport of a path is that of its class. -/
lemma transpQ_mk {x y : confSet 3} (γ : Path x y) : transpQ ρ κ c ⟦γ⟧ = transp ρ κ c γ := rfl

end QOU.Mass.RootHalfTurn
