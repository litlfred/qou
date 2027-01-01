import MathlibExt.QMat.GlRelations

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `U_q(𝔤𝔩)` acts on the functions on a quantum matrix

* `isUqGl_rowOp`: the operators of `GlOperators.lean` satisfy the relations of `U_q(𝔤𝔩)`.
* `rowAct`, `colAct`: the actions of `U_q(𝔤𝔩)` on `Alg R q q⁻¹ I J`, by rows and by columns.
* `rowAct_mul`, `colAct_mul`: **they are module algebras**, `u(x y) = Σ u₍₁₎(x) u₍₂₎(y)`.

*Proof.* The product rule holds for the generators, and the elements for which it holds are a
subalgebra. The action on the columns is the transpose of the action on the rows. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (hq : q * qi = 1)

/-- **The operators satisfy the relations of `U_q(𝔤𝔩)`.** -/
theorem isUqGl_rowOp : IsUqGl q qi (rowOp (I := I) R J hq) where
  toIsWt := isWt_rowOp hq
  ef a := ef_rowOp hq a
  ef_ne _ _ h := ef_ne_rowOp hq h
  ee _ _ h h' := ee_rowOp hq h h'
  ff _ _ h h' := ff_rowOp hq h h'
  serre_e _ _ h := serre_e_rowOp hq h
  serre_f _ _ h := serre_f_rowOp hq h

variable (I J) in
/-- **The action of `U_q(𝔤𝔩)` of the rows.** -/
noncomputable def rowAct : UqGl R q qi I →ₐ[R] Module.End R (Alg R q qi I J) :=
  UqGl.lift (isUqGl_rowOp hq)

theorem rowAct_gen (x : GlGen I) : rowAct I J hq (UqGl.gen q qi x) = rowOp R J hq x :=
  UqGl.lift_gen _ _

/-- The action of `U ⊗ U` on `O ⊗ O`. -/
noncomputable def rowAct₂ : UqGl R q qi I ⊗[R] UqGl R q qi I →ₐ[R]
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) :=
  Algebra.TensorProduct.lift (onL.comp (rowAct I J hq))
    (onR.comp (rowAct I J hq))
    fun _ _ => TensorProduct.ext' fun _ _ => rfl

theorem rowAct₂_tmul (u v : UqGl R q qi I) (x y : Alg R q qi I J) :
    rowAct₂ hq (u ⊗ₜ v) (x ⊗ₜ y) = rowAct I J hq u x ⊗ₜ rowAct I J hq v y := by
  rw [rowAct₂, Algebra.TensorProduct.lift_tmul]; rfl

