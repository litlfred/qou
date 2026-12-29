/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.NoncommRing
import MathlibExt.Polylog.GoncharovSymbol

/-!
# The coproduct of the free algebra is dual to the shuffle product

Let `R` be a commutative ring and `X` a type. The free algebra `FreeAlgebra R X` has the words in
`X` as a basis. The coproduct `cop` is the algebra map with `cop x = x ⊗ 1 + 1 ⊗ x` on letters.

* `pair_cop`: the coefficient of `u ⊗ v` in `cop p` is the sum of the coefficients of `p` at the
  shuffles of `u` and `v`.
* `isPrimitive_iff`: `p` is primitive, `cop p = p ⊗ 1 + 1 ⊗ p`, exactly when its constant term is
  zero and its coefficients vanish on the shuffles of any two nonempty words.
* `liePolynomials_le_primitives`: every Lie polynomial is primitive.

Nothing is assumed about `R`.
-/

namespace MathlibExt.FreeLie

open TensorProduct
open MathlibExt.Polylog.Symbol (shuffles)

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R X : Type*} [CommRing R]

/-- The product of the letters of a word. -/
def word (R : Type*) [CommRing R] (l : List X) : FreeAlgebra R X :=
  (l.map (FreeAlgebra.ι R)).prod

@[simp] theorem word_nil : word R ([] : List X) = 1 := rfl

@[simp] theorem word_cons (a : X) (l : List X) :
    word R (a :: l) = FreeAlgebra.ι R a * word R l := by simp [word]

theorem word_append (u v : List X) : word R (u ++ v) = word R u * word R v := by
  simp [word]

/-- The coefficient of a word. -/
noncomputable def coeff (w : List X) : FreeAlgebra R X →ₗ[R] R :=
  Finsupp.lapply (FreeMonoid.ofList w) ∘ₗ (MonoidAlgebra.coeffLinearEquiv R).toLinearMap ∘ₗ
    (FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := R) (X := X)).toLinearMap

theorem equiv_word (v : List X) :
    (FreeAlgebra.equivMonoidAlgebraFreeMonoid (word R v) : MonoidAlgebra R (FreeMonoid X)) =
      MonoidAlgebra.of R _ (FreeMonoid.ofList v) := by
  induction v with
  | nil => simp; rfl
  | cons i v ih =>
    rw [word_cons, map_mul, ih, FreeMonoid.ofList_cons, map_mul]
    congr 1
    simp [FreeAlgebra.equivMonoidAlgebraFreeMonoid]

theorem coeff_word [DecidableEq X] (w v : List X) :
    coeff w (word R v) = if v = w then 1 else 0 := by
  change (FreeAlgebra.equivMonoidAlgebraFreeMonoid (word R v) : MonoidAlgebra R (FreeMonoid X)).coeff
    (FreeMonoid.ofList w) = _
  rw [equiv_word, MonoidAlgebra.of_apply]
  split_ifs with h
  · subst h; exact Finsupp.single_eq_same
  · exact Finsupp.single_eq_of_ne fun e => h (FreeMonoid.ofList.injective e).symm

/-- Two polynomials with the same coefficients are equal. -/
theorem ext_coeff {p q : FreeAlgebra R X} (h : ∀ w, coeff w p = coeff w q) : p = q := by
  apply (FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := R) (X := X)).injective
  exact MonoidAlgebra.ext (Finsupp.ext fun w => h (FreeMonoid.toList w))

theorem mem_span_word (x : FreeAlgebra R X) :
    x ∈ Submodule.span R (Set.range (word R (X := X))) := by
  induction x using FreeAlgebra.induction with
  | grade0 r =>
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨[], rfl⟩)
  | grade1 i => exact Submodule.subset_span ⟨[i], by simp⟩
  | mul a b ha hb =>
    have := Submodule.mul_mem_mul ha hb
    rw [Submodule.span_mul_span] at this
    refine Submodule.span_mono ?_ this
    rintro _ ⟨_, ⟨u, rfl⟩, _, ⟨v, rfl⟩, rfl⟩
    exact ⟨u ++ v, word_append u v⟩
  | add a b ha hb => exact add_mem ha hb

