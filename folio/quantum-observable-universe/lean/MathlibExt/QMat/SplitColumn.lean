import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Order.WithBot
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.RingTheory.TensorProduct.Maps
import MathlibExt.QMat.Columns

/-!
# Splitting off the first column of a quantum matrix

`O = Alg R q q⁻¹ I J` and `P = Col R q q⁻¹ I`, the functions on one column. The algebra for the
index set `WithBot J` of columns acts on `P ⊗ O`. The new first column acts by multiplication on
`P`. An entry of another column has to pass `P` first:

  `X_ij (p ⊗ y) = Σ_a L_ia p ⊗ X_aj y`   (`isQMat_colOp`).

* `X_mul_col`: `X_ij p = Σ_a (L_ia p) X_aj` holds in the algebra.
* `colEquiv`: hence the product `P ⊗ O → Alg R q q⁻¹ I (WithBot J)` is an isomorphism of modules.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.1, Lemma 5.2.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

variable (R q qi I J) in
/-- The inclusion of the functions on the first column. -/
noncomputable def colIncl : Col R q qi I →ₐ[R] Alg R q qi I (WithBot J) :=
  lift (Y := fun i _ => X R q qi i ⊥) fun i k _ _ => by
    simpa using isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := WithBot J) i k ⊥ ⊥

variable (R q qi I J) in
/-- The inclusion of the functions on the other columns. -/
noncomputable def restIncl : Alg R q qi I J →ₐ[R] Alg R q qi I (WithBot J) :=
  lift (Y := fun i j => X R q qi i (j : WithBot J)) fun i k j l => by
    simpa only [WithBot.coe_inj, WithBot.coe_lt_coe] using
      isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := WithBot J) i k j l

theorem colIncl_cx (i : I) : colIncl R q qi I J (cx R q qi i) = X R q qi i ⊥ := lift_X _ _ _

theorem restIncl_X (i : I) (j : J) : restIncl R q qi I J (X R q qi i j) =
    X R q qi i (j : WithBot J) :=
  lift_X _ _ _

variable [Fintype I]

