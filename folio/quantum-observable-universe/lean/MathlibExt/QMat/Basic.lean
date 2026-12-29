import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Functions on quantum matrices

Let `q q⁻¹ = 1` in a commutative ring `R`, and let `I`, `J` be linearly ordered finite sets.
`Alg R q qi I J` is the `R`-algebra on `X_ij`, `i ∈ I`, `j ∈ J`, with the relations of functions on
quantum `I × J` matrices:

* `X_ij X_kl = X_kl X_ij` for `i < k`, `l < j`;
* `X_ij X_kl = q⁻¹ X_kl X_ij` for `i < k`, `j = l`, and for `i = k`, `j < l`;
* `X_ij X_kl = X_kl X_ij − (q − q⁻¹) X_kj X_il` for `i < k`, `j < l`.

`IsQMat` writes all of them as one relation, the matrix entries of `R X₁ X₂ = X₂ X₁ R` for the
`R`-matrix of the vector representation (`isQMat_iff`). In this form the entrywise product of two
commuting quantum matrices is visibly a quantum matrix (`IsQMat.mul`).

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §5.
-/

set_option autoImplicit false

namespace QMat

open Finset

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q qi : R}
  {I J L : Type*} [LinearOrder I] [LinearOrder J] [LinearOrder L]

/-- The relations of a quantum matrix, as the entries of `R X₁ X₂ = X₂ X₁ R`. -/
def IsQMat (q qi : R) (Y : I → J → A) : Prop := ∀ i k j l,
  (if i = k then q else 1) • (Y i j * Y k l) + (if i < k then q - qi else 0) • (Y k j * Y i l) =
    (if j = l then q else 1) • (Y k l * Y i j) + (if l < j then q - qi else 0) • (Y k j * Y i l)

