import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The degree of isospin times spin counts crossings

A closed braid of a rank-two strand is a sum over states. Each crossing is passed or cut by a cup
after a cap, and a closed loop has the value `v² + v⁻²`, where `v² = q`. Here the diagram enters only
through the number of loops `L s` of the state in which the crossings of `s` are cut.

* `Top F n r`: the top power of `F` is `n`, with coefficient `r` (possibly zero).
* `top_sum`: the top power of the state sum is `c + 2 L ∅`, if each first cut joins two loops.
* `degree_eq`: the state sum times its mirror image has the degree `2 (c + a + b)` in `v`.
* `degree_le`: without the condition on the first cut this is an upper bound.
* `fewest_iff`: if `a + b = c + 2 k`, least degree is fewest crossings at equal `k`.

Audit: `docs/audits/2027-01-02-q-ilp-from-the-action.md`.
-/

open LaurentPolynomial

namespace QOU.Nuclear.StateSumDegree

variable {R : Type*} [CommRing R]

/-- A polynomial in `v⁻¹`. -/
noncomputable def low : Polynomial R →+* R[T;T⁻¹] :=
  (invert (R := R)).toRingEquiv.toRingHom.comp Polynomial.toLaurent

theorem low_X_pow (k : ℕ) : low (R := R) (Polynomial.X ^ k) = T (-k) := by simp [low]

theorem low_C (r : R) : low (Polynomial.C r) = C r := by simp [low]

/-- No power of `F` is above `n`, and `r` is the coefficient at `n`: `F` is `v ^ n` times a
polynomial in `v⁻¹` with constant term `r`. -/
def Top (F : R[T;T⁻¹]) (n : ℤ) (r : R) : Prop :=
  ∃ P : Polynomial R, P.coeff 0 = r ∧ F = T n * low P

theorem Top.mul {F G : R[T;T⁻¹]} {n m : ℤ} {r s : R} (hF : Top F n r) (hG : Top G m s) :
    Top (F * G) (n + m) (r * s) := by
  obtain ⟨P, hP, rfl⟩ := hF
  obtain ⟨Q, hQ, rfl⟩ := hG
  exact ⟨P * Q, by rw [Polynomial.mul_coeff_zero, hP, hQ], by rw [map_mul, T_add]; ring⟩

theorem Top.add {F G : R[T;T⁻¹]} {n : ℤ} {r s : R} (hF : Top F n r) (hG : Top G n s) :
    Top (F + G) n (r + s) := by
  obtain ⟨P, hP, rfl⟩ := hF
  obtain ⟨Q, hQ, rfl⟩ := hG
  exact ⟨P + Q, by rw [Polynomial.coeff_add, hP, hQ], by rw [map_add, mul_add]⟩

