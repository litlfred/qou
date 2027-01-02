import MathlibExt.QMat.GlOperators
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# The row operators and the weights

* `isWt_rowOp`: the operators of `GlOperators.lean` satisfy the relations with `K_i` and `D_i`.
* `genOnL`, `genOnR`: the generators on the two factors of `O ⊗ O`.
* `rowOp_mul'`: the product rule of an operator is its coproduct.
* `Carries W V`: the operator `W` acts on products as `V` acts on `O ⊗ O`.
* `Carries.eq_zero`: `W = 0` if `V = W ⊗ P + Q ⊗ W` and `W` vanishes at `1` and at the entries.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 5.4.
-/

set_option autoImplicit false

namespace QMat

open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R} {I J : Type*} [LinearOrder I] [LinearOrder J]

/-- An operator with a skew product rule scales with an algebra map if it does so on the entries. -/
theorem weight_of_X (φ : Alg R q qi I J →ₐ[R] Alg R q qi I J) {T P Q :
    Module.End R (Alg R q qi I J)}
    (hT : ∀ x y, T (x * y) = T x * P y + Q x * T y) (h1 : T 1 = 0)
    (hP : ∀ x, φ (P x) = P (φ x)) (hQ : ∀ x, φ (Q x) = Q (φ x)) (w : R)
    (hX : ∀ i j, φ (T (X R q qi i j)) = w • T (φ (X R q qi i j))) :
    φ.toLinearMap * T = w • (T * φ.toLinearMap) := by
  refine sub_eq_zero.1 (eq_zero_of_skew (φ.toLinearMap * P) (φ.toLinearMap * Q) (fun x y => ?_) ?_
    fun i j => sub_eq_zero.2 (hX i j))
  · change φ (T (x * y)) - w • T (φ (x * y)) = (φ (T x) - w • T (φ x)) * φ (P y) +
      φ (Q x) * (φ (T y) - w • T (φ y))
    rw [hT, map_mul, hT, map_add, map_mul, map_mul, hP, hQ]
    simp only [sub_mul, mul_sub, smul_add, smul_mul_assoc, mul_smul_comm]
    abel
  · change φ (T 1) - w • T (φ 1) = 0
    rw [map_one φ, h1, map_zero, smul_zero, sub_zero]

/-- The same for a derivation. -/
theorem deriv_of_X {D T P Q : Module.End R (Alg R q qi I J)}
    (hD : ∀ x y, D (x * y) = D x * y + x * D y) (hD1 : D 1 = 0)
    (hT : ∀ x y, T (x * y) = T x * P y + Q x * T y) (h1 : T 1 = 0)
    (hP : ∀ x, D (P x) = P (D x)) (hQ : ∀ x, D (Q x) = Q (D x)) (w : R)
    (hX : ∀ i j, D (T (X R q qi i j)) = T (D (X R q qi i j)) + w • T (X R q qi i j)) :
    D * T = T * D + w • T := by
  refine sub_eq_zero.1 (eq_zero_of_skew P Q (fun x y => ?_) ?_ fun i j => sub_eq_zero.2 (hX i j))
  · change D (T (x * y)) - (T (D (x * y)) + w • T (x * y)) = (D (T x) - (T (D x) + w • T x)) * P y +
      Q x * (D (T y) - (T (D y) + w • T y))
    rw [hT, hD, map_add, map_add, hD, hD, hT, hT, hP, hQ]
    simp only [sub_mul, mul_sub, add_mul, mul_add, smul_add, smul_mul_assoc, mul_smul_comm]
    abel
  · change D (T 1) - (T (D 1) + w • T 1) = 0
    rw [h1, hD1, map_zero, map_zero, smul_zero, add_zero, sub_zero]

theorem scale_comm (s t : I → R) (x : Alg R q qi I J) :
    scale J s (scale J t x) = scale J t (scale J s x) := by
  rw [scale_scale, scale_scale]
  exact congrArg (fun s => scale J s x) (funext fun i => mul_comm _ _)

