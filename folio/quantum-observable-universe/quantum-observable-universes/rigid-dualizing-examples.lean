import CompactQuantumMetrics.OqSU2Dualizing
import MathlibExt.QuantumKoszul.RigidComplex

/-!
# Two rigid dualizing complexes

LaTeX label: `thm:rigid-dualizing-examples`
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual MathlibExt.QuantumKoszul

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

universe u w w₁ w₂

/-- **Two rigid dualizing complexes** over a semisimple commutative ring `R`, for example a field.

1. For `A = O_q(SU(2))` and a unit `q`, the bimodule `Canon ν`, that is `A` with `y • x = y x` and `x • y = x ν⁻¹ (y)`,
   in degree `-3`. Here `ν` is the automorphism `α ↦ q² α`, `β ↦ β`, `γ ↦ γ`, `δ ↦ q⁻² δ`.
2. For an algebra `B` that is finite over `R`, the dual `Omega R B` in degree `0`. -/
theorem rigid_dualizing_examples (R : Type u) [CommRing R] [IsSemisimpleRing R] :
    (∀ (q : Rˣ) [HasExt.{w} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} (OqSU2 R q))]
        [HasExt.{w₂} (ModuleCat.{u} (OqSU2 R q)ᵐᵒᵖ)],
      IsRigidDualizing R (OqSU2 R q) (Canon (R := R) (nuAlgEquiv q)) 3) ∧
    ∀ (B : Type u) [Ring B] [Algebra R B] [Module.Finite R B] [HasExt.{w} (ModuleCat.{u} (B ⊗[R] Bᵐᵒᵖ))]
      [HasExt.{w₁} (ModuleCat.{u} B)] [HasExt.{w₂} (ModuleCat.{u} Bᵐᵒᵖ)], IsRigidDualizing R B (Omega R B) 0 := by
  have dec (M : Type u) : Nonempty (DecidableEq M) :=
    haveI (a b : M) : Nonempty (Decidable (a = b)) := by
      by_cases h : a = b
      · exact ⟨isTrue h⟩
      · exact ⟨isFalse h⟩
    ⟨fun a b => (this a b).some⟩
  refine ⟨fun q _ _ _ => canon_isRigidDualizing (n := 4) (fun Y => ?_) (fun Y => ?_)
    (canon_rigid (env_resolved q) (twisting q) (isCoAntipode q) (env_leftRegular q)), fun B _ _ _ _ _ _ =>
      omega_isRigidDualizing⟩
  · letI : Module R Y := Module.compHom Y (algebraMap R (OqSU2 R q))
    haveI : IsScalarTower R (OqSU2 R q) Y := ⟨fun r b m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
    haveI : Module.Projective R Y := Module.projective_of_isSemisimpleRing R Y
    obtain ⟨_⟩ := dec Y
    exact projectiveDimension_left q Y
  · letI : Module R Y := Module.compHom Y (algebraMap R (OqSU2 R q)ᵐᵒᵖ)
    haveI : IsScalarTower R (OqSU2 R q)ᵐᵒᵖ Y := ⟨fun r b m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
    haveI : Module.Projective R Y := Module.projective_of_isSemisimpleRing R Y
    obtain ⟨_⟩ := dec Y
    exact projectiveDimension_right q Y

end QOU.QuantumObservableUniverses