/-- **Module algebra**: `u(x y) = Σ u₍₁₎(x) u₍₂₎(y)`. -/
theorem rowAct_mul (u : UqGl R q qi I) :
    Carries (rowAct I J hq u) (rowAct₂ hq (UqGl.comul hq u)) := by
  let S : Subalgebra R (UqGl R q qi I) :=
    { carrier := {u | Carries (rowAct I J hq u) (rowAct₂ hq (UqGl.comul hq u))}
      mul_mem' := fun {u v} hu hv => by
        change Carries _ _
        rw [map_mul, map_mul, map_mul]; exact Carries.mul hu hv
      add_mem' := fun {u v} hu hv => by
        change Carries _ _
        rw [map_add, map_add, map_add]; exact Carries.add hu hv
      algebraMap_mem' := fun r t => by
        rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Module.algebraMap_end_apply,
          Module.algebraMap_end_apply, map_smul] }
  refine UqGl.mem_of_gen S (fun x => ?_) u
  change Carries _ _
  have hL : ∀ x, rowAct₂ (J := J) hq (UqGl.genL x) = genOnL I J hq x := fun x =>
    TensorProduct.ext' fun u v => by
      rw [UqGl.genL, rowAct₂_tmul, rowAct_gen, map_one]; rfl
  have hR : ∀ x, rowAct₂ (J := J) hq (UqGl.genR x) = genOnR I J hq x := fun x =>
    TensorProduct.ext' fun u v => by
      rw [UqGl.genR, rowAct₂_tmul, rowAct_gen, map_one]; rfl
  have hc : rowAct₂ (J := J) hq (cop UqGl.genL UqGl.genR x) =
      cop (genOnL I J hq) (genOnR I J hq) x := by
    cases x <;> simp only [cop, gH, gH', map_add, map_mul, hL, hR]
  rw [rowAct_gen, UqGl.comul_gen, hc]
  exact rowOp_mul' hq x

/-! ### The action on the columns -/

/-- Conjugation by the transposition. -/
noncomputable def conjT : Module.End R (Alg R q qi J I) →ₐ[R] Module.End R (Alg R q qi I J) where
  toFun f := (transpose R q qi I J hq).symm.toLinearMap ∘ₗ f ∘ₗ
      (transpose R q qi I J hq).toLinearMap
  map_one' := LinearMap.ext fun x => (transpose R q qi I J hq).symm_apply_apply x
  map_mul' f _ := LinearMap.ext fun _ => congrArg (fun y => (transpose R q qi I J hq).symm (f y))
    ((transpose R q qi I J hq).apply_symm_apply _).symm
  map_zero' := LinearMap.ext fun _ => map_zero (transpose R q qi I J hq).symm
  map_add' f _ := LinearMap.ext fun x =>
    map_add (transpose R q qi I J hq).symm (f (transpose R q qi I J hq x)) _
  commutes' r := LinearMap.ext fun x => (map_smul _ r _).trans
    (congrArg (r • ·) ((transpose R q qi I J hq).symm_apply_apply x))

variable (I J) in
/-- **The action of `U_q(𝔤𝔩)` of the columns**, by transposition. -/
noncomputable def colAct : UqGl R q qi J →ₐ[R] Module.End R (Alg R q qi I J) :=
  (conjT hq).comp (rowAct J I hq)

theorem colAct_apply (u : UqGl R q qi J) (x : Alg R q qi I J) : colAct I J hq u x =
    (transpose R q qi I J hq).symm (rowAct J I hq u (transpose R q qi I J hq x)) := rfl

theorem transpose_symm_X (i : I) (j : J) :
    (transpose R q qi I J hq).symm (X R q qi j i) = X R q qi i j := by
  rw [AlgEquiv.symm_apply_eq, transpose_X]

/-- The action of `U ⊗ U` on `O ⊗ O`. -/
noncomputable def colAct₂ : UqGl R q qi J ⊗[R] UqGl R q qi J →ₐ[R]
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) :=
  Algebra.TensorProduct.lift (onL.comp (colAct I J hq)) (onR.comp (colAct I J hq))
    fun _ _ => TensorProduct.ext' fun _ _ => rfl

theorem colAct₂_tmul (u v : UqGl R q qi J) (x y : Alg R q qi I J) :
    colAct₂ hq (u ⊗ₜ v) (x ⊗ₜ y) = colAct I J hq u x ⊗ₜ colAct I J hq v y := by
  rw [colAct₂, Algebra.TensorProduct.lift_tmul]; rfl

/-- **Module algebra**, for the columns. -/
theorem colAct_mul (u : UqGl R q qi J) :
    Carries (colAct I J hq u) (colAct₂ hq (UqGl.comul hq u)) := by
  intro t
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add t t' h h' => rw [map_add, map_add, h, h', map_add, map_add]
  | tmul x y =>
    have h := rowAct_mul (J := I) hq u (transpose R q qi I J hq x ⊗ₜ transpose R q qi I J hq y)
    rw [LinearMap.mul'_apply, ← map_mul] at h
    rw [LinearMap.mul'_apply, colAct_apply, h]
    generalize UqGl.comul hq u = w
    induction w using TensorProduct.induction_on with
    | zero => simp only [map_zero, LinearMap.zero_apply]
    | add w w' h h' =>
      rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, map_add, map_add, h,
        h']
    | tmul v v' =>
      rw [rowAct₂_tmul, colAct₂_tmul, LinearMap.mul'_apply, LinearMap.mul'_apply, map_mul]
      rfl

end QMat