/-- A derivation that scales the entries commutes with `scale`. -/
theorem d_scale (hq : q * qi = 1) (c : I) (s : I → R) (x : Alg R q qi I J) :
    rowOp R J hq (.d c) (scale J s x) = scale J s (rowOp R J hq (.d c) x) := by
  have h := weight_of_X (scale J s) (T := rowOp R J hq (.d c)) (P := LinearMap.id)
    (Q := LinearMap.id) (rowOp_d_mul hq c) (rowOp_one hq (.d c)) (fun _ => rfl) (fun _ => rfl) 1
    fun i j => by
      rw [one_smul, scale_X, map_smul, rowOp_d_X]
      split_ifs
      · exact scale_X _ _ _
      · rw [map_zero, smul_zero]
  rw [one_smul] at h
  exact (LinearMap.congr_fun h x).symm

theorem isWt_rowOp (hq : q * qi = 1) : IsWt q qi (rowOp (I := I) R J hq) where
  kk' c := LinearMap.ext fun x => by
    refine (scale_scale _ _ x).trans (Eq.trans ?_ (scale_one x))
    refine congrArg (fun s => scale J s x) (funext fun i => ?_)
    split_ifs
    exacts [hq, one_mul 1]
  k'k c := LinearMap.ext fun x => by
    refine (scale_scale _ _ x).trans (Eq.trans ?_ (scale_one x))
    refine congrArg (fun s => scale J s x) (funext fun i => ?_)
    split_ifs
    exacts [(mul_comm _ _).trans hq, one_mul 1]
  kk c c' := LinearMap.ext fun x => scale_comm _ _ x
  kd c c' := LinearMap.ext fun x => (d_scale hq c' _ x).symm
  dd c c' := by
    have h := deriv_of_X (rowOp_d_mul (J := J) hq c) (rowOp_one hq (.d c)) (P := LinearMap.id)
      (Q := LinearMap.id) (rowOp_d_mul hq c') (rowOp_one hq (.d c')) (fun _ => rfl) (fun _ => rfl)
      0 fun i j => by
        simp only [rowOp_d_X, zero_smul, add_zero]
        by_cases h1 : i = c <;> by_cases h2 : i = c'
        · rw [if_pos h1, if_pos h2, rowOp_d_X, rowOp_d_X, if_pos h1, if_pos h2]
        · rw [if_neg h2, if_pos h1, map_zero, rowOp_d_X, if_neg h2]
        · rw [if_pos h2, if_neg h1, map_zero, rowOp_d_X, if_neg h1]
        · rw [if_neg h2, if_neg h1, map_zero, map_zero]
    rwa [zero_smul, add_zero] at h
  ke c a := by
    have hs := gH_rowOp (J := J) hq a
    refine weight_of_X (scale J _) (P := gH (rowOp R J hq) a) (Q := LinearMap.id)
      (rowOp_e_mul hq a) (rowOp_one hq (.e a)) (fun x => ?_) (fun _ => rfl) _ fun i j => ?_
    · rw [hs]; exact scale_comm _ _ x
    · have h := a.2.1.ne'
      rw [scale_X, map_smul, rowOp_e_X, wt]
      by_cases hi : i = a.1.2
      · rw [if_pos hi, scale_X, smul_smul]
        congr 1
        by_cases h1 : c = a.1.1
        · simp [h1, hi, h]
        · by_cases h2 : c = a.1.2
          · simp [h2, hi, h, h.symm, mul_comm qi, hq]
          · simp [h1, h2, hi, Ne.symm h1, Ne.symm h2]
      · rw [if_neg hi, map_zero, smul_zero, smul_zero]
  kf c a := by
    have hs := gH'_rowOp (J := J) hq a
    refine weight_of_X (scale J _) (P := LinearMap.id) (Q := gH' (rowOp R J hq) a)
      (rowOp_f_mul hq a) (rowOp_one hq (.f a)) (fun _ => rfl) (fun x => ?_) _ fun i j => ?_
    · rw [hs]; exact scale_comm _ _ x
    · have h := a.2.1.ne'
      rw [scale_X, map_smul, rowOp_f_X, wt]
      by_cases hi : i = a.1.1
      · rw [if_pos hi, scale_X, smul_smul]
        congr 1
        by_cases h1 : c = a.1.1
        · simp [h1, hi, h, mul_comm qi, hq]
        · by_cases h2 : c = a.1.2
          · simp [h2, hi, h, h.symm]
          · simp [h1, h2, hi, Ne.symm h1, Ne.symm h2]
      · rw [if_neg hi, map_zero, smul_zero, smul_zero]
  de c a := by
    have hs := gH_rowOp (J := J) hq a
    refine deriv_of_X (rowOp_d_mul hq c) (rowOp_one hq (.d c)) (P := gH (rowOp R J hq) a)
      (Q := LinearMap.id) (rowOp_e_mul hq a) (rowOp_one hq (.e a)) (fun x => ?_) (fun _ => rfl) _
      fun i j => ?_
    · rw [hs]; exact d_scale hq c _ x
    · have h := a.2.1.ne'
      rw [rowOp_e_X, rowOp_d_X, dw]
      by_cases hi : i = a.1.2
      · by_cases h1 : c = a.1.1
        · simp [h1, hi, h, rowOp_d_X]
        · by_cases h2 : c = a.1.2
          · simp [h2, hi, h, h.symm, rowOp_d_X, rowOp_e_X]
          · simp [h1, h2, hi, Ne.symm h1, Ne.symm h2, rowOp_d_X]
      · by_cases h3 : i = c <;> simp [hi, h3, rowOp_e_X]
        simp [← h3, hi]
  df c a := by
    have hs := gH'_rowOp (J := J) hq a
    rw [sub_eq_add_neg, ← neg_smul]
    refine deriv_of_X (rowOp_d_mul hq c) (rowOp_one hq (.d c)) (P := LinearMap.id)
      (Q := gH' (rowOp R J hq) a) (rowOp_f_mul hq a) (rowOp_one hq (.f a)) (fun _ => rfl)
      (fun x => ?_) _ fun i j => ?_
    · rw [hs]; exact d_scale hq c _ x
    · have h := a.2.1.ne'
      rw [rowOp_f_X, rowOp_d_X, dw]
      by_cases hi : i = a.1.1
      · by_cases h1 : c = a.1.1
        · simp [h1, hi, h, rowOp_d_X, rowOp_f_X]
        · by_cases h2 : c = a.1.2
          · simp [h2, hi, h, h.symm, rowOp_d_X]
          · simp [h1, h2, hi, Ne.symm h1, Ne.symm h2, rowOp_d_X]
      · by_cases h3 : i = c <;> simp [hi, h3, rowOp_f_X]
        simp [← h3, hi]

/-! ### The other relations -/

section Product

variable (hq : q * qi = 1)

/-- An operator on the first factor of `O ⊗ O`. -/
noncomputable def onL : Module.End R (Alg R q qi I J) →ₐ[R]
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) := Module.End.rTensorAlgHom R _ _

/-- An operator on the second factor of `O ⊗ O`. -/
noncomputable def onR : Module.End R (Alg R q qi I J) →ₐ[R]
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) := Module.End.lTensorAlgHom R _ _