theorem Top.mono {F : R[T;T⁻¹]} {n m : ℤ} {r : R} (h : Top F n r) (hm : n < m) : Top F m 0 := by
  obtain ⟨P, _, rfl⟩ := h
  obtain ⟨k, hk⟩ : ∃ k : ℕ, m = n + (k + 1 : ℕ) := ⟨(m - n - 1).toNat, by omega⟩
  refine ⟨Polynomial.X ^ (k + 1) * P, by simp [pow_succ', mul_assoc], ?_⟩
  rw [map_mul, low_X_pow, hk, ← mul_assoc, ← T_add, add_neg_cancel_right]

theorem top_T (n : ℤ) : Top (T n : R[T;T⁻¹]) n 1 := ⟨1, by simp, by simp⟩

theorem top_C (r : R) : Top (C r : R[T;T⁻¹]) 0 r :=
  ⟨Polynomial.C r, Polynomial.coeff_C_zero, by rw [low_C, T_zero, one_mul]⟩

theorem top_one : Top (1 : R[T;T⁻¹]) 0 1 := ⟨1, by simp, by simp⟩

theorem top_loop : Top (T 2 + T (-2) : R[T;T⁻¹]) 2 1 := by
  simpa using (top_T (R := R) 2).add ((top_T (R := R) (-2)).mono (by norm_num))

theorem Top.pow {F : R[T;T⁻¹]} {n : ℤ} (h : Top F n 1) (k : ℕ) : Top (F ^ k) (k * n) 1 := by
  induction k with
  | zero => simpa using top_one
  | succ k ih =>
    have := ih.mul h
    rw [one_mul, ← pow_succ] at this
    have e : ((k + 1 : ℕ) : ℤ) * n = k * n + n := by push_cast; ring
    rwa [e]

theorem top_sum_zero {ι : Type*} (s : Finset ι) (f : ι → R[T;T⁻¹]) (n : ℤ)
    (h : ∀ i ∈ s, Top (f i) n 0) : Top (∑ i ∈ s, f i) n 0 := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨0, by simp, by simp⟩
  | cons i s hi ih =>
    rw [Finset.sum_cons]
    simpa using (h i (by simp)).add (ih fun j hj => h j (by simp [hj]))

theorem Top.coeff {F : R[T;T⁻¹]} {n : ℤ} {r : R} (h : Top F n r) :
    F.coeff n = r ∧ ∀ e, n < e → F.coeff e = 0 := by
  obtain ⟨P, hP, rfl⟩ := h
  have key : ∀ e : ℤ, (T n * low P : R[T;T⁻¹]).coeff e = (Polynomial.toLaurent P).coeff (n - e) := by
    intro e
    have : (T n * low P : R[T;T⁻¹]).coeff e = (low P).coeff (-n + e) := by
      have := AddMonoidAlgebra.coeff_single_mul_apply (low P) (1 : R) n e
      rwa [one_mul] at this
    rw [this]
    simp [low, sub_eq_add_neg, add_comm]
  refine ⟨?_, fun e he => ?_⟩
  · rw [key, sub_self, ← hP]
    have := Finsupp.mapDomain_apply_of_injective (f := ((↑) : ℕ → ℤ)) Nat.cast_injective
      P.toFinsupp.coeff 0
    have e : P.toFinsupp.coeff 0 = P.coeff 0 := rfl
    rw [e] at this
    simpa [Polynomial.toLaurent_apply] using this
  · rw [key]
    have : (n - e) ∉ (Polynomial.toLaurent P).coeff.support := by
      rw [LaurentPolynomial.support_coeff_toLaurent]
      simp only [Finset.mem_map, not_exists, not_and]
      intro k _ hk
      have : ((k : ℕ) : ℤ) = n - e := by simpa using hk
      omega
    simpa using this

/-- A nonzero top coefficient gives the degree. -/
theorem Top.degree {F : R[T;T⁻¹]} {n : ℤ} {r : R} (h : Top F n r) (hr : r ≠ 0) :
    F.degree = n := by
  obtain ⟨h1, h2⟩ := h.coeff
  refine le_antisymm (Finset.max_le fun e he => ?_) (Finset.le_max ?_)
  · by_contra hc
    exact (Finsupp.mem_support_iff.mp he) (h2 e (by simpa using hc))
  · exact Finsupp.mem_support_iff.mpr (by rwa [h1])

theorem Top.degree_le {F : R[T;T⁻¹]} {n : ℤ} {r : R} (h : Top F n r) : F.degree ≤ n := by
  refine Finset.max_le fun e he => ?_
  by_contra hc
  exact (Finsupp.mem_support_iff.mp he) (h.coeff.2 e (by simpa using hc))

section States

variable {K : Type*} [Fintype K] [DecidableEq K]

/-- The state sum without framing: a crossing is `v` times one of its two choices minus `v⁻¹` times
the other. `L s` is the number of loops when the crossings in `s` take the second choice, called *cut*
here. For a negative crossing the second choice is to pass. -/
noncomputable def stateSum (R : Type*) [CommRing R] (L : Finset K → ℕ) : R[T;T⁻¹] :=
  ∑ s : Finset K, C ((-1) ^ s.card) * (T (Fintype.card K - 2 * s.card) * (T 2 + T (-2)) ^ L s)

omit [DecidableEq K] in
theorem top_term (L : Finset K → ℕ) (s : Finset K) :
    Top (C ((-1) ^ s.card) * (T (Fintype.card K - 2 * s.card) * (T 2 + T (-2)) ^ L s) : R[T;T⁻¹])
      (Fintype.card K - 2 * s.card + L s * 2) ((-1) ^ s.card) := by
  have hC := top_C ((-1 : R) ^ s.card)
  simpa using hC.mul ((top_T (R := R) _).mul (top_loop.pow (L s)))

/-- One more cut changes the number of loops by at most one. -/
def Steps (L : Finset K → ℕ) : Prop :=
  ∀ s k, k ∉ s → L (insert k s) ≤ L s + 1 ∧ L s ≤ L (insert k s) + 1

/-- The first cut always joins two loops. -/
def Adequate (L : Finset K → ℕ) : Prop := ∀ k, L {k} + 1 = L ∅

omit [Fintype K] in
theorem loops_le {L : Finset K → ℕ} (h : Steps L) (s : Finset K) : L s ≤ L ∅ + s.card := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert k s hk ih =>
    have := (h s k hk).1
    rw [Finset.card_insert_of_notMem hk]; omega

omit [Fintype K] in
theorem loops_lt {L : Finset K → ℕ} (h : Steps L) (ha : Adequate L) (s : Finset K)
    (hs : s.Nonempty) : L s + 2 ≤ L ∅ + s.card := by
  induction hs using Finset.Nonempty.cons_induction with
  | singleton k => have := ha k; simp; omega
  | cons k s hk _ ih =>
    have := (h s k hk).1
    rw [Finset.card_cons, Finset.cons_eq_insert]; omega

/-- **The top power**, for a state sum in which each first cut joins two loops. -/
theorem top_sum {L : Finset K → ℕ} (h : Steps L) (ha : Adequate L) :
    Top (stateSum R L) (Fintype.card K + 2 * L ∅) 1 := by
  rw [stateSum, ← Finset.add_sum_erase _ _ (Finset.mem_univ ∅)]
  have h0 := top_term (R := R) L ∅
  have e : (Fintype.card K : ℤ) - 2 * (∅ : Finset K).card + L ∅ * 2
      = Fintype.card K + 2 * L ∅ := by simp; ring
  rw [e] at h0
  have h1 : Top (∑ s ∈ Finset.univ.erase (∅ : Finset K), (C ((-1) ^ s.card) *
      (T (Fintype.card K - 2 * s.card) * (T 2 + T (-2)) ^ L s) : R[T;T⁻¹]))
      (Fintype.card K + 2 * L ∅) 0 := by
    refine top_sum_zero _ _ _ fun s hs => (top_term L s).mono ?_
    have := loops_lt h ha s (Finset.nonempty_of_ne_empty (Finset.ne_of_mem_erase hs))
    omega
  simpa using h0.add h1

theorem Top.weaken {F : R[T;T⁻¹]} {n m : ℤ} {r : R} (h : Top F n r) (hm : n ≤ m) :
    ∃ r', Top F m r' := by
  rcases hm.eq_or_lt with rfl | hm
  · exact ⟨r, h⟩
  · exact ⟨0, h.mono hm⟩

theorem top_sum_le {L : Finset K → ℕ} (h : Steps L) :
    ∃ r, Top (stateSum R L) (Fintype.card K + 2 * L ∅) r := by
  have key : ∀ t : Finset (Finset K), ∃ r, Top (∑ s ∈ t, (C ((-1) ^ s.card) *
      (T (Fintype.card K - 2 * s.card) * (T 2 + T (-2)) ^ L s) : R[T;T⁻¹]))
      (Fintype.card K + 2 * L ∅) r := by
    intro t
    induction t using Finset.cons_induction with
    | empty => exact ⟨0, 0, by simp, by simp⟩
    | cons s t hs ih =>
      obtain ⟨r, hr⟩ := ih
      have := loops_le h s
      obtain ⟨r', hr'⟩ := (top_term (R := R) L s).weaken
        (m := Fintype.card K + 2 * L ∅) (by omega)
      rw [Finset.sum_cons]
      exact ⟨_, hr'.add hr⟩
  exact key _

/-- **The mirror image** cuts what was passed and passes what was cut, up to a sign. -/
theorem mirror (L : Finset K → ℕ) :
    invert (stateSum R L) = C ((-1) ^ Fintype.card K) * stateSum R fun s => L sᶜ := by
  rw [stateSum, stateSum, map_sum, Finset.mul_sum]
  refine Finset.sum_nbij' (fun s => sᶜ) (fun s => sᶜ) (by simp) (by simp) (by simp) (by simp) ?_
  intro s _
  have hc := Finset.card_compl_add_card s
  have h1 : ((-1 : R) ^ s.card) = (-1) ^ Fintype.card K * (-1) ^ sᶜ.card := by
    rw [← hc, pow_add, mul_comm ((-1 : R) ^ sᶜ.card), mul_assoc, ← mul_pow]; simp
  have h2 : -((Fintype.card K : ℤ) - 2 * s.card) = Fintype.card K - 2 * sᶜ.card := by
    rw [← hc]; push_cast; ring
  rw [map_mul, map_mul, map_pow (invert (R := R)), map_add, invert_T, invert_T, invert_T, invert_C, h1, h2,
    compl_compl, neg_neg, add_comm (T (-2)), map_mul]
  ring

theorem Steps.compl {L : Finset K → ℕ} (h : Steps L) : Steps fun s => L sᶜ := by
  intro s k hk
  have e : sᶜ = insert k (insert k s)ᶜ := by
    ext x; by_cases hx : x = k <;> simp [hx, hk]
  have := h (insert k s)ᶜ k (by simp)
  rw [← e] at this
  exact ⟨this.2, this.1⟩

/-- **The degree of isospin times spin.** `w` is the framing exponent: it drops out. With `v² = q`
this is the degree `c + a + b` in `q`, for `a` and `b` the loops of the two extreme states. -/
theorem degree_eq [Nontrivial R] {L : Finset K → ℕ} (h : Steps L) (ha : Adequate L)
    (hb : Adequate fun s => L sᶜ) (w : ℤ) :
    ((T w * stateSum R L) * invert (T w * stateSum R L)).degree
      = ((2 * (Fintype.card K + L ∅ + L Finset.univ) : ℤ) : WithBot ℤ) := by
  have h1 := top_sum (R := R) h ha
  have h2 := top_sum (R := R) h.compl hb
  have hC := top_C ((-1 : R) ^ Fintype.card K)
  have h3 := h1.mul (hC.mul h2)
  have e : (T w * stateSum R L) * invert (T w * stateSum R L)
      = stateSum R L * (C ((-1) ^ Fintype.card K) * stateSum R fun s => L sᶜ) := by
    rw [map_mul, invert_T, mirror]
    have : (T w * T (-w) : R[T;T⁻¹]) = 1 := by rw [← T_add, add_neg_cancel, T_zero]
    linear_combination (stateSum R L * (C ((-1) ^ Fintype.card K) * stateSum R fun s => L sᶜ)) * this
  have n : (Fintype.card K + 2 * L ∅ + (0 + (Fintype.card K + 2 * L (∅ : Finset K)ᶜ)) : ℤ)
      = 2 * (Fintype.card K + L ∅ + L Finset.univ) := by rw [Finset.compl_empty]; ring
  rw [e, ← n]
  refine h3.degree ?_
  rcases neg_one_pow_eq_or R (Fintype.card K) with h | h <;> simp [h]

/-- **The bound**, for every diagram. -/
theorem degree_le {L : Finset K → ℕ} (h : Steps L) (w : ℤ) :
    ((T w * stateSum R L) * invert (T w * stateSum R L)).degree
      ≤ ((2 * (Fintype.card K + L ∅ + L Finset.univ) : ℤ) : WithBot ℤ) := by
  obtain ⟨r, h1⟩ := top_sum_le (R := R) h
  obtain ⟨r', h2⟩ := top_sum_le (R := R) h.compl
  have hC := top_C ((-1 : R) ^ Fintype.card K)
  have h3 := h1.mul (hC.mul h2)
  have e : (T w * stateSum R L) * invert (T w * stateSum R L)
      = stateSum R L * (C ((-1) ^ Fintype.card K) * stateSum R fun s => L sᶜ) := by
    rw [map_mul, invert_T, mirror]
    have : (T w * T (-w) : R[T;T⁻¹]) = 1 := by rw [← T_add, add_neg_cancel, T_zero]
    linear_combination (stateSum R L * (C ((-1) ^ Fintype.card K) * stateSum R fun s => L sᶜ)) * this
  have n : (Fintype.card K + 2 * L ∅ + (0 + (Fintype.card K + 2 * L (∅ : Finset K)ᶜ)) : ℤ)
      = 2 * (Fintype.card K + L ∅ + L Finset.univ) := by rw [Finset.compl_empty]; ring
  rw [e, ← n]
  exact h3.degree_le

/-- One trace alone: its degree keeps the framing `w` and sees one extreme state only. -/
theorem one_trace [Nontrivial R] {L : Finset K → ℕ} (h : Steps L) (ha : Adequate L) (w : ℤ) :
    (T w * stateSum R L).degree = ((w + (Fintype.card K + 2 * L ∅) : ℤ) : WithBot ℤ) := by
  refine ((top_T (R := R) w).mul (top_sum h ha)).degree (by simp)

/-- The conditions hold for the two crossings of the closed braid `σ²`, the Hopf link: the states with
no cut and with two cuts have two loops, those with one cut have one. Here `a + b = c + 2`. -/
theorem hopf : let L : Finset (Fin 2) → ℕ := fun s => if s.card = 1 then 1 else 2
    Steps L ∧ Adequate L ∧ (Adequate fun s => L sᶜ) ∧ L ∅ + L Finset.univ = Fintype.card (Fin 2) + 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [Steps, Adequate] <;> decide

end States

/-- **Least degree is fewest crossings.** Two diagrams with `c`, `c'` crossings, the same number `k`
of pieces, and extreme states with `a + b = c + 2 k` loops. -/
theorem fewest_iff {c c' k a b a' b' : ℤ} (h : a + b = c + 2 * k) (h' : a' + b' = c' + 2 * k) :
    2 * (c + a + b) ≤ 2 * (c' + a' + b') ↔ c ≤ c' := by
  constructor <;> intro _ <;> linarith

end QOU.Nuclear.StateSumDegree
