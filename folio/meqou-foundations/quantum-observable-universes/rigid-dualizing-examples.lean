import CompactQuantumMetrics.OqSU2Dualizing
import MathlibExt.RigidDual.DualDimension

/-!
# Two rigid dualizing complexes

LaTeX label: `thm:rigid-dualizing-examples`
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual MathlibExt.QuantumKoszul

namespace QOU.QuantumObservableUniverses

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

universe u w w₁ w₂

/-- **Two rigid dualizing complexes** over a commutative ring `R`.

1. For `A = O_q(SU(2))` and a unit `q`, the bimodule `Canon ν`, that is `A` with `y • x = y x` and `x • y = x ν⁻¹ (y)`,
   is a rigid dualizing complex in degree `-3` if and only if `A` has finite injective dimension as an `R`-module. Here
   `ν` is the automorphism `α ↦ q² α`, `β ↦ β`, `γ ↦ γ`, `δ ↦ q⁻² δ`.
2. For an algebra `B` that is finite and projective over `R`, the dual `Omega R B` is a rigid dualizing complex in degree
   `0` if and only if it has finite injective dimension as an `R`-module. It has when `R` has finite injective dimension as
   an `R`-module.
3. If `R` has finite global dimension, then both are rigid dualizing complexes. -/
theorem rigid_dualizing_examples (R : Type u) [CommRing R] :
    (∀ (q : Rˣ) [HasExt.{w} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} (OqSU2 R q))]
        [HasExt.{w₂} (ModuleCat.{u} (OqSU2 R q)ᵐᵒᵖ)],
      (IsRigidDualizing R (OqSU2 R q) (Canon (R := R) (nuAlgEquiv q)) 3 ↔
          ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (OqSU2 R q)) n) ∧
        ((∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) →
          IsRigidDualizing R (OqSU2 R q) (Canon (R := R) (nuAlgEquiv q)) 3)) ∧
    ∀ (B : Type u) [Ring B] [Algebra R B] [Module.Finite R B] [Module.Projective R B]
      [HasExt.{w} (ModuleCat.{u} (B ⊗[R] Bᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} B)] [HasExt.{w₂} (ModuleCat.{u} Bᵐᵒᵖ)],
      (IsRigidDualizing R B (Omega R B) 0 ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R B)) n) ∧
        ((∃ n, HasInjectiveDimensionLT (ModuleCat.of R R) n) → IsRigidDualizing R B (Omega R B) 0) ∧
        ((∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) → IsRigidDualizing R B (Omega R B) 0) := by
  have dim (h : ∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) (W : ModuleCat.{u} R) :
      ∃ n, HasInjectiveDimensionLT W n :=
    h.imp fun _ hn => injectiveDimension_of_projectiveDimension hn W
  exact ⟨fun q _ _ _ => ⟨canon_isRigidDualizing_iff q, fun h => (canon_isRigidDualizing_iff q).2 (dim h _)⟩,
    fun B _ _ _ _ _ _ _ => ⟨omega_isRigidDualizing_iff, fun h => omega_isRigidDualizing_iff.2 (injectiveDimension_omega h),
      fun h => omega_isRigidDualizing_iff.2 (dim h _)⟩⟩

end QOU.QuantumObservableUniverses