theorem onL_sub (V W : Module.End R (Alg R q qi I J)) : onL (V - W) = onL V - onL W :=
  map_sub (onL (R := R) (q := q) (qi := qi) (I := I) (J := J)).toLinearMap V W

theorem onR_sub (V W : Module.End R (Alg R q qi I J)) : onR (V - W) = onR V - onR W :=
  map_sub (onR (R := R) (q := q) (qi := qi) (I := I) (J := J)).toLinearMap V W

theorem onL_serre (V W : Module.End R (Alg R q qi I J)) :
    onL (serre q qi V W) = serre q qi (onL V) (onL W) := by
  simp only [serre, map_add, onL_sub, map_smul, map_mul]

theorem onR_serre (V W : Module.End R (Alg R q qi I J)) :
    onR (serre q qi V W) = serre q qi (onR V) (onR W) := by
  simp only [serre, map_add, onR_sub, map_smul, map_mul]

variable (I J) in
/-- The generators on the first factor of `O ⊗ O`. -/
noncomputable def genOnL (hq : q * qi = 1) (x : GlGen I) :
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) :=
  onL (rowOp R J hq x)

variable (I J) in
/-- The generators on the second factor of `O ⊗ O`. -/
noncomputable def genOnR (hq : q * qi = 1) (x : GlGen I) :
    Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J) :=
  onR (rowOp R J hq x)

