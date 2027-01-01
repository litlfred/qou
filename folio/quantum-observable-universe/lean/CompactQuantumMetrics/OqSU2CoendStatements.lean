/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.OqSU2FRTCoend

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coend of the cup and the cap is `O_q(SU(2))`: the full statement

`oq_su2_coend` states every item of the page of the same name.
-/

set_option autoImplicit false

namespace Coproduct

open TensorProduct QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- **The coend of the fundamental representation.** (0) For every family of maps between tensor
powers the coend represents the intertwining matrices, and its coproduct and counit are the matrix
ones. (1) For the cup and the cap, the matrix of the generators goes to `((α, β), (γ, δ))` under an
isomorphism of algebras. (2) This isomorphism takes the coproduct of the coend to that of
`O_q(SU(2))`. -/
theorem oq_su2_coend {R : Type*} [CommRing R] :
    (∀ {n : Type*} [Fintype n] [DecidableEq n] (D : IntertwinerData R n),
      Intertwines D (coendMat D) ∧
      (∀ {B : Type*} [Ring B] [Algebra R B] (M : n → n → B), Intertwines D M →
        ∃! φ : Coend D →ₐ[R] B, ∀ i j, φ (coendMat D i j) = M i j) ∧
      ∀ i j, Coalgebra.comul (R := R) (coendMat D i j) = ∑ k, coendMat D i k ⊗ₜ[R] coendMat D k j ∧
        Coalgebra.counit (R := R) (coendMat D i j) = if i = j then 1 else 0) ∧
    ∀ q : Rˣ, ∃ Φ : Coend (fundData q) ≃ₐ[R] OqSU2 R q,
      (Φ (coendMat (fundData q) 0 0) = α q ∧ Φ (coendMat (fundData q) 0 1) = β q ∧
        Φ (coendMat (fundData q) 1 0) = γ q ∧ Φ (coendMat (fundData q) 1 1) = δ q) ∧
      ∀ x, TensorProduct.map Φ.toLinearMap Φ.toLinearMap (Coalgebra.comul (R := R) x) = coprod q (Φ x) :=
  ⟨fun D => ⟨coendMat_intertwines D, fun M hM => ⟨liftPoint M hM, liftPoint_coendMat M hM,
      fun φ h => point_ext fun i j => by rw [h, liftPoint_coendMat]⟩,
      fun i j => ⟨coendComul_coendMat D i j, coendCounit_coendMat D i j⟩⟩,
    fun q => ⟨coendEquiv q, ⟨by simp [coendEquiv, coendToOq, oqMatrix], by simp [coendEquiv, coendToOq, oqMatrix],
      by simp [coendEquiv, coendToOq, oqMatrix], by simp [coendEquiv, coendToOq, oqMatrix]⟩,
      fun x => DFunLike.congr_fun (coendEquiv_comul q) x⟩⟩

end Coproduct
