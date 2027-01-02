import QOU.Transcendental.MassTheory.RootHalfTurn.TranspQComp

/-!
# `transpQ_inv`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 transpQ_inv
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The transport of the inverse is the inverse. -/
lemma transpQ_inv {x y : FundamentalGroupoid (confSet 3)} (p : x ⟶ y) :
    transpQ ρ κ c (Groupoid.inv p) = (transpQ ρ κ c p)⁻¹ := by
  unfold transpQ
  rw [LocalCocycle.transportQ_inv, MulOpposite.unop_inv]

end QOU.Mass.RootHalfTurn