theorem genOnR_mul_genOnL (x y : GlGen I) : genOnR I J hq y * genOnL I J hq x = genOnL I J hq x *
    genOnR I J hq y :=
  TensorProduct.ext' fun _ _ => rfl

/-- **The product `O ⊗ O → O` carries the coproduct of a generator to the generator.** -/
theorem rowOp_mul' (x : GlGen I) (t : Alg R q qi I J ⊗[R] Alg R q qi I J) :
    rowOp R J hq x (LinearMap.mul' R _ t) =
      LinearMap.mul' R _ (cop (genOnL I J hq) (genOnR I J hq) x t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add t u ht hu => rw [map_add, map_add, ht, hu, map_add, map_add]
  | tmul u v =>
    rw [LinearMap.mul'_apply]
    cases x with
    | k c => exact rowOp_k_mul hq c u v
    | k' c => exact rowOp_k'_mul hq c u v
    | d c => exact rowOp_d_mul hq c u v
    | e a => exact rowOp_e_mul hq a u v
    | f a => exact rowOp_f_mul hq a u v

/-- The product carries `V` to `W`. -/
def Carries (W : Module.End R (Alg R q qi I J))
    (V : Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J)) : Prop :=
  ∀ t, W (LinearMap.mul' R _ t) = LinearMap.mul' R _ (V t)

namespace Carries

variable {W W' : Module.End R (Alg R q qi I J)}
  {V V' : Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J)}

theorem mul (h : Carries W V) (h' : Carries W' V') : Carries (W * W') (V * V') := fun t => by
  rw [Module.End.mul_apply, h', h, Module.End.mul_apply]

theorem add (h : Carries W V) (h' : Carries W' V') : Carries (W + W') (V + V') := fun t => by
  rw [LinearMap.add_apply, h, h', LinearMap.add_apply, map_add]

theorem sub (h : Carries W V) (h' : Carries W' V') : Carries (W - W') (V - V') := fun t => by
  rw [LinearMap.sub_apply, h, h', LinearMap.sub_apply, map_sub]

theorem smul (c : R) (h : Carries W V) : Carries (c • W) (c • V) := fun t => by
  rw [LinearMap.smul_apply, h, LinearMap.smul_apply, map_smul]

theorem serre (h : Carries W V) (h' : Carries W' V') :
    Carries (QMat.serre q qi W W') (QMat.serre q qi V V') :=
  (((h.mul h).mul h').sub (((h.mul h').mul h).smul _)).add ((h'.mul h).mul h)

/-- If `W` is carried by `W ⊗ P + Q ⊗ W` and vanishes at `1` and at the entries, it is `0`. -/
theorem eq_zero (P Q : Module.End R (Alg R q qi I J))
    (h : Carries W (onL W * onR P + onL Q * onR W)) (h1 : W 1 = 0)
    (hX : ∀ i j, W (X R q qi i j) = 0) : W = 0 :=
  eq_zero_of_skew P Q (fun x y => by
    have h2 := h (x ⊗ₜ y)
    have h3 : (onL W * onR P + onL Q * onR W) (x ⊗ₜ[R] y) = W x ⊗ₜ P y + Q x ⊗ₜ W y := rfl
    rwa [h3, map_add, LinearMap.mul'_apply, LinearMap.mul'_apply, LinearMap.mul'_apply] at h2)
    h1 hX

end Carries

theorem isWt_genOnL : IsWt q qi (genOnL I J hq) :=
  IsWt.map (A := Module.End R (Alg R q qi I J))
    (B := Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J)) (isWt_rowOp hq)
    onL

theorem gH_genOnR (a : Adj I) : gH (genOnR I J hq) a = onR (gH (rowOp R J hq) a) :=
  (map_mul onR _ _).symm

theorem gH'_genOnL (a : Adj I) : gH' (genOnL I J hq) a = onL (gH' (rowOp R J hq) a) :=
  (map_mul onL _ _).symm

theorem isWt_genOnR : IsWt q qi (genOnR I J hq) :=
  IsWt.map (A := Module.End R (Alg R q qi I J))
    (B := Module.End R (Alg R q qi I J ⊗[R] Alg R q qi I J)) (isWt_rowOp hq)
    onR

end Product

end QMat
