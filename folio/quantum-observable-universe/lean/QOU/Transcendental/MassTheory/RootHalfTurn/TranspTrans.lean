import QOU.Transcendental.MassTheory.RootHalfTurn.Homotopy
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.ODETransport.TransportFlatCocycleEq
import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportEqOfHomotopic
import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportTrans

/-!
# `transp_trans`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Monodromy`,
where the overview is.

Archimedean step: T1 transp_trans
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Complex _root_.KZHolonomy QOU.MathlibExt.Braid _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- The transport of the KZ form along a continuous path of configurations. -/
noncomputable def transp {x y : confSet 3} (γ : Path x y) : Aˣ :=
  ((flatCocycle (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)).transport γ).unop

/-- The monodromy of a path from `x` to `x ∘ π`. -/
noncomputable def monodromy (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) : A :=
  ρ π * (transp ρ κ c γ : A)

/-- The transport of a composite is the product. -/
lemma transp_trans {x y z : confSet 3} (γ : Path x y) (δ : Path y z) :
    transp ρ κ c (γ.trans δ) = transp ρ κ c δ * transp ρ κ c γ := by
  unfold transp; rw [LocalCocycle.transport_trans, MulOpposite.unop_mul]

end QOU.Mass.RootHalfTurn
