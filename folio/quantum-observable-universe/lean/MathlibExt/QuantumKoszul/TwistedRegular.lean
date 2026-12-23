import MathlibExt.RigidDual.Enveloping

/-!
# The regular bimodule with a twisted right action

For an automorphism `σ` of an algebra `A` over `R`:

* `Canon σ`: the bimodule `A` with `y • x = y x` and `x • y = x σ⁻¹ (y)`.
* `canonOuter`: `Canon ⊗ Canon` with the outer action is the free module of rank one over `A ⊗ Aᵐᵒᵖ`.
* `innerMap`: the inner action on `W ⊗ W`, for a bimodule `W`; on `Canon ⊗ Canon` it is a right multiplication of
  `A ⊗ Aᵐᵒᵖ` (`innerMap_canonOuter`).
-/

set_option autoImplicit false

open TensorProduct MulOpposite MathlibExt.RigidDual

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {σ : A ≃ₐ[R] A}

/-- The bimodule `A` with the left multiplication, and with the right multiplication twisted by `σ⁻¹`. -/
def Canon (_ : A ≃ₐ[R] A) : Type u := A


instance : AddCommGroup (Canon σ) := inferInstanceAs (AddCommGroup A)
instance : Module R (Canon σ) := inferInstanceAs (Module R A)
instance : Module A (Canon σ) := inferInstanceAs (Module A A)
instance : Module Aᵐᵒᵖ (Canon σ) := Module.compHom A (RingEquiv.op σ.symm.toRingEquiv).toRingHom

theorem canon_smul (y x : A) : y • (show Canon σ from x) = (show Canon σ from y * x) := rfl
theorem canon_op_smul (y x : A) : op y • (show Canon σ from x) = (show Canon σ from x * σ.symm y) := rfl

instance : IsScalarTower R A (Canon σ) := inferInstanceAs (IsScalarTower R A A)
instance : IsScalarTower R Aᵐᵒᵖ (Canon σ) := ⟨fun r y x => by
  obtain ⟨y, rfl⟩ := op_surjective y
  change (show A from x) * σ.symm (r • y) = r • ((show A from x) * σ.symm y)
  rw [map_smul, mul_smul_comm]⟩
instance : SMulCommClass A Aᵐᵒᵖ (Canon σ) := ⟨fun y z x => by
  obtain ⟨z, rfl⟩ := op_surjective z
  exact (mul_assoc y (show A from x) (σ.symm z)).symm⟩

variable (σ) in
/-- The free module of rank one is `Canon ⊗ Canon` with the outer action, by `x ⊗ y ↦ x ⊗ σ⁻¹ (y)`. -/
def canonOuter : (A ⊗[R] Aᵐᵒᵖ) ≃ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R (Canon σ) A :=
  let f : A ⊗[R] Aᵐᵒᵖ ≃ₗ[R] Canon σ ⊗[R] Canon σ :=
    TensorProduct.congr (LinearEquiv.refl R A) ((opLinearEquiv R (M := A)).symm.trans σ.symm.toLinearEquiv)
  { f with
    map_smul' := fun e z => by
      induction e with
      | zero => exact (congrArg f (zero_mul z)).trans ((map_zero f).trans
          (mzero_smul (N := Outer R (Canon σ) A) (show Outer R (Canon σ) A from f z)).symm)
      | add e e' h h' =>
        refine (congrArg f (add_mul e e' z)).trans ((map_add f _ _).trans ?_)
        exact (congrArg₂ (· + ·) h h').trans (add_smul e e' (show Outer R (Canon σ) A from f z)).symm
      | tmul u v =>
        obtain ⟨v, rfl⟩ := op_surjective v
        induction z with
        | zero => exact (congrArg f (mul_zero _)).trans ((map_zero f).trans
            ((congrArg _ (map_zero f)).trans (smul_zero (A := Outer R (Canon σ) A) (u ⊗ₜ[R] op v))).symm)
        | add z z' h h' =>
          refine (congrArg f (mul_add _ z z')).trans ((map_add f _ _).trans ((congrArg₂ (· + ·) h h').trans ?_))
          exact ((congrArg _ (map_add f z z')).trans (smul_add (A := Outer R (Canon σ) A) (u ⊗ₜ[R] op v) _ _)).symm
        | tmul x y =>
          obtain ⟨y, rfl⟩ := op_surjective y
          refine (congrArg f (Algebra.TensorProduct.tmul_mul_tmul u x (op v) (op y))).trans
            (Eq.trans ?_ (outer_smul u v _).symm)
          exact congrArg (fun w : A => (show Canon σ from u * x) ⊗ₜ[R] (show Canon σ from w)) (map_mul σ.symm y v) }

theorem canonOuter_tmul (x y : A) : canonOuter σ (x ⊗ₜ op y) =
    (show Outer R (Canon σ) A from (show Canon σ from x) ⊗ₜ[R] (show Canon σ from σ.symm y)) := rfl

/-- The inner action on `W ⊗ W`: `u ⊗ v ↦ u y ⊗ x v`. It commutes with the outer action. -/
def innerMap (W : Type u) [AddCommGroup W] [Module R W] [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W]
    [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W] (x y : A) :
    Outer R W A →ₗ[A ⊗[R] Aᵐᵒᵖ] Outer R W A :=
  let f : W ⊗[R] W →ₗ[R] W ⊗[R] W := TensorProduct.map (ract R W y) (lact R W x)
  { toFun := fun z => f z
    map_add' := fun z z' => map_add f z z'
    map_smul' := fun e z => by
      induction e with
      | zero =>
        exact (congrArg f (mzero_smul (S := A ⊗[R] Aᵐᵒᵖ) (N := Outer R W A) z)).trans <|
          ((map_zero f).trans (mzero_smul (N := Outer R W A) (show Outer R W A from f z)).symm)
      | add e e' h h' =>
        refine (congrArg f (add_smul e e' z)).trans ((map_add f _ _).trans ?_)
        exact (congrArg₂ (· + ·) h h').trans (add_smul e e' (show Outer R W A from f z)).symm
      | tmul u v =>
        obtain ⟨v, rfl⟩ := op_surjective v
        refine (congrArg f (outer_smul u v z)).trans (Eq.trans ?_ (outer_smul u v (f z)).symm)
        change (TensorProduct.map (ract R W y) (lact R W x) ∘ₗ (lact R W u).rTensor W ∘ₗ (ract R W v).lTensor W) z =
          ((lact R W u).rTensor W ∘ₗ (ract R W v).lTensor W ∘ₗ TensorProduct.map (ract R W y) (lact R W x)) z
        congr 1
        refine TensorProduct.ext' fun m n => ?_
        change (op y • u • m) ⊗ₜ[R] (x • op v • n) = (u • op y • m) ⊗ₜ[R] (op v • x • n)
        rw [smul_comm u, smul_comm x] }

theorem innerMap_canonOuter (x y : A) (e : A ⊗[R] Aᵐᵒᵖ) :
    innerMap (Canon σ) x y (canonOuter σ e) = canonOuter σ (e * (σ.symm y ⊗ₜ[R] op (σ x))) := by
  induction e with
  | zero => rw [map_zero, map_zero, zero_mul, map_zero]
  | add e e' h h' => rw [map_add, map_add, h, h', add_mul, map_add]
  | tmul u v =>
    obtain ⟨v, rfl⟩ := op_surjective v
    rw [Algebra.TensorProduct.tmul_mul_tmul, ← op_mul, canonOuter_tmul, canonOuter_tmul, map_mul,
      AlgEquiv.symm_apply_apply]
    rfl

end MathlibExt.QuantumKoszul
