/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Lifts
import MathlibExt.GeneralizedWeylAlgebra
import QOU.LiftingDescent.UqSl2Bialgebra

/-!
# The normal form and the centre of `U_q(sl₂)` over a commutative ring

Let `R` be a commutative ring, `q ∈ Rˣ` and `c ∈ R`, and `U = Uq q c`, with `E F − F E = c (K − K⁻¹)`.

* `normalForm`: `U` is free over the commutative algebra `R[K^{±1}][F E]` on `…, F², F, 1, E, E², …`. There
  is no condition on `R`, `q` or `c`.
* `casimirOf q d = F E + d (q K + q⁻¹ K⁻¹)` is central if `c = d (q − q⁻¹)` (`casimirOf_mem_center`). For
  `d = c² = (q − q⁻¹)⁻²` it is the quantum Casimir element.
* `aeval_casimirOf_injective`: the Casimir element satisfies no polynomial equation over `R`.
* `center_eq_iff`: the centre is `R[casimirOf q d]` **if and only if** no `q^{2n} − 1`, `n ≥ 1`, is a zero
  divisor in `R`. If `a (q^{2n} − 1) = 0`, then `a Kⁿ` is central.
* `centerEquiv`: in that case the centre is the polynomial ring `R[X]`.

## References
- [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, §VI.4 (over a field)
-/

set_option autoImplicit false

namespace QOU.UqSl2

open Polynomial GWA
open LaurentPolynomial (T T_add T_zero)
open scoped LaurentPolynomial

noncomputable section

variable {R : Type*} [CommRing R]

/-- `Tᵐ ↦ uᵐ Tᵐ` on `R[T^{±1}]`. -/
def scaleHom (u : Rˣ) : R[T;T⁻¹] →ₐ[R] R[T;T⁻¹] :=
  AddMonoidAlgebra.lift R R[T;T⁻¹] ℤ
    { toFun := fun m => ((u ^ Multiplicative.toAdd m : Rˣ) : R) • T (Multiplicative.toAdd m)
      map_one' := by simp
      map_mul' := fun m n => by
        rw [toAdd_mul, T_add, zpow_add, Units.val_mul, smul_mul_smul_comm] }

theorem scaleHom_single (u : Rˣ) (m : ℤ) (a : R) :
    scaleHom u (AddMonoidAlgebra.single m a) = AddMonoidAlgebra.single m (((u ^ m : Rˣ) : R) * a) := by
  rw [scaleHom, AddMonoidAlgebra.lift_single]
  change a • ((u ^ m : Rˣ) : R) • (AddMonoidAlgebra.single m 1 : AddMonoidAlgebra R ℤ) = _
  rw [smul_smul, AddMonoidAlgebra.smul_single', mul_one, mul_comm]

theorem scaleHom_apply (u : Rˣ) (p : R[T;T⁻¹]) (m : ℤ) :
    (scaleHom u p).coeff m = ((u ^ m : Rˣ) : R) * p.coeff m := by
  induction p using AddMonoidAlgebra.induction_linear with
  | zero => rw [map_zero]; exact (mul_zero _).symm
  | add f g hf hg =>
    rw [map_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, Finsupp.add_apply,
      hf, hg, mul_add]
  | single n a =>
    rw [scaleHom_single, AddMonoidAlgebra.coeff_single, AddMonoidAlgebra.coeff_single]
    rcases eq_or_ne n m with rfl | h
    · rw [Finsupp.single_eq_same, Finsupp.single_eq_same]
    · rw [Finsupp.single_eq_of_ne h.symm, Finsupp.single_eq_of_ne h.symm, mul_zero]

theorem scaleHom_comp (u v : Rˣ) (h : u * v = 1) (p : R[T;T⁻¹]) : scaleHom u (scaleHom v p) = p :=
  AddMonoidAlgebra.ext <| Finsupp.ext fun m => by
    rw [scaleHom_apply, scaleHom_apply, ← mul_assoc, ← Units.val_mul, ← mul_zpow, h, one_zpow, Units.val_one,
      one_mul]

/-- `Tᵐ ↦ uᵐ Tᵐ` as an automorphism. -/
def scale (u : Rˣ) : R[T;T⁻¹] ≃ₐ[R] R[T;T⁻¹] :=
  AlgEquiv.ofAlgHom (scaleHom u) (scaleHom u⁻¹)
    (AlgHom.ext fun p => (AlgHom.comp_apply _ _ p).trans (scaleHom_comp _ _ (mul_inv_cancel u) p))
    (AlgHom.ext fun p => (AlgHom.comp_apply _ _ p).trans (scaleHom_comp _ _ (inv_mul_cancel u) p))

theorem scale_apply (u : Rˣ) (p : R[T;T⁻¹]) (m : ℤ) :
    (scale u p).coeff m = ((u ^ m : Rˣ) : R) * p.coeff m :=
  scaleHom_apply u p m

theorem scale_T (u : Rˣ) (m : ℤ) : scale u (T m) = ((u ^ m : Rˣ) : R) • T m := by
  change scaleHom u (AddMonoidAlgebra.single m 1) = _
  rw [scaleHom_single, ← AddMonoidAlgebra.smul_single']; rfl

variable (R) in
/-- `R[K^{±1}][X]`, where `X` stands for `F E`. -/
abbrev Cartan : Type _ := R[T;T⁻¹][X]

/-- The `AddCommGroup` on coefficient sequences, named so that `Module.End` on them finds its ring. -/
noncomputable instance : AddCommGroup (ℤ →₀ Cartan R) := Finsupp.instAddCommGroup

/-- A subalgebra that contains `K`, `K⁻¹` and `X` is everything. -/
theorem cartan_eq_top {S : Subalgebra R (Cartan R)} (h1 : (C (T 1) : Cartan R) ∈ S)
    (h2 : (C (T (-1)) : Cartan R) ∈ S) (h3 : (X : Cartan R) ∈ S) (x : Cartan R) : x ∈ S := by
  have hT : ∀ n : ℕ, (C (T (n : ℤ)) : Cartan R) ∈ S ∧ (C (T (-(n : ℤ))) : Cartan R) ∈ S := fun n => by
    induction n with
    | zero => simp only [Nat.cast_zero, neg_zero, T_zero, map_one]; exact ⟨S.one_mem, S.one_mem⟩
    | succ n ih =>
      constructor
      · rw [Nat.cast_succ, T_add, C_mul]; exact S.mul_mem ih.1 h1
      · rw [Nat.cast_succ, neg_add, T_add, C_mul]; exact S.mul_mem ih.2 h2
  have hC : ∀ p : R[T;T⁻¹], (C p : Cartan R) ∈ S := fun p => by
    induction p using LaurentPolynomial.induction_on' with
    | add p r hp hr => rw [C_add]; exact S.add_mem hp hr
    | C_mul_T n a =>
      have e : (LaurentPolynomial.C a * T n : R[T;T⁻¹]) = a • T n := (LaurentPolynomial.smul_eq_C_mul _ _).symm
      rw [e, ← smul_C]
      refine S.smul_mem ?_ a
      obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
      · exact (hT k).1
      · exact (hT k).2
  induction x using Polynomial.induction_on' with
  | add p r hp hr => exact S.add_mem hp hr
  | monomial n a => rw [← C_mul_X_pow_eq_monomial]; exact S.mul_mem (hC a) (S.pow_mem h3 n)

variable (q : Rˣ) (c : R)

/-- `K − K⁻¹` times `c`. -/
def gap : R[T;T⁻¹] := c • (T 1 - T (-1))

/-- The automorphism `x ↦ E x E⁻¹` of `R[K^{±1}][F E]`. -/
def sigma : Cartan R ≃ₐ[R] Cartan R :=
  (Polynomial.mapAlgEquiv (scale (q ^ 2)⁻¹)).trans ((algEquivAevalXAddC (gap c)).restrictScalars R)

theorem sigma_C (p : R[T;T⁻¹]) : sigma q c (C p) = C (scale (q ^ 2)⁻¹ p) := by
  simp [sigma]

theorem sigma_X : sigma q c X = X + C (gap c) := by
  simp [sigma]

theorem gap_scale : scale (q ^ 2)⁻¹ (T 1 : R[T;T⁻¹]) = q2i q • T 1 := by rw [scale_T, zpow_one]

theorem gap_scale_neg : scale (q ^ 2)⁻¹ (T (-1) : R[T;T⁻¹]) = q2 q • T (-1) := by
  rw [scale_T, zpow_neg, zpow_one, inv_inv]

theorem q2_smul_q2i {M : Type*} [AddCommMonoid M] [Module R M] (m : M) : q2 q • q2i q • m = m := by
  rw [smul_smul, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_smul]

theorem q2i_smul_q2 {M : Type*} [AddCommMonoid M] [Module R M] (m : M) : q2i q • q2 q • m = m := by
  rw [smul_smul, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_smul]

theorem uq_smul (m : Uq q c) : q2 q • q2i q • m = m := q2_smul_q2i q m

theorem uq_smul' (m : Uq q c) : q2i q • q2 q • m = m := q2i_smul_q2 q m

/-- `R[K^{±1}] → U`. -/
def cartanK : R[T;T⁻¹] →ₐ[R] Uq q c :=
  AddMonoidAlgebra.lift R (Uq q c) ℤ
    { toFun := fun m => (((⟨K q c, Kinv q c, K_Kinv q c, Kinv_K q c⟩ : (Uq q c)ˣ) ^ Multiplicative.toAdd m :
        (Uq q c)ˣ) : Uq q c)
      map_one' := by simp
      map_mul' := fun m n => by rw [toAdd_mul, zpow_add, Units.val_mul] }

theorem cartanK_T (m : ℤ) : cartanK q c (T m) =
    (((⟨K q c, Kinv q c, K_Kinv q c, Kinv_K q c⟩ : (Uq q c)ˣ) ^ m : (Uq q c)ˣ) : Uq q c) := by
  change cartanK q c (AddMonoidAlgebra.single m 1) = _
  rw [cartanK, AddMonoidAlgebra.lift_single, one_smul]; rfl

theorem cartanK_T_one : cartanK q c (T 1) = K q c := by rw [cartanK_T, zpow_one]

theorem cartanK_T_neg_one : cartanK q c (T (-1)) = Kinv q c := by
  rw [cartanK_T, zpow_neg, zpow_one]; rfl

theorem commute_K_FE : Commute (K q c) (F q c * E q c) := by
  change K q c * (F q c * E q c) = F q c * E q c * K q c
  rw [← mul_assoc, K_F, smul_mul_assoc, mul_assoc, K_E, mul_smul_comm, uq_smul', mul_assoc]

theorem commute_cartanK (p : R[T;T⁻¹]) : Commute (cartanK q c p) (F q c * E q c) := by
  induction p using LaurentPolynomial.induction_on' with
  | add p r hp hr => rw [map_add]; exact hp.add_left hr
  | C_mul_T n a =>
    have e : (LaurentPolynomial.C a * T n : R[T;T⁻¹]) = a • T n := (LaurentPolynomial.smul_eq_C_mul _ _).symm
    rw [e, map_smul, cartanK_T]
    exact Commute.smul_left (Commute.units_zpow_left (u := ⟨K q c, Kinv q c, K_Kinv q c, Kinv_K q c⟩)
      (commute_K_FE q c) n) a

/-- `R[K^{±1}][X] → U`, `X ↦ F E`. -/
def cartan : Cartan R →ₐ[R] Uq q c := eval₂AlgHom (cartanK q c) (F q c * E q c) (commute_cartanK q c)

theorem cartan_C (p : R[T;T⁻¹]) : cartan q c (C p) = cartanK q c p := eval₂_C _ _

theorem cartan_X : cartan q c X = F q c * E q c := eval₂_X _ _

theorem cartan_C_gap : cartan q c (C (gap c)) = c • (K q c - Kinv q c) := by
  rw [cartan_C, gap, map_smul, map_sub, cartanK_T_one, cartanK_T_neg_one]

theorem E_mul_K : E q c * K q c = q2i q • (K q c * E q c) := by rw [K_E, uq_smul']

theorem F_mul_K : F q c * K q c = q2 q • (K q c * F q c) := by rw [K_F, uq_smul]

theorem F_mul_Kinv : F q c * Kinv q c = q2i q • (Kinv q c * F q c) := by
  have h : Kinv q c * (K q c * F q c) * Kinv q c = Kinv q c * (q2i q • (F q c * K q c)) * Kinv q c := by
    rw [K_F]
  rw [← mul_assoc, Kinv_K, one_mul, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, K_Kinv, mul_one] at h
  exact h

/-- A relation `e x = σ(x) e` that holds for `K`, `K⁻¹` and `X` holds for all `x`. -/
theorem semiconj_all {A : Type*} [Ring A] [Algebra R A] (j : Cartan R →ₐ[R] A) (s : Cartan R →ₐ[R] Cartan R) (e : A)
    (h1 : e * j (C (T 1)) = j (s (C (T 1))) * e) (h2 : e * j (C (T (-1))) = j (s (C (T (-1)))) * e)
    (h3 : e * j X = j (s X) * e) (x : Cartan R) : e * j x = j (s x) * e := by
  let S : Subalgebra R (Cartan R) :=
    { carrier := {x | e * j x = j (s x) * e}
      mul_mem' := fun {x y} hx hy => by
        change e * j (x * y) = j (s (x * y)) * e
        rw [map_mul, ← mul_assoc, hx, mul_assoc, hy, map_mul, map_mul, mul_assoc]
      add_mem' := fun {x y} hx hy => by
        change e * j (x + y) = j (s (x + y)) * e
        rw [map_add, mul_add, hx, hy, map_add, map_add, add_mul]
      algebraMap_mem' := fun r => by
        change e * j (algebraMap R _ r) = j (s (algebraMap R _ r)) * e
        rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.commutes] }
  exact cartan_eq_top (S := S) h1 h2 h3 x

theorem sigma_symm_C (p : R[T;T⁻¹]) : (sigma q c).symm (C p) = C (scale (q ^ 2) p) := by
  rw [AlgEquiv.symm_apply_eq, sigma_C]
  exact congrArg C (scaleHom_comp _ _ (inv_mul_cancel _) p).symm

theorem sigma_symm_X : (sigma q c).symm X = X - C (scale (q ^ 2) (gap c)) := by
  rw [AlgEquiv.symm_apply_eq, map_sub, sigma_X, sigma_C]
  have : scale (q ^ 2)⁻¹ (scale (q ^ 2) (gap c)) = gap c := scaleHom_comp _ _ (inv_mul_cancel _) _
  rw [this, add_sub_cancel_right]

theorem scale_gap : scale (q ^ 2) (gap c) = c • (q2 q • T 1 - q2i q • T (-1)) := by
  rw [gap, map_smul, map_sub, scale_T, scale_T, zpow_one, zpow_neg, zpow_one]

/-- `U` satisfies the relations of a generalized Weyl algebra. -/
theorem relations : Relations (sigma q c) X (cartan q c) (E q c) (F q c) where
  e_mul := semiconj_all (cartan q c) (sigma q c).toAlgHom (E q c)
    (by
      change _ = cartan q c (sigma q c _) * _
      rw [sigma_C, cartan_C, cartan_C, gap_scale, map_smul, cartanK_T_one, smul_mul_assoc, E_mul_K])
    (by
      change _ = cartan q c (sigma q c _) * _
      rw [sigma_C, cartan_C, cartan_C, gap_scale_neg, map_smul, cartanK_T_neg_one, smul_mul_assoc, E_Kinv])
    (by
      change _ = cartan q c (sigma q c _) * _
      rw [sigma_X, map_add, cartan_X, cartan_C_gap, ← E_F, mul_assoc])
  f_mul := semiconj_all (cartan q c) (sigma q c).symm.toAlgHom (F q c)
    (by
      change _ = cartan q c ((sigma q c).symm _) * _
      rw [sigma_symm_C, cartan_C, cartan_C, scale_T, zpow_one, map_smul, cartanK_T_one, smul_mul_assoc, F_mul_K])
    (by
      change _ = cartan q c ((sigma q c).symm _) * _
      rw [sigma_symm_C, cartan_C, cartan_C, scale_T, zpow_neg, zpow_one, map_smul, cartanK_T_neg_one, smul_mul_assoc,
        F_mul_Kinv])
    (by
      change _ = cartan q c ((sigma q c).symm _) * _
      rw [sigma_symm_X, map_sub, cartan_X, cartan_C, scale_gap, map_smul, map_sub, map_smul, map_smul,
        cartanK_T_one, cartanK_T_neg_one, sub_mul, mul_assoc (F q c) (E q c), E_F, mul_add, smul_mul_assoc, sub_mul,
        smul_mul_assoc, smul_mul_assoc, ← F_mul_K, ← F_mul_Kinv, mul_smul_comm, mul_sub, add_sub_cancel_right])
  fe := (cartan_X q c).symm
  ef := by rw [sigma_X, map_add, cartan_X, cartan_C_gap, E_F]

/-- `U` acts on `⨁_{j ∈ ℤ} R[K^{±1}][X]`. -/
def cartanRep : Uq q c →ₐ[R] Module.End R (ℤ →₀ Cartan R) :=
  lift q c (up (sigma q c) X) (down (sigma q c) X) (mulD (C (T 1))) (mulD (C (T (-1))))
    (by rw [← map_mul, ← C_mul, ← T_add]; exact map_one _)
    (by rw [← map_mul, ← C_mul, ← T_add]; exact map_one _)
    (by rw [up_mulD, sigma_C, gap_scale, ← smul_C, map_smul, smul_mul_assoc]; exact (q2_smul_q2i (M := Module.End R (ℤ →₀ Cartan R)) q _).symm)
    (by rw [down_mulD, sigma_symm_C, scale_T, zpow_one, ← smul_C, map_smul, smul_mul_assoc]; exact (q2i_smul_q2 (M := Module.End R (ℤ →₀ Cartan R)) q _).symm)
    (by
      rw [up_down, down_up, sigma_X, map_add, gap, ← smul_C, map_smul, C_sub, map_sub])

theorem cartanRep_cartan (x : Cartan R) : cartanRep q c (cartan q c x) = mulD x := by
  refine cartan_eq_top (S := AlgHom.equalizer ((cartanRep q c).comp (cartan q c)) mulD) ?_ ?_ ?_ x
  · change cartanRep q c (cartan q c _) = _
    rw [cartan_C, cartanK_T_one, cartanRep, lift_K]
  · change cartanRep q c (cartan q c _) = _
    rw [cartan_C, cartanK_T_neg_one, cartanRep, lift_Kinv]
  · change cartanRep q c (cartan q c _) = _
    rw [cartan_X, map_mul, cartanRep, lift_F, lift_E, down_up]

theorem adjoin_eq_top : Algebra.adjoin R (Set.range (cartan q c) ∪ {E q c, F q c}) = ⊤ := by
  refine Algebra.eq_top_iff.2 fun z => ?_
  set S := Algebra.adjoin R (Set.range (cartan q c) ∪ {E q c, F q c})
  have hE : E q c ∈ S := Algebra.subset_adjoin (Or.inr (Or.inl rfl))
  have hF : F q c ∈ S := Algebra.subset_adjoin (Or.inr (Or.inr rfl))
  have hK : K q c ∈ S := Algebra.subset_adjoin (Or.inl ⟨C (T 1), by rw [cartan_C, cartanK_T_one]⟩)
  have hKi : Kinv q c ∈ S := Algebra.subset_adjoin (Or.inl ⟨C (T (-1)), by rw [cartan_C, cartanK_T_neg_one]⟩)
  let φ : Uq q c →ₐ[R] S := lift q c ⟨_, hE⟩ ⟨_, hF⟩ ⟨_, hK⟩ ⟨_, hKi⟩ (Subtype.ext (K_Kinv q c))
    (Subtype.ext (Kinv_K q c)) (Subtype.ext (K_E q c)) (Subtype.ext (K_F q c)) (Subtype.ext (E_F q c))
  have h : S.val.comp φ = AlgHom.id R _ := hom_ext q c
    (by change (φ (E q c)).1 = _; rw [lift_E]; rfl) (by change (φ (F q c)).1 = _; rw [lift_F]; rfl)
    (by change (φ (K q c)).1 = _; rw [lift_K]; rfl) (by change (φ (Kinv q c)).1 = _; rw [lift_Kinv]; rfl)
  have h2 : (φ z : Uq q c) = z := AlgHom.congr_fun h z
  exact h2 ▸ (φ z).2

/-- **The normal form.** `U_q(sl₂)` is free over `R[K^{±1}][F E]` on the powers of `E` and of `F`. -/
def normalForm : (ℤ →₀ Cartan R) ≃ₗ[R] Uq q c :=
  GWA.equiv (relations q c) (adjoin_eq_top q c) (lift_E ..) (lift_F ..) (cartanRep_cartan q c)

theorem normalForm_single (j : ℤ) (x : Cartan R) :
    normalForm q c (Finsupp.single j x) = cartan q c x * word (E q c) (F q c) j := sumWords_single _ _ _ j x

theorem cartan_injective : Function.Injective (cartan q c) := fun x y h => by
  refine Finsupp.single_injective (0 : ℤ) ((normalForm q c).injective ?_)
  rw [normalForm_single, normalForm_single, h]

/-- **The normal form, as a statement.** Every element of `U_q(sl₂)` is, in exactly one way, a finite
sum `∑ⱼ cartan(xⱼ) · wordⱼ`, with `xⱼ ∈ R[K^{±1}][F E]` and `wordⱼ` the `j`-th power of `E` (for
`j ≥ 0`) or of `F` (for `j < 0`). The linear equivalence is `normalForm`. -/
theorem normalForm_unique (u : Uq q c) :
    ∃! f : ℤ →₀ Cartan R, (f.sum fun j x => cartan q c x * word (E q c) (F q c) j) = u := by
  have key : ∀ f : ℤ →₀ Cartan R,
      normalForm q c f = f.sum fun j x => cartan q c x * word (E q c) (F q c) j := by
    intro f
    conv_lhs => rw [← f.sum_single]
    rw [map_finsupp_sum]
    simp only [normalForm_single]
  refine ⟨(normalForm q c).symm u, ?_, fun g hg => ?_⟩
  · exact (key _).symm.trans ((normalForm q c).apply_symm_apply u)
  · rw [← (key g).trans hg, LinearEquiv.symm_apply_apply]

/-! ## The Casimir element -/

variable (d : R)

/-- `F E + d (q K + q⁻¹ K⁻¹)`. For `d = (q − q⁻¹)⁻²` it is the quantum Casimir element. -/
def casimirOf : Uq q c := F q c * E q c + d • ((q : R) • K q c + ((q⁻¹ : Rˣ) : R) • Kinv q c)

/-- `d (q T + q⁻¹ T⁻¹)`. -/
def shift : R[T;T⁻¹] := d • ((q : R) • T 1 + ((q⁻¹ : Rˣ) : R) • T (-1))

theorem casimirOf_eq : casimirOf q c d = cartan q c (X + C (shift q d)) := by
  rw [map_add, cartan_X, cartan_C, shift, map_smul, map_add, map_smul, map_smul, cartanK_T_one, cartanK_T_neg_one,
    casimirOf]

/-- `X ↦ X + d (q K + q⁻¹ K⁻¹)`, the change from `F E` to the Casimir element. -/
def toCasimir : Cartan R ≃ₐ[R] Cartan R := (algEquivAevalXAddC (shift q d)).restrictScalars R

theorem toCasimir_C (p : R[T;T⁻¹]) : toCasimir q d (C p) = C p := by simp [toCasimir]

theorem toCasimir_X : toCasimir q d X = X + C (shift q d) := by simp [toCasimir]

variable {c d}

theorem gap_add_shift (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) :
    gap c + scale (q ^ 2)⁻¹ (shift q d) = shift q d := by
  have h1 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have e1 : (q : R) * q2i q = ((q⁻¹ : Rˣ) : R) := by
    change (q : R) * (((q ^ 2)⁻¹ : Rˣ) : R) = _
    rw [← Units.val_mul, pow_two, mul_inv, mul_inv_cancel_left]
  have e2 : ((q⁻¹ : Rˣ) : R) * q2 q = q := by
    change ((q⁻¹ : Rˣ) : R) * ((q ^ 2 : Rˣ) : R) = _
    rw [← Units.val_mul, pow_two, inv_mul_cancel_left]
  rw [shift, map_smul, map_add, map_smul, map_smul, gap_scale, gap_scale_neg, smul_smul, smul_smul, e1, e2, gap, hc,
    mul_smul, ← smul_add]
  congr 1
  module

/-- In terms of the Casimir element, conjugation by `E` acts on the coefficients alone. -/
theorem sigma_toCasimir (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) (x : Cartan R) :
    sigma q c (toCasimir q d x) = toCasimir q d (Polynomial.mapAlgEquiv (scale (q ^ 2)⁻¹) x) := by
  refine cartan_eq_top (S := AlgHom.equalizer ((sigma q c).toAlgHom.comp (toCasimir q d).toAlgHom)
    ((toCasimir q d).toAlgHom.comp (Polynomial.mapAlgEquiv (scale (q ^ 2)⁻¹)).toAlgHom)) ?_ ?_ ?_ x
  · change sigma q c (toCasimir q d _) = toCasimir q d (Polynomial.mapAlgEquiv _ _)
    rw [toCasimir_C, sigma_C, coe_mapAlgEquiv, map_C, ← toCasimir_C q d]; rfl
  · change sigma q c (toCasimir q d _) = toCasimir q d (Polynomial.mapAlgEquiv _ _)
    rw [toCasimir_C, sigma_C, coe_mapAlgEquiv, map_C, ← toCasimir_C q d]; rfl
  · change sigma q c (toCasimir q d _) = toCasimir q d (Polynomial.mapAlgEquiv _ _)
    rw [toCasimir_X, map_add, sigma_X, sigma_C, coe_mapAlgEquiv, map_X, toCasimir_X, add_assoc, ← C_add,
      gap_add_shift q hc]

/-- An element is central if it commutes with the generators. -/
theorem mem_center_of {z : Uq q c} (h1 : E q c * z = z * E q c) (h2 : F q c * z = z * F q c)
    (h3 : ∀ x, cartan q c x * z = z * cartan q c x) : z ∈ Subalgebra.center R (Uq q c) := by
  refine Subalgebra.mem_center_iff.2 fun w => ?_
  have hw : w ∈ Algebra.adjoin R (Set.range (cartan q c) ∪ {E q c, F q c}) :=
    adjoin_eq_top q c ▸ Algebra.mem_top
  induction hw using Algebra.adjoin_induction with
  | mem w hw =>
    rcases hw with ⟨x, rfl⟩ | rfl | rfl
    · exact h3 x
    · exact h1
    · exact h2
  | algebraMap r => exact Algebra.commutes r z
  | add x y _ _ hx hy => rw [add_mul, mul_add, hx, hy]
  | mul x y _ _ hx hy => rw [mul_assoc, hy, ← mul_assoc, hx, mul_assoc]

/-- An element of `R[K^{±1}][F E]` that is fixed by conjugation with `E` is central. -/
theorem cartan_mem_center {x : Cartan R} (hx : sigma q c x = x) : cartan q c x ∈ Subalgebra.center R (Uq q c) := by
  refine mem_center_of q ?_ ?_ fun y => ?_
  · rw [(relations q c).e_mul, hx]
  · rw [(relations q c).f_mul, (AlgEquiv.symm_apply_eq _).2 hx.symm]
  · rw [← map_mul, mul_comm, map_mul]

/-- **The Casimir element is central**, for every `q` and every `d` with `c = d (q − q⁻¹)`. -/
theorem casimirOf_mem_center (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) :
    casimirOf q c d ∈ Subalgebra.center R (Uq q c) := by
  rw [casimirOf_eq, ← toCasimir_X]
  refine cartan_mem_center q ?_
  rw [sigma_toCasimir q hc, coe_mapAlgEquiv, map_X]

theorem aeval_casimirOf (p : R[X]) :
    aeval (casimirOf q c d) p = cartan q c (toCasimir q d (p.map (algebraMap R R[T;T⁻¹]))) := by
  have : aeval (casimirOf q c d) = ((cartan q c).comp (toCasimir q d).toAlgHom).comp
      (Polynomial.mapAlgHom (Algebra.ofId R R[T;T⁻¹])) := by
    refine Polynomial.algHom_ext ?_
    rw [aeval_X]
    change _ = cartan q c (toCasimir q d (Polynomial.map _ X))
    rw [map_X, toCasimir_X, casimirOf_eq]
  rw [this]; rfl

/-- **The Casimir element satisfies no polynomial equation** over `R`. -/
theorem aeval_casimirOf_injective : Function.Injective (aeval (R := R) (casimirOf q c d)) := fun x y h => by
  rw [aeval_casimirOf, aeval_casimirOf] at h
  refine Polynomial.map_injective _ (fun a b hab => ?_) ((toCasimir q d).injective (cartan_injective q c h))
  have := congrArg (fun p : R[T;T⁻¹] => p.coeff 0) hab
  simpa [LaurentPolynomial.algebraMap_apply, LaurentPolynomial.C_apply] using this

/-! ## The centre -/

variable (c) in
/-- Multiplication from the right by `K`, in the normal form. -/
theorem normalForm_mul_K (v : ℤ →₀ Cartan R) : normalForm q c v * cartan q c (C (T 1)) =
    normalForm q c (v.sum fun j x => Finsupp.single j (C (T 1) * ((((q ^ 2)⁻¹ ^ j : Rˣ) : R) • x))) := by
  have hs : ∀ j : ℤ, (sigma q c ^ j) (C (T 1)) = (((q ^ 2)⁻¹ ^ j : Rˣ) : R) • (C (T 1) : Cartan R) := fun j => by
    have h1 : ∀ r : R, sigma q c (r • C (T 1)) = (r * q2i q) • (C (T 1) : Cartan R) := fun r => by
      rw [map_smul, sigma_C, gap_scale, ← smul_C, smul_smul]
    have h2 : (sigma q c)⁻¹ (C (T 1)) = q2 q • (C (T 1) : Cartan R) := by
      change (sigma q c).symm _ = _
      rw [sigma_symm_C, scale_T, zpow_one, ← smul_C]
    have h3 : ∀ r : R, (sigma q c)⁻¹ (r • C (T 1)) = (r * q2 q) • (C (T 1) : Cartan R) := fun r => by
      rw [map_smul, h2, smul_smul]
    induction j using Int.induction_on with
    | zero => rw [zpow_zero, zpow_zero, Units.val_one, one_smul]; rfl
    | succ n ih =>
      rw [zpow_add_one, zpow_add_one, Units.val_mul, ← h1, ← ih, ← AlgEquiv.mul_apply]
      exact DFunLike.congr_fun ((Commute.refl (sigma q c)).zpow_left n).eq _
    | pred n ih =>
      rw [zpow_sub_one, zpow_sub_one, inv_inv, Units.val_mul, ← h3, ← ih, ← AlgEquiv.mul_apply]
      exact DFunLike.congr_fun ((Commute.refl (sigma q c)).inv_right.zpow_left (-n)).eq _
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, zero_mul, Finsupp.sum_zero_index, map_zero]
  | add v w hv hw =>
    rw [map_add, add_mul, hv, hw, ← map_add]
    congr 1
    refine (Finsupp.sum_add_index' (fun j => ?_) fun j x y => ?_).symm
    · rw [smul_zero, mul_zero, Finsupp.single_zero]
    · rw [smul_add, mul_add, Finsupp.single_add]
  | single j x =>
    rw [Finsupp.sum_single_index (by rw [smul_zero, mul_zero, Finsupp.single_zero]), normalForm_single,
      normalForm_single, mul_assoc, word_mul (relations q c), ← mul_assoc, ← map_mul, hs, mul_smul_comm, mul_smul_comm,
      mul_comm x]

theorem cartan_mul_normalForm (x : Cartan R) (v : ℤ →₀ Cartan R) :
    cartan q c x * normalForm q c v = normalForm q c (mulD (R := R) x v) := (sumWords_mulD x v).symm

/-- No `q^{2n} − 1`, `n ≥ 1`, is a zero divisor. -/
def NonTorsion : Prop := ∀ n : ℕ, 0 < n → ∀ a : R, a * ((q : R) ^ (2 * n) - 1) = 0 → a = 0

variable {q}

theorem NonTorsion.eq_zero (hq : NonTorsion q) {m : ℤ} (hm : m ≠ 0) {a : R}
    (h : (((q ^ 2)⁻¹ ^ m : Rˣ) : R) * a = a) : a = 0 := by
  have key : ∀ n : ℕ, 0 < n → (((q ^ 2) ^ n : Rˣ) : R) * a = a → a = 0 := fun n hn h1 => hq n hn a (by
    rw [mul_sub, mul_one, mul_comm, pow_mul, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, h1, sub_self])
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · refine key n (by omega) ?_
    conv_lhs => rw [← h]
    rw [← mul_assoc, ← Units.val_mul, zpow_natCast, inv_pow, mul_inv_cancel, Units.val_one, one_mul]
  · refine key n (by omega) ?_
    rwa [zpow_neg, zpow_natCast, inv_pow, inv_inv] at h

theorem NonTorsion.eq_C (hq : NonTorsion q) {p : R[T;T⁻¹]} (h : scale (q ^ 2)⁻¹ p = p) :
    p = LaurentPolynomial.C (p.coeff 0) := by
  refine AddMonoidAlgebra.ext <| Finsupp.ext fun m => ?_
  rw [LaurentPolynomial.C_apply]
  split_ifs with hm
  · rw [← hm]
  · refine hq.eq_zero hm ?_
    exact (scale_apply _ p m).symm.trans (congrArg (fun p : R[T;T⁻¹] => p.coeff m) h)

/-- **The centre of `U_q(sl₂)`** consists of the polynomials in the Casimir element, if no `q^{2n} − 1` is a
zero divisor. -/
theorem center_eq (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) (hq : NonTorsion q) :
    Subalgebra.center R (Uq q c) = (aeval (R := R) (casimirOf q c d)).range := by
  refine le_antisymm (fun z hz => ?_) ?_
  · rw [Subalgebra.mem_center_iff] at hz
    obtain ⟨v, rfl⟩ := (normalForm q c).surjective z
    -- `z` commutes with `K`, so it has degree zero
    have h1 : ∀ j, j ≠ 0 → v j = 0 := fun j hj => by
      have h := hz (cartan q c (C (T 1)))
      rw [cartan_mul_normalForm, normalForm_mul_K] at h
      have h2 := DFunLike.congr_fun ((normalForm q c).injective h) j
      have h3 : (v.sum fun j x => Finsupp.single j (C (T 1) * ((((q ^ 2)⁻¹ ^ j : Rˣ) : R) • x))) j =
          C (T 1) * ((((q ^ 2)⁻¹ ^ j : Rˣ) : R) • v j) := by
        rw [Finsupp.sum_apply, Finsupp.sum, Finset.sum_eq_single j]
        · exact Finsupp.single_eq_same
        · intro i _ hi; exact Finsupp.single_eq_of_ne hi.symm
        · intro hi; rw [Finsupp.notMem_support_iff.1 hi, smul_zero, mul_zero, Finsupp.single_zero]; rfl
      rw [h3] at h2
      have h4 : v j = (((q ^ 2)⁻¹ ^ j : Rˣ) : R) • v j := by
        have h5 := congrArg (C (T (-1)) * ·) h2
        have h6 : (C (T (-1)) * C (T 1) : Cartan R) = 1 := by rw [← C_mul, ← T_add]; exact map_one _
        change C (T (-1)) * (C (T 1) * v j) = C (T (-1)) * _ at h5
        rwa [← mul_assoc, ← mul_assoc, h6, one_mul, one_mul] at h5
      refine Polynomial.ext fun n => AddMonoidAlgebra.ext <| Finsupp.ext fun m => hq.eq_zero hj ?_
      have h7 := congrArg (fun x : Cartan R => (x.coeff n).coeff m) h4
      refine Eq.trans ?_ h7.symm
      change _ = (((((q ^ 2)⁻¹ ^ j : Rˣ) : R) • v j).coeff n).coeff m
      rw [coeff_smul]; rfl
    have h2 : v = Finsupp.single 0 (v 0) := Finsupp.ext fun j => by
      rcases eq_or_ne j 0 with rfl | hj
      · exact Finsupp.single_eq_same.symm
      · rw [h1 j hj, Finsupp.single_eq_of_ne hj]
    have h3 : normalForm q c v = cartan q c (v 0) := by
      conv_lhs => rw [h2]
      rw [normalForm_single, word_zero, mul_one]
    -- and with `E`, so it is fixed by `σ`
    have h4 : sigma q c (v 0) = v 0 := by
      have h := hz (E q c)
      rw [h3, (relations q c).e_mul] at h
      have hE : word (E q c) (F q c) 1 = E q c := by rw [word_of_nonneg _ _ (by omega)]; exact pow_one _
      refine Finsupp.single_injective (1 : ℤ) ((normalForm q c).injective ?_)
      rw [normalForm_single, normalForm_single, hE, h]
    obtain ⟨x, hx⟩ := (toCasimir q d).surjective (v 0)
    rw [← hx, sigma_toCasimir q hc] at h4
    have h5 := (toCasimir q d).injective h4
    obtain ⟨p, hp⟩ : ∃ p : R[X], p.map (algebraMap R R[T;T⁻¹]) = x := by
      refine (Polynomial.mem_lifts _).1 ((Polynomial.lifts_iff_coeff_lifts _).2 fun n => ?_)
      have h6 := congrArg (fun x : Cartan R => x.coeff n) h5
      rw [coe_mapAlgEquiv] at h6
      exact ⟨(x.coeff n).coeff 0, (hq.eq_C ((coeff_map _ _).symm.trans h6)).symm⟩
    exact ⟨p, by change aeval _ p = _; rw [h3, ← hx, ← hp, aeval_casimirOf]⟩
  · rintro _ ⟨p, rfl⟩
    change aeval _ p ∈ _
    induction p using Polynomial.induction_on' with
    | add p r hp hr => rw [map_add]; exact add_mem hp hr
    | monomial n a =>
      rw [aeval_monomial]
      exact mul_mem (Subalgebra.algebraMap_mem _ a) (pow_mem (casimirOf_mem_center q hc) n)

/-- **The centre is generated by the Casimir element if and only if** no `q^{2n} − 1`, `n ≥ 1`, is a zero
divisor in `R`. -/
theorem center_eq_iff (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) :
    Subalgebra.center R (Uq q c) = (aeval (R := R) (casimirOf q c d)).range ↔ NonTorsion q := by
  refine ⟨fun h n hn a ha => ?_, center_eq hc⟩
  have h1 : ((((q ^ 2)⁻¹ ^ (n : ℤ) : Rˣ)) : R) * a = a := by
    have h2 : (((q ^ 2) ^ n : Rˣ) : R) * a = a := by
      rw [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, ← pow_mul]
      linear_combination ha
    conv_lhs => rw [← h2]
    rw [← mul_assoc, ← Units.val_mul, zpow_natCast, inv_pow, inv_mul_cancel, Units.val_one, one_mul]
  -- `a Kⁿ` is central
  have h2 : cartan q c (C (a • T (n : ℤ))) ∈ Subalgebra.center R (Uq q c) := by
    refine cartan_mem_center q ?_
    rw [sigma_C, map_smul, scale_T, smul_smul, mul_comm a, h1]
  rw [h] at h2
  obtain ⟨p, hp⟩ := h2
  change aeval _ p = _ at hp
  rw [aeval_casimirOf] at hp
  have h3 := cartan_injective q c hp
  rw [← toCasimir_C q d] at h3
  have h4 := congrArg (fun x : Cartan R => (x.coeff 0).coeff (n : ℤ)) ((toCasimir q d).injective h3)
  simp only [coeff_map, coeff_C_zero] at h4
  have h5 : (a • T (n : ℤ) : R[T;T⁻¹]).coeff (n : ℤ) = a := by
    rw [AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, LaurentPolynomial.T_apply, if_pos rfl, smul_eq_mul, mul_one]
  rw [h5, LaurentPolynomial.algebraMap_apply] at h4
  refine h4.symm.trans ?_
  change (LaurentPolynomial.C (p.coeff 0) : R[T;T⁻¹]).coeff (n : ℤ) = 0
  rw [LaurentPolynomial.C_apply, if_neg (by omega)]

/-- **The centre is the polynomial ring** in the Casimir element. -/
def centerEquiv (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) (hq : NonTorsion q) :
    R[X] ≃ₐ[R] Subalgebra.center R (Uq q c) :=
  (AlgEquiv.ofInjective _ (aeval_casimirOf_injective q)).trans (Subalgebra.equivOfEq _ _ (center_eq hc hq).symm)

/-- **The central elements of the form `F E + φ(K)`** are the shifts of the Casimir element by a scalar. -/
theorem casimirType_mem_center_iff (hc : c = d * (q - ((q⁻¹ : Rˣ) : R))) (hq : NonTorsion q) (φ : R[T;T⁻¹]) :
    F q c * E q c + cartanK q c φ ∈ Subalgebra.center R (Uq q c) ↔
      ∃ r : R, F q c * E q c + cartanK q c φ = casimirOf q c d + algebraMap R _ r := by
  constructor
  · intro h
    have h1 : cartanK q c (φ - shift q d) ∈ Subalgebra.center R (Uq q c) := by
      have h2 := sub_mem h (casimirOf_mem_center q hc)
      rwa [casimirOf_eq, map_add, cartan_X, cartan_C, add_sub_add_left_eq_sub, ← map_sub] at h2
    have h3 : scale (q ^ 2)⁻¹ (φ - shift q d) = φ - shift q d := by
      have h4 := Subalgebra.mem_center_iff.1 h1 (E q c)
      rw [← cartan_C, (relations q c).e_mul, sigma_C] at h4
      have hE : word (E q c) (F q c) 1 = E q c := by rw [word_of_nonneg _ _ (by omega)]; exact pow_one _
      refine Polynomial.C_injective (Finsupp.single_injective (1 : ℤ) ((normalForm q c).injective ?_))
      rw [normalForm_single, normalForm_single, hE, h4]
    refine ⟨(φ - shift q d).coeff 0, ?_⟩
    have h5 : cartanK q c φ = cartanK q c (shift q d) + algebraMap R _ ((φ - shift q d).coeff 0) := by
      rw [← sub_eq_iff_eq_add', ← map_sub]
      conv_lhs => rw [hq.eq_C h3]
      exact (cartanK q c).commutes _
    rw [h5, casimirOf_eq, map_add, cartan_X, cartan_C, add_assoc]
  · rintro ⟨r, hr⟩
    rw [hr]
    exact add_mem (casimirOf_mem_center q hc) (Subalgebra.algebraMap_mem _ r)

end

end QOU.UqSl2