/-- **An entry of another column passes the first column by the operators `L`.** -/
theorem X_mul_col (hq : q * qi = 1) (j : J) (p : Col R q qi I) : ∀ i : I,
    X R q qi i (j : WithBot J) * colIncl R q qi I J p =
      ∑ a, colIncl R q qi I J (opL R q qi hq i a p) * X R q qi a (j : WithBot J) := by
  refine induction (R := R) (q := q) (qi := qi) (p := fun p => ∀ i : I,
    X R q qi i (j : WithBot J) * colIncl R q qi I J p =
      ∑ a, colIncl R q qi I J (opL R q qi hq i a p) * X R q qi a (j : WithBot J)) ?_ ?_ ?_ ?_ p
  · intro i
    rw [Finset.sum_eq_single i]
    · rw [opL_one, if_pos rfl, map_one, mul_one, one_mul]
    · intro a _ h; rw [opL_one, if_neg h.symm, map_zero, zero_mul]
    · intro h; exact absurd (Finset.mem_univ i) h
  · intro c a h i
    simp only [map_smul, mul_smul_comm, smul_mul_assoc, h, Finset.smul_sum]
  · intro a b h1 h2 i
    simp only [map_add, mul_add, add_mul, h1, h2, Finset.sum_add_distrib]
  · intro m _ p ih i
    have hr := isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := WithBot J) m i ⊥ (j : WithBot J)
    rw [if_neg WithBot.bot_ne_coe, if_neg not_lt_bot, one_smul, zero_smul, add_zero] at hr
    change _ * colIncl R q qi I J (cx R q qi m * p) =
      ∑ a, colIncl R q qi I J (opL R q qi hq i a (cx R q qi m * p)) * _
    rw [map_mul, colIncl_cx, ← mul_assoc, ← hr, add_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc,
      mul_assoc, ih i, ih m, Finset.mul_sum, Finset.mul_sum, Finset.smul_sum, Finset.smul_sum,
      ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [opL_X_mul, map_add, map_smul, map_smul, map_mul, map_mul, colIncl_cx, colIncl_cx, add_mul,
      smul_mul_assoc, smul_mul_assoc, mul_assoc, mul_assoc]

/-! ### The action on `P ⊗ O` -/

variable (R q qi J) in
/-- An operator on the first factor. -/
noncomputable def onCol : Module.End R (Col R q qi I) →ₐ[R]
    Module.End R (Col R q qi I ⊗[R] Alg R q qi I J) :=
  Module.End.rTensorAlgHom R _ _

variable (R q qi I J) in
/-- Multiplication on the second factor. -/
noncomputable def mulRest : Alg R q qi I J →ₐ[R] Module.End R (Col R q qi I ⊗[R] Alg R q qi I J) :=
  (Module.End.lTensorAlgHom R _ _).comp (Algebra.lmul R (Alg R q qi I J))

omit [Fintype I] in
theorem onCol_tmul (f : Module.End R (Col R q qi I)) (p : Col R q qi I) (y : Alg R q qi I J) :
    onCol R q qi J f (p ⊗ₜ y) = f p ⊗ₜ y := rfl

omit [Fintype I] in
theorem mulRest_tmul (x : Alg R q qi I J) (p : Col R q qi I) (y : Alg R q qi I J) :
    mulRest R q qi I J x (p ⊗ₜ y) = p ⊗ₜ (x * y) := rfl

omit [Fintype I] in
theorem commute_onCol_mulRest (f : Module.End R (Col R q qi I)) (x : Alg R q qi I J) :
    Commute (onCol R q qi J f) (mulRest R q qi I J x) :=
  TensorProduct.ext' fun _ _ => rfl

variable (R q qi J) in
/-- The action of the entries: the first column multiplies, the others pass it by `L`. -/
noncomputable def colOp (hq : q * qi = 1) (i : I) : WithBot J →
    Module.End R (Col R q qi I ⊗[R] Alg R q qi I J)
  | ⊥ => onCol R q qi J (Algebra.lmul R (Col R q qi I) (cx R q qi i))
  | (j : J) => ∑ a, onCol R q qi J (opL R q qi hq i a) * mulRest R q qi I J (X R q qi a j)

theorem colOp_coe (hq : q * qi = 1) (i : I) (j : J) : colOp R q qi J hq i j =
    ∑ a, onCol R q qi J (opL R q qi hq i a) * mulRest R q qi I J (X R q qi a j) := rfl

theorem colOp_bot (hq : q * qi = 1) (i : I) : colOp R q qi J hq i ⊥ =
    onCol R q qi J (Algebra.lmul R (Col R q qi I) (cx R q qi i)) := rfl

/-- `L_ka` after the multiplication by `X_i`. -/
theorem colOp_mul_bot (hq : q * qi = 1) (i k : I) (l : J) :
    colOp R q qi J hq k l * colOp R q qi J hq i ⊥ =
      (if i = k then q else 1) • (colOp R q qi J hq i ⊥ * colOp R q qi J hq k l) +
        (if i < k then q - qi else 0) • (colOp R q qi J hq k ⊥ * colOp R q qi J hq i l) := by
  have h : ∀ a, opL R q qi hq k a * Algebra.lmul R (Col R q qi I) (cx R q qi i) =
      (if i = k then q else 1) • (Algebra.lmul R (Col R q qi I) (cx R q qi i) * opL R q qi hq k a) +
        (if i < k then q - qi else 0) •
          (Algebra.lmul R (Col R q qi I) (cx R q qi k) * opL R q qi hq i a) := fun a =>
    LinearMap.ext fun p => opL_X_mul hq i k a p
  simp only [colOp_coe, colOp_bot, Finset.sum_mul, Finset.mul_sum, Finset.smul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [mul_assoc, ← (commute_onCol_mulRest _ _).eq, ← mul_assoc, ← map_mul, h, map_add, map_smul,
    map_smul, map_mul, map_mul, add_mul, smul_mul_assoc, smul_mul_assoc, mul_assoc, mul_assoc]

/-- **The operators `colOp` form a quantum matrix.** -/
theorem isQMat_colOp (hq : q * qi = 1) : IsQMat q qi (colOp R q qi (I := I) J hq) := by
  intro i k j l
  induction j using WithBot.recBotCoe with
  | bot =>
    induction l using WithBot.recBotCoe with
    | bot =>
      have h := congrArg (fun p => onCol R q qi J (Algebra.lmul R (Col R q qi I) p))
        (isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := Unit) i k () ())
      simp only [map_add, map_smul, map_mul, lt_irrefl, if_true, if_false, zero_smul,
        add_zero] at h ⊢
      exact h
    | coe l =>
      rw [if_neg WithBot.bot_ne_coe, if_neg not_lt_bot, one_smul, zero_smul, add_zero]
      exact (colOp_mul_bot hq i k l).symm
  | coe j =>
    induction l using WithBot.recBotCoe with
    | bot =>
      rw [if_neg WithBot.coe_ne_bot, if_pos (WithBot.bot_lt_coe j), one_smul,
          colOp_mul_bot hq k i j,
        colOp_mul_bot hq i k j]
      rcases lt_trichotomy i k with h | rfl | h
      · simp only [h, h.ne, h.ne', h.not_gt, if_true, if_false, one_smul, zero_smul, add_zero]
      · simp only [lt_irrefl, if_true, if_false, zero_smul, add_zero]
        match_scalars
        grind
      · simp only [h, h.ne, h.ne', h.not_gt, if_true, if_false, one_smul, zero_smul, add_zero]
    | coe l =>
      simp only [WithBot.coe_inj, WithBot.coe_lt_coe]
      have h1 : IsQMat q qi fun (i a : I) => onCol R q qi J (opL R q qi hq i a) := fun i k j l => by
        simpa only [map_add, map_smul, map_mul] using
          congrArg (onCol R q qi J) (isQMat_opL hq i k j l)
      have h2 : IsQMat q qi fun (i : I) (j : J) => mulRest R q qi I J (X R q qi i j) :=
          fun i k j l => by
        simpa only [map_add, map_smul, map_mul] using
          congrArg (mulRest R q qi I J) (isQMat_X (R := R) (q := q) (qi := qi) i k j l)
      exact h1.mul h2 (fun _ _ _ _ => commute_onCol_mulRest _ _) i k j l

/-! ### The isomorphism -/

theorem colOp_colIncl (hq : q * qi = 1) (p : Col R q qi I) :
    lift (isQMat_colOp (J := J) hq) (colIncl R q qi I J p) =
      onCol R q qi J (Algebra.lmul R (Col R q qi I) p) := by
  have h : (lift (isQMat_colOp (J := J) hq)).comp (colIncl R q qi I J) =
      (onCol R q qi J).comp (Algebra.lmul R (Col R q qi I)) := by
    apply algHom_ext
    intro i _
    change lift _ (colIncl R q qi I J (cx R q qi i)) = _
    rw [colIncl_cx, lift_X]; rfl
  exact DFunLike.congr_fun h p

theorem colOp_restIncl (hq : q * qi = 1) (y : Alg R q qi I J) :
    lift (isQMat_colOp (J := J) hq) (restIncl R q qi I J y) (1 ⊗ₜ 1) = 1 ⊗ₜ y := by
  refine induction (R := R) (q := q) (qi := qi) (p := fun y =>
    lift (isQMat_colOp (J := J) hq) (restIncl R q qi I J y) (1 ⊗ₜ 1) = 1 ⊗ₜ y) ?_ ?_ ?_ ?_ y
  · beta_reduce; rw [map_one, map_one]; rfl
  · intro c a h
    rw [map_smul, map_smul, LinearMap.smul_apply, h, TensorProduct.tmul_smul]
  · intro a b h1 h2
    rw [map_add, map_add, LinearMap.add_apply, h1, h2, TensorProduct.tmul_add]
  · intro i j y h
    rw [map_mul, map_mul, Module.End.mul_apply, h, restIncl_X, lift_X, colOp_coe,
      LinearMap.sum_apply, Finset.sum_eq_single i]
    · rw [Module.End.mul_apply, mulRest_tmul, onCol_tmul, opL_one, if_pos rfl]
    · intro a _ ha
      rw [Module.End.mul_apply, mulRest_tmul, onCol_tmul, opL_one, if_neg ha.symm,
        TensorProduct.zero_tmul]
    · intro h; exact absurd (Finset.mem_univ i) h

variable (R q qi I J) in
/-- The product `P ⊗ O → Alg R q q⁻¹ I (WithBot J)`. -/
noncomputable def colMul : Col R q qi I ⊗[R] Alg R q qi I J →ₗ[R] Alg R q qi I (WithBot J) :=
  TensorProduct.lift ((LinearMap.mul R _).compl₁₂ (colIncl R q qi I J).toLinearMap
    (restIncl R q qi I J).toLinearMap)

omit [Fintype I] in
theorem colMul_tmul (p : Col R q qi I) (y : Alg R q qi I J) :
    colMul R q qi I J (p ⊗ₜ y) = colIncl R q qi I J p * restIncl R q qi I J y := rfl

theorem colMul_lift (hq : q * qi = 1) (a : Alg R q qi I (WithBot J)) :
    ∀ t, colMul R q qi I J (lift (isQMat_colOp (J := J) hq) a t) = a * colMul R q qi I J t := by
  refine induction (R := R) (q := q) (qi := qi) (p := fun a =>
    ∀ t, colMul R q qi I J (lift (isQMat_colOp (J := J) hq) a t) = a * colMul R q qi I J t)
    ?_ ?_ ?_ ?_ a
  · intro t; rw [map_one, one_mul]; rfl
  · intro c a h t; rw [map_smul, LinearMap.smul_apply, map_smul, h, smul_mul_assoc]
  · intro a b h1 h2 t; rw [map_add, LinearMap.add_apply, map_add, h1, h2, add_mul]
  · intro i j a h t
    rw [map_mul, Module.End.mul_apply, mul_assoc, ← h t, lift_X]
    generalize lift (isQMat_colOp (J := J) hq) a t = t
    induction t using TensorProduct.induction_on with
    | zero => simp only [map_zero, mul_zero]
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, mul_add]
    | tmul p y =>
      induction j using WithBot.recBotCoe with
      | bot =>
        rw [colOp_bot, onCol_tmul, colMul_tmul, colMul_tmul, ← mul_assoc, ← colIncl_cx, ← map_mul]
        rfl
      | coe j =>
        rw [colOp_coe, LinearMap.sum_apply, map_sum, colMul_tmul, ← mul_assoc, X_mul_col hq,
          Finset.sum_mul]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Module.End.mul_apply, mulRest_tmul, onCol_tmul, colMul_tmul, map_mul, restIncl_X,
          mul_assoc]

variable (R q qi I J) in
/-- **The first column splits off**: the product `P ⊗ O → Alg R q q⁻¹ I (WithBot J)` is an
isomorphism of modules. -/
noncomputable def colEquiv (hq : q * qi = 1) :
    Col R q qi I ⊗[R] Alg R q qi I J ≃ₗ[R] Alg R q qi I (WithBot J) :=
  LinearEquiv.ofLinear (colMul R q qi I J)
    ((LinearMap.applyₗ (1 ⊗ₜ 1)).comp (lift (isQMat_colOp (J := J) hq)).toLinearMap)
    (LinearMap.ext fun a => by
      change colMul R q qi I J (lift (isQMat_colOp (J := J) hq) a (1 ⊗ₜ 1)) = a
      rw [colMul_lift, colMul_tmul, map_one, map_one, mul_one, mul_one])
    (TensorProduct.ext' fun p y => by
      change lift (isQMat_colOp (J := J) hq) (colIncl R q qi I J p * restIncl R q qi I J y)
        (1 ⊗ₜ 1) = p ⊗ₜ y
      rw [map_mul, Module.End.mul_apply, colOp_restIncl, colOp_colIncl, onCol_tmul]
      change (p * 1) ⊗ₜ[R] y = _
      rw [mul_one])

theorem colEquiv_tmul (hq : q * qi = 1) (p : Col R q qi I) (y : Alg R q qi I J) :
    colEquiv R q qi I J hq (p ⊗ₜ y) = colIncl R q qi I J p * restIncl R q qi I J y := rfl

end QMat
