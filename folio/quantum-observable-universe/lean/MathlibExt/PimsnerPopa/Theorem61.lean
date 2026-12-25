import MathlibExt.PimsnerPopa.BestConstant
import MathlibExt.PimsnerPopa.ComplexScalars
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Real.Basic
import Mathlib.Order.Bounds.Basic

/-!
# Pimsner and Popa, Theorem 6.1

Let `N = ⊕_k M_{n_k} ⊂ M = ⊕_l M_{d_l}` be finite-dimensional complex algebras with embedding
matrix `a`, let `t_l` and `s_k = Σ_l a_kl t_l` be the traces of the minimal projections of `M` and
`N`, and let `E` be the trace-preserving conditional expectation onto `N` (`condExp`, with the
weights `t_l / s_k`; see `condExp_incl` and `trace_condExp`). The constant `λ(M, N)` is the
largest `λ ≥ 0` with `E(Z) ⪰ λ Z` for every `Z ⪰ 0` in `M`. The theorem is

  `λ(M, N)⁻¹ = max_l Σ_k min(a_kl, n_k) s_k / t_l`.

* `isPos_condExp_sub_smul_iff`: over every ordered commutative ring `R`, with matrices over
  `R[i]`, the inequality with the constant `λ` holds exactly when `λ Σ_k min(a_kl, n_k) s_k ≤ t_l`
  for every `l`.
* `pimsner_popa_theorem_6_1`: the printed form.

The proof for a square `Z = ξ ξ*` is the one of `MathlibExt.PimsnerPopa.Inequality`, with absolute
values.