/-- The relations, one by one. -/
theorem isQMat_iff (hq : q * qi = 1) {Y : I → J → A} : IsQMat q qi Y ↔
    (∀ i k j l, i < k → l < j → Y i j * Y k l = Y k l * Y i j) ∧
    (∀ i k j, i < k → Y i j * Y k j = qi • (Y k j * Y i j)) ∧
    (∀ i j l, j < l → Y i j * Y i l = qi • (Y i l * Y i j)) ∧
    ∀ i k j l, i < k → j < l → Y i j * Y k l = Y k l * Y i j - (q - qi) • (Y k j * Y i l) := by
  have e : ∀ {x y : A}, q • x = y → x = qi • y := fun {x y} h => by
    rw [← h, smul_smul, mul_comm, hq, one_smul]
  constructor
  · intro h
    refine ⟨fun i k j l h1 h2 => ?_, fun i k j h1 => ?_, fun i j l h1 => ?_, fun i k j l h1 h2 =>
        ?_⟩
    · have := h i k j l
      simpa only [h1, h2, h1.ne, h2.ne', if_true, if_false, one_smul, add_left_inj] using this
    · have := h i k j j
      simp only [h1, h1.ne, lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero] at this
      rw [eq_sub_of_add_eq this]; module
    · have := h i i j l
      simp only [h1.ne, h1.not_gt, lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero]
        at this
      exact e this
    · have := h i k j l
      simp only [h1, h1.ne, h2.ne, h2.not_gt, if_true, if_false, one_smul, zero_smul, add_zero]
        at this
      exact eq_sub_of_add_eq this
  · rintro ⟨h1, h2, h3, h4⟩ i k j l
    rcases lt_trichotomy i k with a | rfl | a <;> rcases lt_trichotomy j l with b | rfl | b
    · simp only [a, a.ne, b.ne, b.not_gt, if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h4 _ _ _ _ a b, sub_add_cancel]
    · simp only [a, a.ne, lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h2 _ _ _ a]; module
    · simp only [a, a.ne, b, b.ne', if_true, if_false, one_smul]
      rw [h1 _ _ _ _ a b]
    · simp only [b.ne, b.not_gt, lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h3 _ _ _ b, smul_smul, hq, one_smul]
    · simp only [lt_irrefl, if_true, if_false, zero_smul]
    · simp only [b, b.ne', lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h3 _ _ _ b]; module
    · simp only [a.ne', a.not_gt, b.ne, b.not_gt, if_false, one_smul, zero_smul, add_zero]
      rw [h1 _ _ _ _ a b]
    · simp only [a.ne', a.not_gt, lt_irrefl, if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h2 _ _ _ a, smul_smul, hq, one_smul]
    · simp only [a.ne', a.not_gt, b, b.ne', if_true, if_false, one_smul, zero_smul, add_zero]
      rw [h4 _ _ _ _ a b, h1 _ _ _ _ a b, sub_add_cancel]

/-- **The transpose of a quantum matrix is one.** -/
theorem IsQMat.transpose (hq : q * qi = 1) {Y : I → J → A} (h : IsQMat q qi Y) :
    IsQMat q qi fun j i => Y i j := by
  obtain ⟨h1, h2, h3, h4⟩ := (isQMat_iff hq).1 h
  refine (isQMat_iff hq).2 ⟨fun i k j l a b => (h1 _ _ _ _ b a).symm, fun i k j a => h3 _ _ _ a,
    fun i j l a => h2 _ _ _ a, fun i k j l a b => ?_⟩
  rw [h4 _ _ _ _ b a, h1 _ _ _ _ b a]

/-- **The product of two quantum matrices with commuting entries is one.** -/
theorem IsQMat.mul [Fintype L] {Y : I → L → A} {Z : L → J → A} (hY : IsQMat q qi Y)
    (hZ : IsQMat q qi Z) (hc : ∀ i a b j, Commute (Y i a) (Z b j)) :
    IsQMat q qi fun i j => ∑ a, Y i a * Z a j := by
  intro i k j l
  have e : ∀ i k j l, (∑ a, Y i a * Z a j) * (∑ b, Y k b * Z b l) =
      ∑ a, ∑ b, Y i a * Y k b * (Z a j * Z b l) := fun i k j l => by
    rw [sum_mul_sum]
    exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by
      rw [mul_assoc, ← mul_assoc (Z a j), ← (hc k b a j).eq, mul_assoc, ← mul_assoc]
  have e' : ∀ i k j l, (∑ a, Y k a * Z a l) * (∑ b, Y i b * Z b j) =
      ∑ a, ∑ b, Y k b * Y i a * (Z b l * Z a j) := fun i k j l => by rw [e, sum_comm]
  beta_reduce
  rw [e, e, e', smul_sum, smul_sum, smul_sum, smul_sum]
  simp only [smul_sum, ← sum_add_distrib]
  have h1 : ∀ a b, (if i = k then q else 1) • (Y i a * Y k b * (Z a j * Z b l)) +
      (if i < k then q - qi else 0) • (Y k a * Y i b * (Z a j * Z b l)) =
      (if a = b then q else 1) • (Y k b * Y i a * (Z a j * Z b l)) +
        (if b < a then q - qi else 0) • (Y k a * Y i b * (Z a j * Z b l)) := fun a b => by
    have := congrArg (· * (Z a j * Z b l)) (hY i k a b)
    simpa only [add_mul, smul_mul_assoc] using this
  have h2 : ∀ a b, (if a = b then q else 1) • (Y k b * Y i a * (Z a j * Z b l)) +
      (if a < b then q - qi else 0) • (Y k b * Y i a * (Z b j * Z a l)) =
      (if j = l then q else 1) • (Y k b * Y i a * (Z b l * Z a j)) +
        (if l < j then q - qi else 0) • (Y k b * Y i a * (Z b j * Z a l)) := fun a b => by
    have := congrArg (Y k b * Y i a * ·) (hZ a b j l)
    simpa only [mul_add, mul_smul_comm] using this
  simp only [h1]
  rw [sum_congr rfl fun a _ => sum_add_distrib, sum_add_distrib,
    sum_comm (f := fun a b => (if b < a then q - qi else 0) • (Y k a * Y i b * (Z a j * Z b l))),
    ← sum_add_distrib, sum_congr rfl fun a _ => sum_add_distrib.symm]
  simp only [h2]
  rw [sum_congr rfl fun a _ => sum_add_distrib, sum_add_distrib,
    sum_congr rfl fun a _ => sum_add_distrib, sum_add_distrib,
    sum_comm (f := fun a b => (if l < j then q - qi else 0) • (Y k b * Y i a * (Z b j * Z a l)))]

/-! ### The universal quantum matrix -/

variable (R q qi I J) in
/-- The relations in the free algebra. -/
inductive Rel : FreeAlgebra R (I × J) → FreeAlgebra R (I × J) → Prop
  | rel (i k : I) (j l : J) : Rel
      ((if i = k then q else 1) • (FreeAlgebra.ι R (i, j) * FreeAlgebra.ι R (k, l)) +
        (if i < k then q - qi else 0) • (FreeAlgebra.ι R (k, j) * FreeAlgebra.ι R (i, l)))
      ((if j = l then q else 1) • (FreeAlgebra.ι R (k, l) * FreeAlgebra.ι R (i, j)) +
        (if l < j then q - qi else 0) • (FreeAlgebra.ι R (k, j) * FreeAlgebra.ι R (i, l)))

variable (R q qi I J) in
/-- **The algebra of functions on quantum `I × J` matrices.** -/
def Alg : Type _ := RingQuot (Rel R q qi I J)

noncomputable instance : Ring (Alg R q qi I J) :=
  inferInstanceAs (Ring (RingQuot (Rel R q qi I J)))

noncomputable instance : Algebra R (Alg R q qi I J) :=
  inferInstanceAs (Algebra R (RingQuot (Rel R q qi I J)))

variable (R q qi I J) in
/-- The quotient map. -/
noncomputable def mk : FreeAlgebra R (I × J) →ₐ[R] Alg R q qi I J :=
  RingQuot.mkAlgHom R (Rel R q qi I J)

variable (R q qi) in
/-- The entries. -/
noncomputable def X (i : I) (j : J) : Alg R q qi I J := mk R q qi I J (FreeAlgebra.ι R (i, j))

theorem isQMat_X : IsQMat q qi (X R q qi : I → J → _) := fun i k j l => by
  have h : mk R q qi I J _ = mk R q qi I J _ :=
    RingQuot.mkAlgHom_rel R (Rel.rel (R := R) (q := q) (qi := qi) i k j l)
  simp only [map_add, map_smul, map_mul] at h; exact h

/-- The universal property. -/
noncomputable def lift {Y : I → J → A} (h : IsQMat q qi Y) : Alg R q qi I J →ₐ[R] A :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun p => Y p.1 p.2, by
    rintro _ _ ⟨i, k, j, l⟩
    simpa only [map_add, map_smul, map_mul, FreeAlgebra.lift_ι_apply] using h i k j l⟩

@[simp] theorem lift_X {Y : I → J → A} (h : IsQMat q qi Y) (i : I) (j : J) :
    lift h (X R q qi i j) = Y i j := by
  exact (RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _).trans (FreeAlgebra.lift_ι_apply _ _)

theorem algHom_ext {B : Type*} [Semiring B] [Algebra R B] {f g : Alg R q qi I J →ₐ[R] B}
    (h : ∀ i j, f (X R q qi i j) = g (X R q qi i j)) : f = g :=
  RingQuot.ringQuot_ext' R _ _ (FreeAlgebra.hom_ext (funext fun p => h p.1 p.2))

/-- Induction on products of entries, from the right. -/
theorem induction {p : Alg R q qi I J → Prop} (one : p 1) (smul : ∀ (c : R) a, p a → p (c • a))
    (add : ∀ a b, p a → p b → p (a + b)) (X_mul : ∀ i j a, p a → p (X R q qi i j * a)) (a) :
        p a := by
  let S : Submodule R (Alg R q qi I J) :=
    { carrier := {a | p a}, add_mem' := fun {a b} => add a b, smul_mem' := smul
      zero_mem' := by simpa using smul 0 1 one }
  have key : ∀ x : FreeAlgebra R (I × J), ∀ a ∈ S, mk R q qi I J x * a ∈ S := by
    intro x
    induction x using FreeAlgebra.induction with
    | grade0 r => intro a ha; rw [AlgHom.commutes, ← Algebra.smul_def]; exact S.smul_mem r ha
    | grade1 x => intro a ha; exact X_mul x.1 x.2 a ha
    | mul x y hx hy => intro a ha; rw [map_mul, mul_assoc]; exact hx _ (hy _ ha)
    | add x y hx hy => intro a ha; rw [map_add, add_mul]; exact S.add_mem (hx _ ha) (hy _ ha)
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel R q qi I J) a
  have := key x 1 one
  rwa [mul_one] at this

variable (R q qi I J) in
/-- **The transposition.** -/
noncomputable def transpose (hq : q * qi = 1) : Alg R q qi I J ≃ₐ[R] Alg R q qi J I :=
  AlgEquiv.ofAlgHom (lift ((isQMat_X (I := J) (J := I)).transpose hq))
    (lift ((isQMat_X (I := I) (J := J)).transpose hq))
    (algHom_ext fun i j => by rw [AlgHom.comp_apply, lift_X, lift_X]; rfl)
    (algHom_ext fun i j => by rw [AlgHom.comp_apply, lift_X, lift_X]; rfl)

theorem transpose_X (hq : q * qi = 1) (i : I) (j : J) :
    transpose R q qi I J hq (X R q qi i j) = X R q qi j i := lift_X _ i j

end QMat
