import MathlibExt.QuantumKoszul.RigidComplex

/-!
# Rigid dualizing complexes

LaTeX label: `def:rigid-dualizing-complex`

Reference: [yekutieli-zhang1999-auslander-dualizing] https://arxiv.org/abs/math/9804005
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.QuantumKoszul

namespace QOU.AlgebraicSubstrate

universe u w w₁ w₂

/-- **Rigid dualizing complex** of an algebra `A` over `R`, for a complex with one nonzero term: the bimodule `W` in
degree `-d`. The three conditions are the fields of `IsRigidDualizing`:

1. `injective_left`, `injective_right`: finite injective dimension on both sides;
2. `rigid_vanish`, `rigid`: the rigidifying isomorphism `W[d] ≃ RHom (A, W[d] ⊗ W[d])` over `A ⊗ Aᵐᵒᵖ`;
3. `dual_left_vanish`, `dual_left`, `dual_right_vanish`, `dual_right`: right and left multiplication are isomorphisms
   from `A` to `RHom (W[d], W[d])` over `A` and over `Aᵐᵒᵖ`.

Complexes with more than one nonzero term are not covered. -/
abbrev RigidDualizingComplex (R A W : Type u) [CommRing R] [Ring A] [Algebra R A] [AddCommGroup W] [Module R W]
    [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W] [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W] (d : ℕ)
    [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} A)] [HasExt.{w₂} (ModuleCat.{u} Aᵐᵒᵖ)] :
    Prop :=
  IsRigidDualizing R A W d

end QOU.AlgebraicSubstrate