-- Ref: [pimsner-popa-1986] Theorem 6.1
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {R C : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [CommRing C] [StarRing C] [Algebra R C] (T : ReIm R C)
  {L K : Type*} [Fintype L] [Fintype K] {a : K → L → ℕ} {n : K → ℕ}

/-- `Z ⪰ 0`: the kernel is Hermitian and its form is nonnegative. -/
def IsPos {J : Type*} [Fintype J] (Z : J → J → C) : Prop :=
  (∀ p q, Z q p = star (Z p q)) ∧ ∀ y : J → C, 0 ≤ T.re (∑ p, ∑ q, star (y p) * y q * Z p q)

/-- `column_le` with absolute values. -/
theorem column_normSq_le {lam t : R} {s w : K → R} (m : K → R) (ht : 0 < t) (hs : ∀ k, 0 < s k)
    (hw : ∀ k, s k * w k = t) (hm : ∀ k, 0 ≤ m k) (hlam : 0 ≤ lam)
    (h : lam * ∑ k, m k * s k ≤ t) (P : K → C) (G : K → R) (hG : ∀ k, 0 ≤ G k)
    (hP : ∀ k, T.normSq (P k) ≤ m k * G k) :
    lam * T.normSq (∑ k, P k) ≤ ∑ k, w k * G k := by
  set u := ∑ k, P k with hu
  have hw0 : ∀ k, 0 ≤ w k := fun k =>
    nonneg_of_mul_nonneg_right (a := s k) (by rw [hw k]; exact ht.le) (hs k)
  have h0 : 0 ≤ ∑ k, w k * G k := sum_nonneg fun k _ => mul_nonneg (hw0 k) (hG k)
  have h1 := column_le m ht hs hw hm hlam h (fun k => T.re (star u * P k))
    (fun k => T.normSq u * G k) (fun k => mul_nonneg (T.normSq_nonneg u) (hG k)) fun k => by
      calc T.re (star u * P k) ^ 2 ≤ T.normSq (star u * P k) :=
            le_add_of_nonneg_right (sq_nonneg _)
        _ = T.normSq u * T.normSq (P k) := by rw [T.normSq_mul, T.normSq_star]
        _ ≤ T.normSq u * (m k * G k) := mul_le_mul_of_nonneg_left (hP k) (T.normSq_nonneg u)
        _ = _ := by ring
  rw [← map_sum, ← mul_sum, ← hu, T.re_star_mul_self] at h1
  rcases (T.normSq_nonneg u).eq_or_lt with h2 | h2
  · rw [← h2, mul_zero]; exact h0
  · refine le_of_mul_le_mul_left (a := T.normSq u) ?_ h2
    calc T.normSq u * (lam * T.normSq u) = lam * T.normSq u ^ 2 := by ring
      _ ≤ ∑ k, w k * (T.normSq u * G k) := h1
      _ = _ := by rw [mul_sum]; exact sum_congr rfl fun k _ => by ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem ReIm.re_mul_star_self (z : C) : T.re (z * star z) = T.normSq z := by
  rw [mul_comm, T.re_star_mul_self]

variable [DecidableEq L] [DecidableEq K]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The form of `E(ξ ξ*)`. -/
theorem re_form_condExp (w : K → L → R) (ξ y : Idx a n → C) :
    T.re (∑ p, ∑ q, star (y p) * y q *
        condExp (fun k l => algebraMap R C (w k l)) (fun p q => ξ p * star (ξ q)) p q)
      = ∑ k, ∑ u : Σ l : L, Fin (a k l), ∑ v : Σ l : L, Fin (a k l),
          w k v.1 * T.normSq (∑ x, ξ ⟨k, v, x⟩ * star (y ⟨k, u, x⟩)) := by
  rw [condExp, sum_incl _ (fun p q : Idx a n => star (y p) * y q)]
  simp only [map_sum]
  refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => ?_
  have h : ∀ v : Σ l : L, Fin (a k l), w k v.1 * T.normSq (∑ x, ξ ⟨k, v, x⟩ * star (y ⟨k, u, x⟩))
      = ∑ x, ∑ x', T.re (star (y ⟨k, u, x⟩) * y ⟨k, u, x'⟩ *
          (algebraMap R C (w k v.1) * (ξ ⟨k, v, x⟩ * star (ξ ⟨k, v, x'⟩)))) := fun v => by
    rw [← T.re_mul_star_self, ← T.re_coe_mul, star_sum, sum_mul_sum, mul_sum, map_sum]
    refine sum_congr rfl fun x _ => ?_
    rw [mul_sum, map_sum]
    refine sum_congr rfl fun x' _ => ?_
    rw [star_mul', star_star]
    congr 1; ring
  simp only [h, partialTrace, mul_sum, map_sum]
  rw [sum_congr rfl fun x _ => sum_comm, sum_comm]

/-- The inequality for the block-diagonal part of `ξ ξ*`. -/
theorem rankOne_normSq_le {lam : R} {t : L → R} {s : K → R} {w : K → L → R} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l) (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l) (ξ y : Idx a n → C) :
    lam * T.re (∑ p, ∑ q, star (y p) * y q * (if p.big = q.big then ξ p * star (ξ q) else 0))
      ≤ T.re (∑ p, ∑ q, star (y p) * y q *
        condExp (fun k l => algebraMap R C (w k l)) (fun p q => ξ p * star (ξ q)) p q) := by
  have hw0 : ∀ k l, 0 ≤ w k l := fun k l =>
    nonneg_of_mul_nonneg_right (a := s k) (by rw [hw k l]; exact (ht l).le) (hs k)
  have hL : T.re (∑ p, ∑ q, star (y p) * y q * (if p.big = q.big then ξ p * star (ξ q) else 0))
      = ∑ l, T.normSq
          (∑ k, ∑ i : Fin (a k l), ∑ x, ξ ⟨k, ⟨l, i⟩, x⟩ * star (y ⟨k, ⟨l, i⟩, x⟩)) := by
    have h1 : ∀ l, ∑ k, ∑ i : Fin (a k l), ∑ x, ξ ⟨k, ⟨l, i⟩, x⟩ * star (y ⟨k, ⟨l, i⟩, x⟩)
        = ∑ p : Idx a n, if p.big = l then ξ p * star (y p) else 0 := fun l => by
      rw [sum_big _ l fun p hp => if_neg hp]
      simp [Idx.big]
    simp only [h1, ← T.re_mul_star_self, star_sum, sum_mul_sum]
    rw [← map_sum, sum_comm (s := (univ : Finset L))]
    congr 1
    refine sum_congr rfl fun p _ => ?_
    rw [sum_comm (s := (univ : Finset L))]
    refine sum_congr rfl fun q _ => ?_
    rw [Fintype.sum_eq_single p.big fun l hl => by rw [if_neg (Ne.symm hl), zero_mul]]
    by_cases hpq : q.big = p.big
    · simp only [hpq, if_true, star_mul', star_star]; ring
    · simp [hpq, Ne.symm hpq]
  rw [hL, re_form_condExp, mul_sum]
  have hcol : ∀ l, lam * T.normSq (∑ k, ∑ i : Fin (a k l), ∑ x,
        ξ ⟨k, ⟨l, i⟩, x⟩ * star (y ⟨k, ⟨l, i⟩, x⟩))
      ≤ ∑ k, w k l * ∑ j : Fin (a k l), ∑ i : Fin (a k l),
          T.normSq (∑ x, ξ ⟨k, ⟨l, j⟩, x⟩ * star (y ⟨k, ⟨l, i⟩, x⟩)) := fun l =>
    column_normSq_le T (fun k => ((min (a k l) (n k) : ℕ) : R)) (ht l) hs (fun k => hw k l)
      (fun k => Nat.cast_nonneg _) hlam (h l) _ _
      (fun k => sum_nonneg fun _ _ => sum_nonneg fun _ _ => T.normSq_nonneg _) fun k =>
        normSq_trace_pairing_le T (a k l) (n k) (fun j x => ξ ⟨k, ⟨l, j⟩, x⟩)
          (fun i x => y ⟨k, ⟨l, i⟩, x⟩)
  refine (sum_le_sum fun l _ => hcol l).trans ?_
  rw [sum_comm]
  refine sum_le_sum fun k _ => ?_
  rw [Fintype.sum_sigma]
  refine sum_le_sum fun l _ => ?_
  rw [sum_comm, mul_sum]
  refine sum_le_sum fun i _ => ?_
  rw [Fintype.sum_sigma, mul_sum]
  exact single_le_sum (f := fun l' => ∑ j : Fin (a k l'),
      w k l' * T.normSq (∑ x, ξ ⟨k, ⟨l', j⟩, x⟩ * star (y ⟨k, ⟨l, i⟩, x⟩)))
    (fun l' _ => sum_nonneg fun j _ => mul_nonneg (hw0 k l') (T.normSq_nonneg _)) (mem_univ l)

omit [LinearOrder R] [IsStrictOrderedRing R] in
include T in
theorem ReIm.star_coe (r : R) : star (algebraMap R C r) = algebraMap R C r :=
  T.ext (T.re_star _) (by rw [T.im_star, T.im_coe, neg_zero])

/-- The inequality `E(Z) ⪰ λ Z` for Hermitian `Z ⪰ 0`. -/
theorem isPos_condExp_sub_smul {lam : R} {t : L → R} {s : K → R} {w : K → L → R} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l) (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l)
    {Z : Idx a n → Idx a n → C} (hZ : Z ∈ bigAlgebra C a n) (hpos : IsPos T Z) :
    IsPos T fun p q =>
      condExp (fun k l => algebraMap R C (w k l)) Z p q - algebraMap R C lam * Z p q := by
  set w' : K → L → C := fun k l => algebraMap R C (w k l) with hw'
  refine ⟨fun p q => ?_, fun y => ?_⟩
  · have h1 : condExp w' Z q p = star (condExp w' Z p q) := by
      simp only [condExp, incl, star_sum]
      refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => ?_
      rw [sum_comm]
      refine sum_congr rfl fun x _ => sum_congr rfl fun x' _ => ?_
      have : partialTrace w' Z k x' x = star (partialTrace w' Z k x x') := by
        simp only [partialTrace, star_sum]
        exact sum_congr rfl fun v _ => by rw [star_mul', hw', T.star_coe, ← hpos.1]
      rw [this]
      split_ifs <;> simp
    change condExp w' Z q p - algebraMap R C lam * Z q p
      = star (condExp w' Z p q - algebraMap R C lam * Z p q)
    rw [h1, hpos.1 p q, star_sub, star_mul', T.star_coe]
  · obtain ⟨m, c, d, B, hc, hd, hB⟩ := kernel_factor_hermitian T Z hpos.1 hpos.2
    have hB' : ∀ p q, algebraMap R C c * Z p q
        = ∑ i, algebraMap R C (d i) * (if p.big = q.big then B i p * star (B i q) else 0) :=
      fun p q => by
        by_cases hpq : p.big = q.big
        · simp only [if_pos hpq, hB]
        · simp only [if_neg hpq, hZ p q hpq, mul_zero, sum_const_zero]
    have hE : algebraMap R C c • condExpL w' Z
        = ∑ i, algebraMap R C (d i) • condExpL w' (fun p q => B i p * star (B i q)) := by
      rw [← map_smul, show algebraMap R C c • Z
          = ∑ i, algebraMap R C (d i) • (fun p q => B i p * star (B i q)) by
        funext p q; simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using hB p q, map_sum]
      simp only [map_smul]
    have hE' : ∀ p q, algebraMap R C c * condExp w' Z p q
        = ∑ i, algebraMap R C (d i) *
          condExp w' (fun p q => B i p * star (B i q)) p q := fun p q => by
      have := congrFun (congrFun hE p) q
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at this
      exact this
    refine nonneg_of_mul_nonneg_right (a := c) ?_ hc
    have e : algebraMap R C c * ∑ p, ∑ q, star (y p) * y q *
          (condExp w' Z p q - algebraMap R C lam * Z p q)
        = ∑ i, algebraMap R C (d i) *
          (∑ p, ∑ q, star (y p) * y q * condExp w' (fun p q => B i p * star (B i q)) p q
          - algebraMap R C lam *
            ∑ p, ∑ q, star (y p) * y q * (if p.big = q.big then B i p * star (B i q) else 0)) := by
      have e1 : ∀ p q, algebraMap R C c * (star (y p) * y q *
            (condExp w' Z p q - algebraMap R C lam * Z p q))
          = ∑ i, algebraMap R C (d i) *
            (star (y p) * y q * condExp w' (fun p q => B i p * star (B i q)) p q
            - algebraMap R C lam *
              (star (y p) * y q * (if p.big = q.big then B i p * star (B i q) else 0))) := by
        intro p q
        have h1 := hE' p q
        have h2 := hB' p q
        calc _ = star (y p) * y q * (algebraMap R C c * condExp w' Z p q)
              - algebraMap R C lam * (star (y p) * y q) * (algebraMap R C c * Z p q) := by ring
          _ = _ := by
              rw [h1, h2, mul_sum, mul_sum, ← sum_sub_distrib]
              exact sum_congr rfl fun i _ => by ring
      simp only [mul_sum, e1]
      rw [sum_congr rfl fun p _ => sum_comm, sum_comm]
      refine sum_congr rfl fun i _ => ?_
      simp only [← mul_sum, sum_sub_distrib]
    rw [← T.re_coe_mul, e, map_sum]
    refine sum_nonneg fun i _ => ?_
    rw [T.re_coe_mul, map_sub, T.re_coe_mul]
    exact mul_nonneg (hd i) (sub_nonneg.2 (rankOne_normSq_le T ht hs hw hlam h (B i) y))

/-- **`E(Z) ⪰ λ Z` for every `Z ⪰ 0` exactly when `λ Σ_k min(a_kl, n_k) s_k ≤ t_l` for every
`l`**, for matrices over `R[i]`, where `R` is any ordered commutative ring. -/
theorem isPos_condExp_sub_smul_iff {lam : R} {t : L → R} {s : K → R} {w : K → L → R}
    (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hw : ∀ k l, s k * w k l = t l) (hlam : 0 ≤ lam) :
    (∀ Z ∈ bigAlgebra C a n, IsPos T Z → IsPos T fun p q =>
        condExp (fun k l => algebraMap R C (w k l)) Z p q - algebraMap R C lam * Z p q) ↔
      ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : R) * s k ≤ t l := by
  refine ⟨fun h => le_of_condExp_ge ht hs hw fun ξ y hξ => ?_,
    fun h Z hZ hpos => isPos_condExp_sub_smul T ht hs hw hlam h hZ hpos⟩
  have h1 := (h (fun p q => algebraMap R C (ξ p) * star (algebraMap R C (ξ q))) (fun p q hpq => by
    change algebraMap R C (ξ p) * star (algebraMap R C (ξ q)) = 0
    rw [T.star_coe, ← map_mul, show ξ p * ξ q = 0 from hξ p q hpq, map_zero])
    ⟨fun p q => by rw [star_mul', star_star, mul_comm],
      fun y => by
        have : ∑ p, ∑ q, star (y p) * y q * (algebraMap R C (ξ p) * star (algebraMap R C (ξ q)))
            = star (∑ p, y p * star (algebraMap R C (ξ p))) *
              ∑ p, y p * star (algebraMap R C (ξ p)) := by
          rw [star_sum, sum_mul_sum]
          exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by rw [star_mul', star_star]; ring
        rw [this, T.re_star_mul_self]; exact T.normSq_nonneg _⟩).2 fun p => algebraMap R C (y p)
  have h2 := re_form_condExp T w (fun p => algebraMap R C (ξ p)) fun p => algebraMap R C (y p)
  have h3 : ∀ k (u v : Σ l : L, Fin (a k l)), T.normSq (∑ x, algebraMap R C (ξ ⟨k, v, x⟩) *
      star (algebraMap R C (y ⟨k, u, x⟩))) = (∑ x, ξ ⟨k, v, x⟩ * y ⟨k, u, x⟩) ^ 2 := fun k u v => by
    simp only [T.star_coe, ← map_mul, ← map_sum, ReIm.normSq, T.re_coe, T.im_coe]; ring
  simp only [h3] at h2
  rw [quadForm_condExp, ← h2]
  simp only [mul_sub, sum_sub_distrib, map_sub] at h1
  refine le_trans (le_of_eq ?_) (sub_nonneg.1 h1)
  simp only [T.star_coe, ← map_mul, ← map_sum, T.re_coe]
  rw [sq, sum_mul_sum, mul_sum]
  exact sum_congr rfl fun p _ => by
    rw [mul_sum]; exact sum_congr rfl fun q _ => by ring

/-- **Pimsner–Popa, Theorem 6.1.** Let `N ⊂ M` be finite-dimensional complex algebras with
embedding matrix `a`, let `N` have the blocks `M_{n_k}`, and let `t_l` be the traces of the
minimal projections of `M` and `s_k = Σ_l a_kl t_l` those of `N`. The largest `λ ≥ 0` with `E(Z) ⪰
λ Z` for every `Z ⪰ 0` in `M` is the inverse of `max_l Σ_k min(a_kl, n_k) s_k / t_l`.

Cited result: asens-1986-4-19-1-57-0#theorem:6.1 -/
theorem pimsner_popa_theorem_6_1 [Nonempty L] {t : L → ℝ} {s : K → ℝ} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, s k = ∑ l, (a k l : ℝ) * t l) (hn : ∀ k, 0 < n k) (hK : ∀ k, ∃ l, 0 < a k l)
    (hL : ∀ l, ∃ k, 0 < a k l) :
    IsGreatest {lam : ℝ | 0 ≤ lam ∧ ∀ Z ∈ bigAlgebra ℂ a n, IsPos ReIm.complex Z →
        IsPos ReIm.complex fun p q =>
          condExp (fun k l => ((t l / s k : ℝ) : ℂ)) Z p q - (lam : ℂ) * Z p q}
      (univ.sup' univ_nonempty fun l => ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k / t l)⁻¹ := by
  have hs0 : ∀ k, 0 < s k := fun k => by
    obtain ⟨l, hl⟩ := hK k
    rw [hs k]
    exact sum_pos' (fun l _ => mul_nonneg (Nat.cast_nonneg _) (ht l).le)
      ⟨l, mem_univ l, mul_pos (Nat.cast_pos.2 hl) (ht l)⟩
  have hiff : ∀ lam : ℝ, 0 ≤ lam → _ := fun lam h0 => isPos_condExp_sub_smul_iff (a := a) (n := n)
    ReIm.complex ht hs0 (w := fun k l => t l / s k) (fun k l => mul_div_cancel₀ _ (hs0 k).ne') h0
  set M := univ.sup' univ_nonempty fun l => ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k / t l with hM
  have hle : ∀ l, ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k / t l ≤ M := fun l =>
    le_sup' (fun l => ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k / t l) (mem_univ l)
  have hM0 : 0 < M := by
    obtain ⟨l⟩ := ‹Nonempty L›
    obtain ⟨k, hk⟩ := hL l
    refine lt_of_lt_of_le ?_ (hle l)
    exact sum_pos' (fun k _ => div_nonneg (mul_nonneg (Nat.cast_nonneg _) (hs0 k).le) (ht l).le)
      ⟨k, mem_univ k, div_pos (mul_pos (Nat.cast_pos.2 (lt_min hk (hn k))) (hs0 k)) (ht l)⟩
  refine ⟨⟨(inv_pos.2 hM0).le, (hiff _ (inv_pos.2 hM0).le).2 fun l => ?_⟩, fun lam ⟨h0, h⟩ => ?_⟩
  · have := hle l
    rw [← sum_div, div_le_iff₀ (ht l)] at this
    rwa [inv_mul_le_iff₀ hM0]
  · obtain ⟨l, -, hl⟩ := exists_mem_eq_sup' univ_nonempty
      fun l => ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k / t l
    have h1 := (hiff lam h0).1 h l
    rw [← hM, ← sum_div] at hl
    rw [← one_div, le_div_iff₀ hM0, hl, ← mul_div_assoc, div_le_one (ht l)]
    exact h1

end MathlibExt.PimsnerPopa
