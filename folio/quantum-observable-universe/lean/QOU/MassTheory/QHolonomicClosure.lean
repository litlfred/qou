import QOU.MassTheory.ColouredJonesQHolonomic
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
# Closure properties of `q`-holonomic sequences — first bricks

Work item `qou-2820` (owner card 2026-12-22, "Conjecture + start q-holonomic layer"). Garoufalidis
and Lê (2005, Theorem 1) deduce that every coloured Jones function is `q`-holonomic from closure
properties of `q`-holonomic sequences (Zeilberger's holonomic theory): the class is closed under
shifts, scalar and `q^n` multiples, sums, products and definite proper `q`-hypergeometric sums.
`ColouredJonesQHolonomic` has the definite-sum step (the Wilf–Zeilberger form) and the unknot and
trefoil. This file starts the closure layer with the elementary closures:

* `isQHolonomic_smul`: `n ↦ c · J n`.
* `isQHolonomic_shift`: `n ↦ J (n + 1)`, for `q` a non-zero-divisor.
* `isQHolonomic_mul_qpow`: `n ↦ q^n · J n`, for `q` a non-zero-divisor.
* `isQHolonomic_of_eventually`: an operator that annihilates `J` from some `n` on suffices.

Closure under sums and products, which need linear algebra over the field `K(Q)` of rational
functions, is the next step and is not done here.

Ring-first: `[CommRing R]`; `q` regular (`IsRegular q`) where an operator is rescaled.
-/

namespace QOU.MassTheory.ColouredJonesQHolonomic

open Polynomial

variable {R : Type*} [CommRing R]

/-- **Scalar multiples.** -/
theorem isQHolonomic_smul (q c : R) {J : ℕ → R} (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => c * J n) := by
  obtain ⟨P, hP⟩ := hJ
  refine ⟨P, fun n => ?_⟩
  have h := hP n
  simp only [QDiffOp.act] at h ⊢
  calc ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * (c * J (n + j.val))
      = c * ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * J (n + j.val) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
    _ = 0 := by rw [h, mul_zero]

/-- Rescaling the variable by a regular `q` keeps a nonzero polynomial nonzero. -/
theorem comp_C_mul_X_ne_zero {q : R} (hq : IsRegular q) {p : R[X]} (hp : p ≠ 0) :
    p.comp (C q * X) ≠ 0 := by
  intro h
  apply hp
  ext k
  have hk := congrArg (fun r : R[X] => r.coeff k) h
  simp only [coeff_zero] at hk
  have hcoef : (p.comp (C q * X)).coeff k = q ^ k * p.coeff k := by
    rw [comp_C_mul_X_coeff]; ring
  rw [hcoef] at hk
  rw [coeff_zero]
  exact (hq.pow k).left (by simpa using hk)

/-- **Shift.** If `J` is `q`-holonomic and `q` is regular, so is `n ↦ J (n + 1)`. -/
theorem isQHolonomic_shift {q : R} (hq : IsRegular q) {J : ℕ → R} (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => J (n + 1)) := by
  obtain ⟨P, hP⟩ := hJ
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => (P.coeff j).comp (C q * X),
    ⟨j₀, comp_C_mul_X_ne_zero hq hj₀⟩⟩, fun n => ?_⟩
  have h := hP (n + 1)
  simp only [QDiffOp.act] at h ⊢
  rw [← h]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [eval_comp, eval_mul, eval_C, eval_X, ← pow_succ']
  congr 2
  omega

/-- **Multiplication by `q^n`.** If `J` is `q`-holonomic and `q` is regular, so is
`n ↦ q^n · J n`: multiply the relation at `n` by `q^{n+d}` and give the `j`-th coefficient the
factor `q^{d-j}`. -/
theorem isQHolonomic_mul_qpow {q : R} (hq : IsRegular q) {J : ℕ → R}
    (hJ : IsQHolonomic R q J) :
    IsQHolonomic R q (fun n => q ^ n * J n) := by
  obtain ⟨P, hP⟩ := hJ
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => C (q ^ (P.order - j.val)) * P.coeff j,
    ⟨j₀, ?_⟩⟩, fun n => ?_⟩
  · intro h
    apply hj₀
    ext k
    have hk := congrArg (fun r : R[X] => r.coeff k) h
    simp only [coeff_C_mul, coeff_zero] at hk
    rw [coeff_zero]
    exact (hq.pow _).left (by simpa using hk)
  · have h := hP n
    simp only [QDiffOp.act] at h ⊢
    have key : ∀ j : Fin (P.order + 1),
        (C (q ^ (P.order - j.val)) * P.coeff j).eval (q ^ n) * (q ^ (n + j.val) * J (n + j.val))
          = q ^ (n + P.order) * ((P.coeff j).eval (q ^ n) * J (n + j.val)) := by
      intro j
      have hj : j.val ≤ P.order := Nat.lt_succ_iff.mp j.isLt
      rw [eval_mul, eval_C]
      have : q ^ (P.order - j.val) * q ^ (n + j.val) = q ^ (n + P.order) := by
        rw [← pow_add]; congr 1; omega
      linear_combination ((P.coeff j).eval (q ^ n) * J (n + j.val)) * this
    rw [Finset.sum_congr rfl fun j _ => key j, ← Finset.mul_sum, h, mul_zero]

/-- **Eventual annihilation suffices.** If a nontrivial operator annihilates `J` from some `N` on,
then `J` is `q`-holonomic: multiply every coefficient by the monic polynomial
`∏_{k<N} (Q − q^k)`, which vanishes at `Q = q^n` for each `n < N`. This is what lets closure
arguments clear denominators that vanish at finitely many `n`. -/
theorem isQHolonomic_of_eventually (q : R) {J : ℕ → R} (P : QDiffOp R) (N : ℕ)
    (hP : ∀ n, N ≤ n → P.act q J n = 0) : IsQHolonomic R q J := by
  set m : R[X] := ∏ k ∈ Finset.range N, (X - C (q ^ k)) with hm
  have hmon : m.Monic := monic_prod_of_monic _ _ fun k _ => monic_X_sub_C _
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine ⟨⟨P.order, P.order_pos, fun j => m * P.coeff j, ⟨j₀, ?_⟩⟩, fun n => ?_⟩
  · intro h
    exact hj₀ (hmon.mul_right_eq_zero_iff.mp h)
  · simp only [QDiffOp.act, eval_mul]
    by_cases hn : N ≤ n
    · have h := hP n hn
      simp only [QDiffOp.act] at h
      rw [← Finset.sum_congr rfl fun j _ => (mul_assoc (m.eval (q ^ n)) _ _).symm,
        ← Finset.mul_sum, h, mul_zero]
    · have hz : m.eval (q ^ n) = 0 := by
        rw [hm, eval_prod]
        exact Finset.prod_eq_zero (Finset.mem_range.mpr (not_le.mp hn)) (by simp)
      simp [hz]

/-! ## Closure under sums, over an integral domain -/

section SumClosure

variable {K : Type*} [CommRing K] [IsDomain K]

omit [IsDomain K] in
/-- Cut a recurrence of length `m + 1` at its top nonzero coefficient. -/
theorem exists_top_recurrence_aux {q : K} {J : ℕ → K} :
    ∀ (m : ℕ) (a : ℕ → K[X]), (∃ j ≤ m, a j ≠ 0) →
      (∀ n, ∑ j ∈ Finset.range (m + 1), (a j).eval (q ^ n) * J (n + j) = 0) →
      ∃ t : ℕ, ∃ a' : ℕ → K[X], a' t ≠ 0 ∧
        ∀ n, ∑ j ∈ Finset.range (t + 1), (a' j).eval (q ^ n) * J (n + j) = 0
  | m, a, ⟨j, hj, hja⟩, hrec => by
    by_cases hm : a m = 0
    · cases m with
      | zero =>
        obtain rfl : j = 0 := Nat.le_zero.mp hj
        exact absurd hm hja
      | succ m' =>
        have hjm : j ≤ m' := by
          rcases Nat.lt_or_ge j (m' + 1) with h | h
          · omega
          · obtain rfl : j = m' + 1 := le_antisymm hj h
            exact absurd hm hja
        refine exists_top_recurrence_aux m' a ⟨j, hjm, hja⟩ fun n => ?_
        have h := hrec n
        rw [Finset.sum_range_succ, hm, eval_zero, zero_mul, add_zero] at h
        exact h
    · exact ⟨m, a, hm, hrec⟩

omit [IsDomain K] in
/-- **Normal form.** An annihilating operator can be cut at its top nonzero coefficient:
`∑_{j ≤ t} a_j(q^n) J(n+j) = 0` for all `n`, with `a_t ≠ 0` (here `t = 0` is allowed). -/
theorem exists_top_recurrence {q : K} {J : ℕ → K} (P : QDiffOp K) (hP : P.Annihilates q J) :
    ∃ t : ℕ, ∃ a : ℕ → K[X], a t ≠ 0 ∧
      ∀ n, ∑ j ∈ Finset.range (t + 1), (a j).eval (q ^ n) * J (n + j) = 0 := by
  let a : ℕ → K[X] := fun j => if h : j < P.order + 1 then P.coeff ⟨j, h⟩ else 0
  obtain ⟨j₀, hj₀⟩ := P.nontrivial
  refine exists_top_recurrence_aux P.order a
    ⟨j₀.val, Nat.lt_succ_iff.mp j₀.isLt, by simpa [a, j₀.isLt, Nat.le_of_lt_succ j₀.isLt] using hj₀⟩ fun n => ?_
  have h := hP n
  simp only [QDiffOp.act] at h
  rw [← Fin.sum_univ_eq_sum_range (fun j => (a j).eval (q ^ n) * J (n + j)), ← h]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp [a, j.isLt, Nat.le_of_lt_succ j.isLt]

/-- **Every shift is a polynomial combination of the first `t` values**, up to a nonzero
polynomial factor: for each `k` there are `E ≠ 0` and `r_i` with
`E(q^n) J(n+k) = ∑_{i<t} r_i(q^n) J(n+i)` for all `n`. -/
theorem shift_rep {q : K} (hq : q ≠ 0) {J : ℕ → K} (t : ℕ) (a : ℕ → K[X]) (ha : a t ≠ 0)
    (hrec : ∀ n, ∑ j ∈ Finset.range (t + 1), (a j).eval (q ^ n) * J (n + j) = 0) :
    ∀ k, ∃ E : K[X], E ≠ 0 ∧ ∃ r : Fin t → K[X],
      ∀ n, E.eval (q ^ n) * J (n + k) = ∑ i : Fin t, (r i).eval (q ^ n) * J (n + i) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  by_cases hk : k < t
  · refine ⟨1, one_ne_zero, fun i => if (i : ℕ) = k then 1 else 0, fun n => ?_⟩
    rw [Finset.sum_eq_single ⟨k, hk⟩]
    · simp
    · intro b _ hb
      have : (b : ℕ) ≠ k := fun h => hb (Fin.ext h)
      simp [this]
    · simp
  · push_neg at hk
    set s := k - t with hs
    have hsub : ∀ j : Fin t, ∃ E : K[X], E ≠ 0 ∧ ∃ r : Fin t → K[X],
        ∀ n, E.eval (q ^ n) * J (n + (s + j)) = ∑ i : Fin t, (r i).eval (q ^ n) * J (n + i) :=
      fun j => ih (s + j) (by omega)
    choose E hE r hr using hsub
    have hreg : IsRegular (q ^ s) := IsRegular.of_ne_zero (pow_ne_zero s hq)
    refine ⟨(a t).comp (C (q ^ s) * X) * ∏ j : Fin t, E j,
      mul_ne_zero (comp_C_mul_X_ne_zero hreg ha)
        (Finset.prod_ne_zero_iff.mpr fun j _ => hE j),
      fun i => -∑ j : Fin t, (a j).comp (C (q ^ s) * X)
          * (∏ j' ∈ Finset.univ.erase j, E j') * r j i, fun n => ?_⟩
    have hev : ∀ p : K[X], (p.comp (C (q ^ s) * X)).eval (q ^ n) = p.eval (q ^ (n + s)) := by
      intro p
      rw [eval_comp, eval_mul, eval_C, eval_X, pow_add, mul_comm]
    have h := hrec (n + s)
    rw [Finset.sum_range_succ, ← Fin.sum_univ_eq_sum_range
      (fun j => (a j).eval (q ^ (n + s)) * J (n + s + j)) t] at h
    have hkt : n + s + t = n + k := by omega
    rw [hkt] at h
    -- each lower term through its representation
    have hlow : ∀ j : Fin t, (∏ j' : Fin t, E j').eval (q ^ n) * J (n + s + j)
        = (∏ j' ∈ Finset.univ.erase j, E j').eval (q ^ n)
            * ∑ i : Fin t, (r j i).eval (q ^ n) * J (n + i) := by
      intro j
      rw [← hr j n, ← Finset.mul_prod_erase Finset.univ E (Finset.mem_univ j), eval_mul,
        add_assoc]
      ring
    simp only [eval_mul, eval_neg, eval_finset_sum, hev]
    calc (a t).eval (q ^ (n + s)) * (∏ j : Fin t, E j).eval (q ^ n) * J (n + k)
        = (∏ j : Fin t, E j).eval (q ^ n) * ((a t).eval (q ^ (n + s)) * J (n + k)) := by ring
      _ = (∏ j : Fin t, E j).eval (q ^ n)
            * -(∑ j : Fin t, (a j).eval (q ^ (n + s)) * J (n + s + j)) := by
          rw [eq_neg_of_add_eq_zero_right h]
      _ = -∑ j : Fin t, (a j).eval (q ^ (n + s))
            * ((∏ j' : Fin t, E j').eval (q ^ n) * J (n + s + j)) := by
          rw [mul_neg, Finset.mul_sum]
          exact congrArg Neg.neg (Finset.sum_congr rfl fun j _ => by ring)
      _ = -∑ j : Fin t, (a j).eval (q ^ (n + s)) * ((∏ j' ∈ Finset.univ.erase j, E j').eval (q ^ n)
            * ∑ i : Fin t, (r j i).eval (q ^ n) * J (n + i)) := by
          simp only [hlow]
      _ = ∑ i : Fin t, -(∑ j : Fin t, (a j).eval (q ^ (n + s))
            * (∏ j' ∈ Finset.univ.erase j, E j').eval (q ^ n) * (r j i).eval (q ^ n))
            * J (n + i) := by
          simp only [Finset.mul_sum, Finset.sum_mul, neg_mul, Finset.sum_neg_distrib]
          rw [Finset.sum_comm]
          refine congrArg Neg.neg (Finset.sum_congr rfl fun i _ =>
            Finset.sum_congr rfl fun j _ => by ring)
      _ = _ := by simp only [eval_prod]

/-- **Closure under sums.** Over an integral domain with `q ≠ 0`, the sum of two `q`-holonomic
sequences is `q`-holonomic. The shifts `0, …, t₁ + t₂ + 1` of the sum are, after a common nonzero
polynomial factor, `K[Q]`-combinations of the `t₁ + t₂` first values of the two sequences; so
`t₁ + t₂ + 1 + 1` vectors in a free module of rank `t₁ + t₂` are dependent, and the dependence is the
operator. -/
theorem isQHolonomic_add {q : K} (hq : q ≠ 0) {J₁ J₂ : ℕ → K}
    (h₁ : IsQHolonomic K q J₁) (h₂ : IsQHolonomic K q J₂) :
    IsQHolonomic K q (fun n => J₁ n + J₂ n) := by
  obtain ⟨P₁, hP₁⟩ := h₁
  obtain ⟨P₂, hP₂⟩ := h₂
  obtain ⟨t₁, a₁, ha₁, hrec₁⟩ := exists_top_recurrence P₁ hP₁
  obtain ⟨t₂, a₂, ha₂, hrec₂⟩ := exists_top_recurrence P₂ hP₂
  have rep₁ := shift_rep hq t₁ a₁ ha₁ hrec₁
  have rep₂ := shift_rep hq t₂ a₂ ha₂ hrec₂
  choose E₁ hE₁ r₁ hr₁ using fun k : Fin (t₁ + t₂ + 1 + 1) => rep₁ k
  choose E₂ hE₂ r₂ hr₂ using fun k : Fin (t₁ + t₂ + 1 + 1) => rep₂ k
  let F : Fin (t₁ + t₂ + 1 + 1) → K[X] := fun k => E₁ k * E₂ k
  have hF : ∀ k, F k ≠ 0 := fun k => mul_ne_zero (hE₁ k) (hE₂ k)
  let G : K[X] := ∏ k, F k
  let c : Fin (t₁ + t₂ + 1 + 1) → (Fin t₁ ⊕ Fin t₂ → K[X]) := fun k =>
    Sum.elim (fun i => E₂ k * r₁ k i * ∏ k' ∈ Finset.univ.erase k, F k')
      (fun i => E₁ k * r₂ k i * ∏ k' ∈ Finset.univ.erase k, F k')
  let v : ℕ → (Fin t₁ ⊕ Fin t₂ → K) := fun n => Sum.elim (fun i => J₁ (n + i)) (fun i => J₂ (n + i))
  have hrep : ∀ (k : Fin (t₁ + t₂ + 1 + 1)) (n : ℕ), G.eval (q ^ n) * (J₁ (n + k) + J₂ (n + k))
      = ∑ x, (c k x).eval (q ^ n) * v n x := by
    intro k n
    rw [Fintype.sum_sum_type]
    simp only [c, v, Sum.elim_inl, Sum.elim_inr, eval_mul]
    have hG : G = F k * ∏ k' ∈ Finset.univ.erase k, F k' :=
      (Finset.mul_prod_erase Finset.univ F (Finset.mem_univ k)).symm
    rw [hG, eval_mul]
    simp only [F, eval_mul]
    have e1 := hr₁ k n
    have e2 := hr₂ k n
    calc (E₁ k).eval (q ^ n) * (E₂ k).eval (q ^ n) * (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
          * (J₁ (n + k) + J₂ (n + k))
        = (E₂ k).eval (q ^ n) * (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
            * ((E₁ k).eval (q ^ n) * J₁ (n + k))
          + (E₁ k).eval (q ^ n) * (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
            * ((E₂ k).eval (q ^ n) * J₂ (n + k)) := by ring
      _ = _ := by
        rw [e1, e2, Finset.mul_sum, Finset.mul_sum]
        congr 1 <;> exact Finset.sum_congr rfl fun i _ => by ring
  have hdep : ¬ LinearIndependent K[X] c := by
    intro hli
    have hle := LinearIndependent.fintype_card_le_finrank hli
    rw [Module.finrank_fintype_fun_eq_card, Fintype.card_sum, Fintype.card_fin,
      Fintype.card_fin, Fintype.card_fin] at hle
    omega
  rw [Fintype.not_linearIndependent_iff] at hdep
  obtain ⟨g, hg, k₀, hk₀⟩ := hdep
  have hG0 : G ≠ 0 := Finset.prod_ne_zero_iff.mpr fun k _ => hF k
  refine ⟨⟨t₁ + t₂ + 1, by omega, fun k => g k * G, ⟨k₀, mul_ne_zero hk₀ hG0⟩⟩, fun n => ?_⟩
  simp only [QDiffOp.act]
  have hx : ∀ x, ∑ k, g k * c k x = 0 := by
    intro x
    have := congrFun hg x
    simpa [Finset.sum_apply] using this
  calc ∑ k : Fin (t₁ + t₂ + 1 + 1), (g k * G).eval (q ^ n) * (J₁ (n + k) + J₂ (n + k))
      = ∑ k : Fin (t₁ + t₂ + 1 + 1), (g k).eval (q ^ n) * ∑ x, (c k x).eval (q ^ n) * v n x := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [eval_mul, mul_assoc, hrep k n]
    _ = ∑ x, (∑ k, g k * c k x).eval (q ^ n) * v n x := by
        simp only [Finset.mul_sum, eval_finset_sum, eval_mul, Finset.sum_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun k _ => by ring
    _ = 0 := by simp [hx]

/-- **Closure under products.** Over an integral domain with `q ≠ 0`, the termwise product of two
`q`-holonomic sequences is `q`-holonomic. The shifts of the product are, after a common nonzero
polynomial factor, `K[Q]`-combinations of the `t₁ t₂` products `J₁(n+i) J₂(n+i')`; so
`t₁ t₂ + 1` of them are dependent, and the dependence is the operator. -/
theorem isQHolonomic_mul {q : K} (hq : q ≠ 0) {J₁ J₂ : ℕ → K}
    (h₁ : IsQHolonomic K q J₁) (h₂ : IsQHolonomic K q J₂) :
    IsQHolonomic K q (fun n => J₁ n * J₂ n) := by
  obtain ⟨P₁, hP₁⟩ := h₁
  obtain ⟨P₂, hP₂⟩ := h₂
  obtain ⟨t₁, a₁, ha₁, hrec₁⟩ := exists_top_recurrence P₁ hP₁
  obtain ⟨t₂, a₂, ha₂, hrec₂⟩ := exists_top_recurrence P₂ hP₂
  have rep₁ := shift_rep hq t₁ a₁ ha₁ hrec₁
  have rep₂ := shift_rep hq t₂ a₂ ha₂ hrec₂
  choose E₁ hE₁ r₁ hr₁ using fun k : Fin (t₁ * t₂ + 1 + 1) => rep₁ k
  choose E₂ hE₂ r₂ hr₂ using fun k : Fin (t₁ * t₂ + 1 + 1) => rep₂ k
  let F : Fin (t₁ * t₂ + 1 + 1) → K[X] := fun k => E₁ k * E₂ k
  have hF : ∀ k, F k ≠ 0 := fun k => mul_ne_zero (hE₁ k) (hE₂ k)
  let G : K[X] := ∏ k, F k
  let c : Fin (t₁ * t₂ + 1 + 1) → (Fin t₁ × Fin t₂ → K[X]) := fun k x =>
    r₁ k x.1 * r₂ k x.2 * ∏ k' ∈ Finset.univ.erase k, F k'
  let v : ℕ → (Fin t₁ × Fin t₂ → K) := fun n x => J₁ (n + x.1) * J₂ (n + x.2)
  have hrep : ∀ (k : Fin (t₁ * t₂ + 1 + 1)) (n : ℕ), G.eval (q ^ n) * (J₁ (n + k) * J₂ (n + k))
      = ∑ x, (c k x).eval (q ^ n) * v n x := by
    intro k n
    have hG : G = F k * ∏ k' ∈ Finset.univ.erase k, F k' :=
      (Finset.mul_prod_erase Finset.univ F (Finset.mem_univ k)).symm
    rw [hG, eval_mul]
    simp only [F, c, v, eval_mul]
    calc (E₁ k).eval (q ^ n) * (E₂ k).eval (q ^ n) * (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
          * (J₁ (n + k) * J₂ (n + k))
        = (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
            * (((E₁ k).eval (q ^ n) * J₁ (n + k)) * ((E₂ k).eval (q ^ n) * J₂ (n + k))) := by ring
      _ = (∏ k' ∈ Finset.univ.erase k, F k').eval (q ^ n)
            * ((∑ i : Fin t₁, (r₁ k i).eval (q ^ n) * J₁ (n + i))
              * (∑ i' : Fin t₂, (r₂ k i').eval (q ^ n) * J₂ (n + i'))) := by
          rw [hr₁ k n, hr₂ k n]
      _ = _ := by
          rw [Finset.sum_mul_sum, ← Finset.univ_product_univ, Finset.sum_product, Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i' _ => ?_
          simp only [F]
          ring
  have hdep : ¬ LinearIndependent K[X] c := by
    intro hli
    have hle := LinearIndependent.fintype_card_le_finrank hli
    rw [Module.finrank_fintype_fun_eq_card, Fintype.card_prod, Fintype.card_fin,
      Fintype.card_fin, Fintype.card_fin] at hle
    omega
  rw [Fintype.not_linearIndependent_iff] at hdep
  obtain ⟨g, hg, k₀, hk₀⟩ := hdep
  have hG0 : G ≠ 0 := Finset.prod_ne_zero_iff.mpr fun k _ => hF k
  refine ⟨⟨t₁ * t₂ + 1, by omega, fun k => g k * G, ⟨k₀, mul_ne_zero hk₀ hG0⟩⟩, fun n => ?_⟩
  simp only [QDiffOp.act]
  have hx : ∀ x, ∑ k, g k * c k x = 0 := by
    intro x
    have := congrFun hg x
    simpa [Finset.sum_apply] using this
  calc ∑ k : Fin (t₁ * t₂ + 1 + 1), (g k * G).eval (q ^ n) * (J₁ (n + k) * J₂ (n + k))
      = ∑ k : Fin (t₁ * t₂ + 1 + 1), (g k).eval (q ^ n) * ∑ x, (c k x).eval (q ^ n) * v n x := by
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [eval_mul, mul_assoc, hrep k n]
    _ = ∑ x, (∑ k, g k * c k x).eval (q ^ n) * v n x := by
        simp only [Finset.mul_sum, eval_finset_sum, eval_mul, Finset.sum_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun k _ => by ring
    _ = 0 := by simp [hx]

end SumClosure

end QOU.MassTheory.ColouredJonesQHolonomic