/-- Induction over sums of scalar multiples of words. -/
theorem word_induction {M : FreeAlgebra R X → Prop} (hw : ∀ l, M (word R l))
    (hadd : ∀ x y, M x → M y → M (x + y)) (hsmul : ∀ (c : R) y, M y → M (c • y))
    (x : FreeAlgebra R X) : M x := by
  induction mem_span_word x using Submodule.span_induction with
  | mem z hz => obtain ⟨l, rfl⟩ := hz; exact hw l
  | zero => simpa using hsmul 0 _ (hw [])
  | add a b _ _ ha hb => exact hadd _ _ ha hb
  | smul c a _ ha => exact hsmul _ _ ha

theorem coeff_nil_mul [DecidableEq X] (i : X) (p : FreeAlgebra R X) :
    coeff [] (FreeAlgebra.ι R i * p) = 0 := by
  induction p using word_induction with
  | hw v => rw [← word_cons, coeff_word]; simp
  | hadd p q hp hq => rw [mul_add, map_add, hp, hq, add_zero]
  | hsmul r p hp => rw [mul_smul_comm, map_smul, hp, smul_zero]

theorem coeff_cons_mul [DecidableEq X] (a i : X) (u : List X) (p : FreeAlgebra R X) :
    coeff (a :: u) (FreeAlgebra.ι R i * p) = if i = a then coeff u p else 0 := by
  induction p using word_induction with
  | hw v =>
    rw [← word_cons, coeff_word, coeff_word]
    simp only [List.cons.injEq]
    split_ifs <;> simp_all
  | hadd p q hp hq => rw [mul_add, map_add, hp, hq, map_add]; split_ifs <;> simp
  | hsmul r p hp => rw [mul_smul_comm, map_smul, hp, map_smul]; split_ifs <;> simp

/-! ## The coproduct -/

/-- The coproduct for which the letters are primitive. -/
noncomputable def cop : FreeAlgebra R X →ₐ[R] FreeAlgebra R X ⊗[R] FreeAlgebra R X :=
  FreeAlgebra.lift R fun i => FreeAlgebra.ι R i ⊗ₜ 1 + 1 ⊗ₜ FreeAlgebra.ι R i

/-- `p` is **primitive**: `cop p = p ⊗ 1 + 1 ⊗ p`. -/
def IsPrimitive (p : FreeAlgebra R X) : Prop := cop p = p ⊗ₜ 1 + 1 ⊗ₜ p

theorem cop_ι (i : X) :
    cop (FreeAlgebra.ι R i) = FreeAlgebra.ι R i ⊗ₜ 1 + 1 ⊗ₜ FreeAlgebra.ι R i := by simp [cop]

/-- The coefficient of `u ⊗ v`. -/
noncomputable def pair (u v : List X) : FreeAlgebra R X ⊗[R] FreeAlgebra R X →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (coeff u) (coeff v)

@[simp] theorem pair_tmul (u v : List X) (p q : FreeAlgebra R X) :
    pair u v (p ⊗ₜ q) = coeff u p * coeff v q := by simp [pair]

theorem basis_repr (p : FreeAlgebra R X) (w : FreeMonoid X) :
    (FreeAlgebra.basisFreeMonoid R X).repr p w = coeff (FreeMonoid.toList w) p := rfl

