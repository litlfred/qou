import QOU.BraidsAndKnots.HAdicDrinfeld.JimboComparison
import HeckeTemperleyLieb.StrandTangle
import BraidKnotOctonion.BMWTensorPositivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Tensor powers in the Drinfeld category and as modules

Bean `qou-kzjb`. In the category of representations the tensor power is nested on the right,
`X ⊗ (X ⊗ ⋯)`, and `YangBaxterBraidAction.TPow` is nested on the left. Reading the factors from
right to left, `x_1 ⊗ (x_2 ⊗ ⋯) ↦ (⋯ ⊗ x_2) ⊗ x_1`, identifies the two without any associator
(`revEquiv`). It carries an operator on the strands `i`, `i + 1` to its image under the flip on the
strands `n − i`, `n − i + 1` (`rev_strand`), as an isomorphism of algebras (`revEnd`).

Base ring (§7c): an arbitrary commutative ring `k`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.Rep

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
open HeckeTemperleyLieb.YangBaxterBraidAction (TPow ext1 last)
open scoped TensorProduct

universe u w

variable {k : Type u} {A : Type w} [CommRing k] [Ring A] [Algebra k A] [Algebra ℚ k] [Algebra ℚ A]
  [IsScalarTower ℚ k A] {D : CasimirData k A} {U : CounitData D} (X : Plain D U)

/-- `x_1 ⊗ (x_2 ⊗ ⋯) ↦ (⋯ ⊗ x_2) ⊗ x_1`. -/
noncomputable def revEquiv : ∀ n : ℕ, strandV X n ≃ₗ[k] TPow k X.V n
  | 0 => LinearEquiv.refl k k
  | n + 1 => (TensorProduct.comm k X.V (strandV X n)).trans
      (TensorProduct.congr (revEquiv n) (LinearEquiv.refl k X.V))

lemma revEquiv_tmul (n : ℕ) (x : X.V) (y : strandV X n) :
    revEquiv X (n + 1) (x ⊗ₜ[k] y) = revEquiv X n y ⊗ₜ[k] x := rfl

variable {X}

/-- An operator on two factors, read from right to left. -/
noncomputable def flipEnd (f : X ⊗ X ⟶ X ⊗ X) : Module.End k (X.V ⊗[k] X.V) :=
  (TensorProduct.comm k X.V X.V).toLinearMap ∘ₗ f.f ∘ₗ (TensorProduct.comm k X.V X.V).toLinearMap

/-- `f` on the first two strands. -/
lemma head_f_tmul (f : X ⊗ X ⟶ X ⊗ X) (Y : Plain D U) (x y : X.V) (z : Rep.V Y) :
    (head f Y).f (x ⊗ₜ[k] (y ⊗ₜ[k] z)) = TensorProduct.assoc k X.V X.V (Rep.V Y)
      ((show X.V ⊗[k] X.V from f.f (x ⊗ₜ[k] y)) ⊗ₜ[k] z) := by
  have h1 : (α_ X X Y).inv.f (x ⊗ₜ[k] (y ⊗ₜ[k] z)) = (x ⊗ₜ[k] y) ⊗ₜ[k] z := by
    have h2 := LinearMap.congr_fun (congrArg Hom.f (α_ X X Y).hom_inv_id) ((x ⊗ₜ[k] y) ⊗ₜ[k] z)
    have h3 := LinearMap.congr_fun (Plain.associator_f U X X Y) ((x ⊗ₜ[k] y) ⊗ₜ[k] z)
    exact (congrArg _ h3).symm.trans h2
  change (α_ X X Y).hom.f ((f ▷ Y).f ((α_ X X Y).inv.f (x ⊗ₜ[k] (y ⊗ₜ[k] z)))) = _
  rw [h1]
  exact LinearMap.congr_fun (Plain.associator_f U X X Y) _

