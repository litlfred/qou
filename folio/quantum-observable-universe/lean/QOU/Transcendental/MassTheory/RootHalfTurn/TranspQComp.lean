import QOU.Transcendental.MassTheory.RootHalfTurn.TranspQMk

/-!
# `transpQ_comp`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 transpQ_comp
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The transport of a composite is the product. -/
lemma transpQ_comp {x y z : FundamentalGroupoid (confSet 3)} (p : x ⟶ y) (q : y ⟶ z) :
    transpQ ρ κ c (p ≫ q) = transpQ ρ κ c q * transpQ ρ κ c p := by
  unfold transpQ
  rw [FundamentalGroupoid.comp_eq, LocalCocycle.transportQ_comp, MulOpposite.unop_mul]

end QOU.Mass.RootHalfTurn