theorem ext_pair {x y : FreeAlgebra R X ⊗[R] FreeAlgebra R X}
    (h : ∀ u v, pair u v x = pair u v y) : x = y := by
  let b := (FreeAlgebra.basisFreeMonoid R X).tensorProduct (FreeAlgebra.basisFreeMonoid R X)
  have key : ∀ z (k : FreeMonoid X × FreeMonoid X),
      b.repr z k = pair (FreeMonoid.toList k.1) (FreeMonoid.toList k.2) z := by
    intro z k
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul p q =>
      rw [pair_tmul, Module.Basis.tensorProduct_repr_tmul_apply, basis_repr, basis_repr,
        smul_eq_mul, mul_comm]
    | add z z' hz hz' => rw [map_add, Finsupp.add_apply, hz, hz', map_add]
  exact b.ext_elem fun k => by rw [key, key]; exact h _ _

theorem pair_left_nil [DecidableEq X] (i : X) (v : List X)
    (x : FreeAlgebra R X ⊗[R] FreeAlgebra R X) :
    pair [] v ((FreeAlgebra.ι R i ⊗ₜ 1) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeff_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pair_right_nil [DecidableEq X] (i : X) (u : List X)
    (x : FreeAlgebra R X ⊗[R] FreeAlgebra R X) :
    pair u [] ((1 ⊗ₜ FreeAlgebra.ι R i) * x) = 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeff_nil_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, add_zero]

theorem pair_left_cons [DecidableEq X] (a i : X) (u v : List X)
    (x : FreeAlgebra R X ⊗[R] FreeAlgebra R X) :
    pair (a :: u) v ((FreeAlgebra.ι R i ⊗ₜ 1) * x) = if i = a then pair u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeff_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

theorem pair_right_cons [DecidableEq X] (b i : X) (u v : List X)
    (x : FreeAlgebra R X ⊗[R] FreeAlgebra R X) :
    pair u (b :: v) ((1 ⊗ₜ FreeAlgebra.ι R i) * x) = if i = b then pair u v x else 0 := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul p q => simp [Algebra.TensorProduct.tmul_mul_tmul, coeff_cons_mul]
  | add x y hx hy => rw [mul_add, map_add, hx, hy, map_add]; split_ifs <;> simp

/-! ## Duality -/

/-- The sum of the values of `S` at the shuffles of `u` and `v`, with multiplicity. -/
def shuffleSum {M : Type*} [AddCommMonoid M] (S : List X → M) (u v : List X) : M :=
  ((shuffles u v).map S).sum

section shuffleSum

variable {M : Type*} [AddCommMonoid M] (S : List X → M)

@[simp] theorem shuffleSum_nil_left (v : List X) : shuffleSum S [] v = S v := by
  simp [shuffleSum, shuffles]

@[simp] theorem shuffleSum_nil_right (u : List X) : shuffleSum S u [] = S u := by
  cases u <;> simp [shuffleSum, shuffles]

theorem shuffleSum_cons_cons (a b : X) (u v : List X) :
    shuffleSum S (a :: u) (b :: v) =
      shuffleSum (fun t => S (a :: t)) u (b :: v) +
        shuffleSum (fun t => S (b :: t)) (a :: u) v := by
  simp only [shuffleSum, shuffles, List.map_append, List.sum_append, List.map_map]
  rfl

theorem shuffleSum_zero (u v : List X) : shuffleSum (fun _ => (0 : M)) u v = 0 := by
  simp [shuffleSum]

theorem shuffleSum_add (S T : List X → M) (u v : List X) :
    shuffleSum (fun w => S w + T w) u v = shuffleSum S u v + shuffleSum T u v := by
  simp only [shuffleSum]
  exact List.sum_map_add

theorem shuffleSum_map {N : Type*} [AddCommMonoid N] (f : M →+ N) (u v : List X) :
    shuffleSum (fun w => f (S w)) u v = f (shuffleSum S u v) := by
  rw [shuffleSum, shuffleSum, map_list_sum, List.map_map]; rfl

end shuffleSum

theorem shuffleSum_ite [DecidableEq X] (a i : X) (z u v : List X) :
    shuffleSum (fun t => coeff (a :: t) (word R (i :: z))) u v =
      if i = a then shuffleSum (fun t => coeff t (word R z)) u v else 0 := by
  simp only [word_cons, coeff_cons_mul]
  split_ifs
  · rfl
  · exact shuffleSum_zero u v

theorem pair_cop_word [DecidableEq X] : ∀ z u v : List X,
    pair u v (cop (word R z)) = shuffleSum (fun t => coeff t (word R z)) u v
  | [], u, v => by
    rw [word_nil, map_one, Algebra.TensorProduct.one_def, pair_tmul, ← word_nil]
    cases u with
    | nil => simp [coeff_word, -word_nil]
    | cons a u =>
      cases v with
      | nil => simp [coeff_word, -word_nil]
      | cons b v =>
        rw [shuffleSum_cons_cons]
        simp [coeff_word, -word_nil, shuffleSum_zero]
  | i :: z, u, v => by
    rw [word_cons, map_mul, cop_ι, add_mul, map_add, ← word_cons]
    cases u with
    | nil =>
      rw [pair_left_nil, zero_add, shuffleSum_nil_left]
      cases v with
      | nil => rw [pair_right_nil, word_cons, coeff_nil_mul]
      | cons b v =>
        rw [pair_right_cons, pair_cop_word z, shuffleSum_nil_left, word_cons, coeff_cons_mul]
    | cons a u =>
      rw [pair_left_cons]
      cases v with
      | nil =>
        rw [pair_right_nil, add_zero, pair_cop_word z, shuffleSum_nil_right,
          shuffleSum_nil_right, word_cons, coeff_cons_mul]
      | cons b v =>
        rw [pair_right_cons, shuffleSum_cons_cons, shuffleSum_ite, shuffleSum_ite,
          pair_cop_word z, pair_cop_word z]

/-- **Duality.** The coefficient of `u ⊗ v` in `cop p` is the sum of the coefficients of `p` at
the shuffles of `u` and `v`. -/
theorem pair_cop [DecidableEq X] (p : FreeAlgebra R X) (u v : List X) :
    pair u v (cop p) = shuffleSum (fun t => coeff t p) u v := by
  induction p using word_induction with
  | hw z => exact pair_cop_word z u v
  | hadd p q hp hq => simp only [map_add, hp, hq, shuffleSum_add]
  | hsmul r p hp =>
    simp only [map_smul, hp, smul_eq_mul]
    exact (shuffleSum_map _ (AddMonoidHom.mulLeft r) u v).symm

theorem coeff_one [DecidableEq X] (w : List X) :
    coeff w (1 : FreeAlgebra R X) = if [] = w then 1 else 0 := coeff_word w []

/-- **Primitive elements and shuffles.** `p` is primitive exactly when its constant term is zero
and its coefficients vanish on the shuffles of two nonempty words. -/
theorem isPrimitive_iff [DecidableEq X] (p : FreeAlgebra R X) : IsPrimitive p ↔
    coeff [] p = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] →
      shuffleSum (fun t => coeff t p) u v = 0 := by
  constructor
  · intro h
    have key : ∀ u v, shuffleSum (fun t => coeff t p) u v =
        coeff u p * coeff v 1 + coeff u 1 * coeff v p := fun u v => by
      rw [← pair_cop, h, map_add, pair_tmul, pair_tmul]
    refine ⟨?_, fun u v hu hv => ?_⟩
    · have := key [] []
      rw [shuffleSum_nil_left, coeff_one, if_pos rfl, mul_one, one_mul] at this
      exact left_eq_add.1 this
    · rw [key, coeff_one, coeff_one, if_neg hu.symm, if_neg hv.symm, mul_zero, zero_mul, add_zero]
  · rintro ⟨h0, h⟩
    refine ext_pair fun u v => ?_
    rw [pair_cop, map_add, pair_tmul, pair_tmul, coeff_one, coeff_one]
    by_cases hu : u = []
    · subst hu; rw [shuffleSum_nil_left, h0]; simp
    · by_cases hv : v = []
      · subst hv; rw [shuffleSum_nil_right, h0]; simp
      · rw [h u v hu hv, if_neg (Ne.symm hu), if_neg (Ne.symm hv)]; simp

