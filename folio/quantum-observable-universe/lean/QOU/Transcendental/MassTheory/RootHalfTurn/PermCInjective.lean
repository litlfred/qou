import QOU.Transcendental.MassTheory.RootHalfTurn.LiftHomotopic

/-!
# `permC_injective`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 permC_injective
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- `u` is the monodromy of the loop `γ`. -/
def Val {z : Base} (x : confSet 3) (γ : Path z z) (u : Aˣ) : Prop :=
  ∃ (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)), (∀ t, IsRoots (Γ t) (γ t)) ∧
    u = permU ρ π * transp ρ κ c Γ

/-- Two different relabellings of a configuration are different. -/
lemma permC_injective (x : confSet 3) {π τ : Equiv.Perm (Fin 3)} (h : permC π x = permC τ x) :
    π = τ := Equiv.ext fun i => x.2 (congrFun (congrArg Subtype.val h) i)

end QOU.Mass.RootHalfTurn