lemma rev_assoc (n : ℕ) (p : X.V ⊗[k] X.V) (z : strandV X n) :
    revEquiv X (n + 2) (TensorProduct.assoc k X.V X.V (strandV X n) (p ⊗ₜ[k] z)) =
      (TensorProduct.assoc k (TPow k X.V n) X.V X.V).symm
        (revEquiv X n z ⊗ₜ[k] TensorProduct.comm k X.V X.V p) := by
  induction p using TensorProduct.induction_on with
  | zero => simp only [TensorProduct.zero_tmul, TensorProduct.tmul_zero, map_zero]
  | add x y hx hy => simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, map_add, hx, hy]
  | tmul a b => rfl

/-- **An operator on the strands `i`, `i + 1`, read from right to left.** -/
theorem rev_strand (f : X ⊗ X ⟶ X ⊗ X) : ∀ (n : ℕ) (i : Fin (n + 1)) (x : strandV X (n + 2)),
    revEquiv X (n + 2) ((strand f (n + 1) i).f x) =
      HeckeTemperleyLieb.YangBaxterBraidAction.strand (flipEnd f) n (n - i) (revEquiv X (n + 2) x) := by
  have zero (n : ℕ) (x : strandV X (n + 2)) : revEquiv X (n + 2) ((strand f (n + 1) 0).f x) =
      HeckeTemperleyLieb.YangBaxterBraidAction.strand (flipEnd f) n n (revEquiv X (n + 2) x) := by
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul x w =>
      change X.V ⊗[k] strandV X n at w
      induction w using TensorProduct.induction_on with
      | zero => simp only [TensorProduct.tmul_zero, map_zero]
      | add y z hy hz => simp only [TensorProduct.tmul_add, map_add, hy, hz]
      | tmul y z =>
        rw [HeckeTemperleyLieb.YangBaxterBraidAction.strand_top]
        refine (congrArg _ (head_f_tmul f (strandPow X n) x y z)).trans
          ((rev_assoc n _ z).trans ?_)
        exact (QOU.KohnoBCD.BMWTensor.last_assoc_symm (flipEnd f) (revEquiv X n z) (y ⊗ₜ[k] x)).symm
  intro n
  induction n with
  | zero =>
    intro i
    obtain rfl : i = 0 := Fin.ext (by omega)
    exact zero 0
  | succ n ih =>
    intro i
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
    · exact zero (n + 1)
    · intro x
      rw [show n + 1 - (i.succ : ℕ) = n - i by rw [Fin.val_succ]; omega,
        HeckeTemperleyLieb.YangBaxterBraidAction.strand_succ _ (by omega)]
      induction x using TensorProduct.induction_on with
      | zero => simp only [map_zero]
      | add x y hx hy => simp only [map_add, hx, hy]
      | tmul x w => exact congrArg (· ⊗ₜ[k] x) (ih i w)

variable (X) in
/-- The endomorphisms of `X^{⊗n}` as operators on the left-nested tensor power. -/
noncomputable def revEnd (n : ℕ) :
    End (strandPow X n) →ₐ[k] Module.End k (TPow k X.V n) :=
  ((revEquiv X n).conjAlgEquiv k).toAlgHom.comp
    { toFun := fun φ => (Hom.f φ.asHom : strandV X n →ₗ[k] strandV X n)
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl
      commutes' := fun _ => rfl }

theorem revEnd_apply (n : ℕ) (φ : End (strandPow X n)) (u : TPow k X.V n) :
    revEnd X n φ u = revEquiv X n (Hom.f φ.asHom ((revEquiv X n).symm u)) := rfl

theorem revEnd_strand (f : X ⊗ X ⟶ X ⊗ X) (n : ℕ) (i : Fin (n + 1)) :
    revEnd X (n + 2) (End.of (strand f (n + 1) i)) =
      HeckeTemperleyLieb.YangBaxterBraidAction.strand (flipEnd f) n (n - i) := by
  refine LinearMap.ext fun u => ?_
  rw [revEnd_apply, rev_strand, LinearEquiv.apply_symm_apply]

end QOU.BraidsAndKnots.HAdicDrinfeld.Rep