/-! ## Lie polynomials are primitive -/

/-- The primitive elements form a Lie subalgebra. -/
noncomputable def primitives (R X : Type*) [CommRing R] : LieSubalgebra R (FreeAlgebra R X) where
  carrier := {p | IsPrimitive p}
  zero_mem' := by simp [IsPrimitive]
  add_mem' {p q} hp hq := by
    simp only [Set.mem_setOf_eq, IsPrimitive] at *
    rw [map_add, hp, hq, add_tmul, tmul_add]; abel
  smul_mem' c p hp := by
    simp only [Set.mem_setOf_eq, IsPrimitive] at *
    rw [map_smul, hp, smul_add, smul_tmul', tmul_smul]
  lie_mem' {p q} hp hq := by
    change cop p = _ at hp
    change cop q = _ at hq
    change cop ⁅p, q⁆ = _
    rw [Ring.lie_def, map_sub, map_mul, map_mul, hp, hq]
    simp only [mul_add, add_mul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      sub_tmul, tmul_sub]
    abel

theorem mem_primitives {p : FreeAlgebra R X} : p ∈ primitives R X ↔ IsPrimitive p := Iff.rfl

/-- The Lie polynomials: the Lie subalgebra generated by the letters. -/
abbrev liePolynomials (R X : Type*) [CommRing R] : LieSubalgebra R (FreeAlgebra R X) :=
  LieSubalgebra.lieSpan R (FreeAlgebra R X) (Set.range (FreeAlgebra.ι R))

theorem liePolynomials_le_primitives : liePolynomials R X ≤ primitives R X := by
  rw [LieSubalgebra.lieSpan_le]
  rintro _ ⟨i, rfl⟩
  exact cop_ι i

end MathlibExt.FreeLie
