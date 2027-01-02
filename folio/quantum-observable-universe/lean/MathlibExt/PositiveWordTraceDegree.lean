import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# The Markov trace of a positive braid word has degree equal to its crossing count

Let `T 0, T 1, …` satisfy the braid relations and `T i ^ 2 = h • T i + 1` in an `R`-algebra, and
let `τ` be a Markov trace with parameter `z`. For every positive word `w`, on any number of
strands, `τ (T_w)` has degree exactly `w.length` with positive leading coefficient, when `h` and
`z` have degree one with positive leading coefficient.

* `normal_form`: by braid moves alone, a positive word either contains a square `i i` or its
  largest letter at most once.
* `trace_degree`: the degree statement, for any notion of degree closed under the three rules in
  `DegreeRules`.
* `HasDegree` and `hasDegree_rules`: the notion meant, over any commutative ring with `q`, `h`, `z`
  and `q h = q² - 1`, `(q² + 1) z = q³`: after clearing powers of `q` and `q² + 1` the element is
  an integer polynomial in `q` with positive leading coefficient, of the right degree.
* `HasDegree.unique`: when `q` is transcendental over `ℤ` the degree is well defined.
* `fewest_crossings_least_degree`: so the word with fewest crossings has the least degree.
-/

set_option autoImplicit false

namespace PositiveWordTraceDegree

section Words

variable {H : Type*} [Monoid H] (T : ℕ → H)

/-- The product of the generators along a word. -/
def ev (w : List ℕ) : H := (w.map T).prod

@[simp] theorem ev_nil : ev T [] = 1 := rfl
@[simp] theorem ev_cons (i : ℕ) (w : List ℕ) : ev T (i :: w) = T i * ev T w := by simp [ev]
@[simp] theorem ev_append (v w : List ℕ) : ev T (v ++ w) = ev T v * ev T w := by simp [ev]

/-- All letters of the word are below `m`. -/
def Below (m : ℕ) (w : List ℕ) : Prop := ∀ i ∈ w, i < m

/-- The braid relations. -/
structure BraidRel : Prop where
  braid : ∀ i, T i * T (i + 1) * T i = T (i + 1) * T i * T (i + 1)
  far : ∀ i j, i + 2 ≤ j → T i * T j = T j * T i

/-- The word equals, by braid moves, a word of the same length containing a square. -/
def HasSquare (w : List ℕ) : Prop :=
  ∃ a b i, ev T w = ev T a * (T i * T i) * ev T b ∧ w.length = a.length + b.length + 2

/-- The word equals a word of the same length with letters below `k`. -/
def Lower (k : ℕ) (w : List ℕ) : Prop :=
  ∃ v, Below k v ∧ ev T w = ev T v ∧ w.length = v.length

/-- The word equals a word of the same length with the letter `k` once, all others below `k`. -/
def Once (k : ℕ) (w : List ℕ) : Prop :=
  ∃ a b, Below k a ∧ Below k b ∧ ev T w = ev T a * T k * ev T b ∧
    w.length = a.length + b.length + 1

variable {T}

theorem BraidRel.comm_word (hT : BraidRel T) {k : ℕ} {a : List ℕ} (ha : Below k a) :
    ev T a * T (k + 1) = T (k + 1) * ev T a := by
  induction a with
  | nil => simp
  | cons i a ih =>
    have hi : i < k := ha i (by simp)
    have := ih fun j hj => ha j (by simp [hj])
    rw [ev_cons, mul_assoc, this, ← mul_assoc, hT.far i (k + 1) (by omega), mul_assoc]

/-- By braid moves, a positive word contains a square or its top letter at most once. -/
theorem normal_form (hT : BraidRel T) :
    ∀ k (w : List ℕ), Below (k + 1) w → HasSquare T w ∨ Lower T k w ∨ Once T k w := by
  intro k
  induction k with
  | zero =>
    intro w hw
    match w, hw with
    | [], _ => exact Or.inr (Or.inl ⟨[], by simp [Below], rfl, rfl⟩)
    | [i], hw =>
      have : i = 0 := by have := hw i (by simp); omega
      subst this
      exact Or.inr (Or.inr ⟨[], [], by simp [Below], by simp [Below], by simp, rfl⟩)
    | i :: j :: w, hw =>
      have hi : i = 0 := by have := hw i (by simp); omega
      have hj : j = 0 := by have := hw j (by simp); omega
      subst hi; subst hj
      exact Or.inl ⟨[], w, 0, by simp [mul_assoc], by simp⟩
  | succ k ihk =>
    intro w hw
    induction w with
    | nil => exact Or.inr (Or.inl ⟨[], by simp [Below], rfl, rfl⟩)
    | cons c w ih =>
      have hc : c < k + 2 := hw c (by simp)
      rcases ih fun j hj => hw j (by simp [hj]) with
        ⟨a, b, i, h, hl⟩ | ⟨v, hv, h, hl⟩ | ⟨a, b, ha, hb, h, hl⟩
      · exact Or.inl ⟨c :: a, b, i, by simp [h, mul_assoc], by simp [hl]; omega⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hc with hc | hc
        · refine Or.inr (Or.inl ⟨c :: v, ?_, by simp [h], by simp [hl]⟩)
          intro j hj
          rcases List.mem_cons.mp hj with rfl | hj
          · exact hc
          · exact hv j hj
        · subst hc
          exact Or.inr (Or.inr ⟨[], v, by simp [Below], hv, by simp [h], by simp [hl]⟩)
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hc with hc | hc
        · refine Or.inr (Or.inr ⟨c :: a, b, ?_, hb, by simp [h, mul_assoc], by simp [hl]; omega⟩)
          intro j hj
          rcases List.mem_cons.mp hj with rfl | hj
          · exact hc
          · exact ha j hj
        · subst hc
          rcases ihk a ha with ⟨a', b', i, h', hl'⟩ | ⟨v, hv, h', hl'⟩ | ⟨a', b', ha', hb', h', hl'⟩
          · refine Or.inl ⟨(k + 1) :: a', b' ++ (k + 1) :: b, i, ?_, ?_⟩
            · simp [h, h', mul_assoc]
            · simp [hl, hl']; omega
          · refine Or.inl ⟨v, b, k + 1, ?_, ?_⟩
            · rw [ev_cons, h, h', ← mul_assoc, ← mul_assoc, ← hT.comm_word hv]
              simp [mul_assoc]
            · simp [hl, hl']
          · refine Or.inr (Or.inr ⟨a' ++ [k], k :: (b' ++ b), ?_, ?_, ?_, ?_⟩)
            · intro j hj
              rcases List.mem_append.mp hj with hj | hj
              · exact (ha' j hj).trans (Nat.lt_succ_self k)
              · simp at hj; omega
            · intro j hj
              rcases List.mem_cons.mp hj with rfl | hj
              · exact Nat.lt_succ_self _
              rcases List.mem_append.mp hj with hj | hj
              · exact (hb' j hj).trans (Nat.lt_succ_self k)
              · exact hb j hj
            · calc ev T ((k + 1) :: w)
                  = (T (k + 1) * ev T a') * T k * (ev T b' * T (k + 1)) * ev T b := by
                    rw [ev_cons, h, h']; simp only [mul_assoc]
                _ = ev T a' * (T (k + 1) * T k * T (k + 1)) * ev T b' * ev T b := by
                    rw [← hT.comm_word ha', hT.comm_word hb']; simp only [mul_assoc]
                _ = ev T (a' ++ [k]) * T (k + 1) * ev T (k :: (b' ++ b)) := by
                    rw [← hT.braid k]; simp [mul_assoc]
            · simp [hl, hl']; omega

end Words

section Trace

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H]

/-- A notion of "degree `d`, positive leading coefficient", with the quadratic parameter `h` and
the Markov parameter `z` of degree one. -/
structure DegreeRules (P : ℕ → R → Prop) (h z : R) : Prop where
  one : P 0 1
  mul : ∀ {d e x y}, P d x → P e y → P (d + e) (x * y)
  add : ∀ {d e x y}, P d x → P e y → e < d → P d (x + y)
  h : P 1 h
  z : P 1 z

/-- Generators of the Hecke algebra with a Markov trace, in the form used for words. -/
structure HeckeMarkov (T : ℕ → H) (h z : R) (τ : H →ₗ[R] R) : Prop extends BraidRel T where
  quad : ∀ i, T i * T i = h • T i + 1
  trace_one : τ 1 = 1
  markov : ∀ k a b, Below k a → Below k b →
    τ (ev T a * T k * ev T b) = z * τ (ev T a * ev T b)

/-- **The trace of a positive word has degree its crossing count**, on any number of strands. -/
theorem trace_degree {T : ℕ → H} {h z : R} {τ : H →ₗ[R] R} {P : ℕ → R → Prop}
    (hT : HeckeMarkov T h z τ) (hP : DegreeRules P h z) :
    ∀ (w : List ℕ), P w.length (τ (ev T w)) := by
  have main : ∀ n m (w : List ℕ), w.length = n → Below m w → P n (τ (ev T w)) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ihn =>
      have all : ∀ w : List ℕ, w.length < n → P w.length (τ (ev T w)) := fun w hw =>
        ihn w.length hw (w.sum + 1) w rfl fun i hi =>
          Nat.lt_succ_of_le (List.single_le_sum (by simp) i hi)
      intro m
      induction m with
      | zero =>
        intro w hn hw
        match w, hw with
        | [], _ => subst hn; simpa [hT.trace_one] using hP.one
        | i :: _, hw => exact absurd (hw i (by simp)) (by omega)
      | succ m ihm =>
        intro w hn hw
        rcases normal_form hT.toBraidRel m w hw with
          ⟨a, b, i, h', hl⟩ | ⟨v, hv, h', hl⟩ | ⟨a, b, ha, hb, h', hl⟩
        · have e : τ (ev T w) = h * τ (ev T (a ++ i :: b)) + τ (ev T (a ++ b)) := by
            rw [h', hT.quad]
            simp [mul_add, add_mul, mul_assoc]
          have h1 := hP.mul hP.h (all (a ++ i :: b) (by simp; omega))
          have h2 := all (a ++ b) (by simp; omega)
          rw [e]
          have hd : 1 + (a ++ i :: b).length = n := by simp; omega
          rw [hd] at h1
          exact hP.add h1 h2 (by simp; omega)
        · rw [h']; exact ihm v (by omega) hv
        · rw [h', hT.markov m a b ha hb, ← ev_append]
          have h1 := hP.mul hP.z (all (a ++ b) (by simp; omega))
          have hd : 1 + (a ++ b).length = n := by simp; omega
          rwa [hd] at h1
  exact fun w => main _ (w.sum + 1) w rfl fun i hi =>
    Nat.lt_succ_of_le (List.single_le_sum (by simp) i hi)

end Trace

section Degree

open Polynomial

variable {R : Type*} [CommRing R]

/-- After multiplying by `q ^ M * (q² + 1) ^ N` the element is an integer polynomial in `q` with
positive leading coefficient, of degree `d + M + 2 N`. -/
def HasDegree (q : R) (d : ℕ) (x : R) : Prop :=
  ∃ (M N : ℕ) (p : ℤ[X]), 0 < p.leadingCoeff ∧ p.natDegree = d + M + 2 * N ∧
    q ^ M * (q ^ 2 + 1) ^ N * x = aeval q p

/-- The clearing factor as a polynomial. -/
noncomputable def clear (M N : ℕ) : ℤ[X] := X ^ M * (X ^ 2 + 1) ^ N

theorem clear_monic (M N : ℕ) : (clear M N).Monic := by
  have : (X ^ 2 + 1 : ℤ[X]).Monic := by monicity!
  exact (monic_X_pow M).mul (this.pow N)

theorem clear_natDegree (M N : ℕ) : (clear M N).natDegree = M + 2 * N := by
  have h1 : (X ^ 2 + 1 : ℤ[X]).Monic := by monicity!
  have h2 : (X ^ 2 + 1 : ℤ[X]).natDegree = 2 := by compute_degree!
  rw [clear, (monic_X_pow M).natDegree_mul (h1.pow N), h1.natDegree_pow, h2, natDegree_X_pow,
    mul_comm N]

theorem natDegree_mul_clear {p : ℤ[X]} (hp : 0 < p.leadingCoeff) (M N : ℕ) :
    (p * clear M N).natDegree = p.natDegree + (M + 2 * N) := by
  rw [natDegree_mul (leadingCoeff_ne_zero.mp hp.ne') (clear_monic M N).ne_zero, clear_natDegree]

theorem aeval_clear (q : R) (M N : ℕ) : aeval q (clear M N) = q ^ M * (q ^ 2 + 1) ^ N := by
  simp [clear]

theorem hasDegree_rules {q h z : R} (hh : q * h = q ^ 2 - 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    DegreeRules (HasDegree q) h z where
  one := ⟨0, 0, 1, by simp, by simp, by simp⟩
  mul := by
    rintro d e x y ⟨M, N, p, hp, hd, hx⟩ ⟨M', N', p', hp', hd', hy⟩
    refine ⟨M + M', N + N', p * p', ?_, ?_, ?_⟩
    · rw [leadingCoeff_mul]; exact mul_pos hp hp'
    · rw [natDegree_mul (leadingCoeff_ne_zero.mp hp.ne') (leadingCoeff_ne_zero.mp hp'.ne'), hd,
        hd']
      ring
    · rw [map_mul, ← hx, ← hy]; ring
  add := by
    rintro d e x y ⟨M, N, p, hp, hd, hx⟩ ⟨M', N', p', hp', hd', hy⟩ hlt
    have n1 : (p * clear M' N').natDegree = d + (M + M') + 2 * (N + N') := by
      rw [natDegree_mul_clear hp, hd]
      ring
    have n2 : (p' * clear M N).natDegree = e + (M + M') + 2 * (N + N') := by
      rw [natDegree_mul_clear hp', hd']
      ring
    have hlt' : (p' * clear M N).natDegree < (p * clear M' N').natDegree := by omega
    refine ⟨M + M', N + N', p * clear M' N' + p' * clear M N, ?_, ?_, ?_⟩
    · rw [leadingCoeff_add_of_degree_lt' (degree_lt_degree hlt'),
        leadingCoeff_mul_monic (clear_monic _ _)]
      exact hp
    · rw [natDegree_add_eq_left_of_natDegree_lt hlt', n1]
    · simp only [map_add, map_mul, ← hx, ← hy, aeval_clear]; ring
  h := ⟨1, 0, X ^ 2 - 1, by
      rw [show (X ^ 2 - 1 : ℤ[X]).leadingCoeff = 1 from by
        have : (X ^ 2 - 1 : ℤ[X]).Monic := by monicity!
        exact this]
      norm_num, by compute_degree!, by simp [hh]⟩
  z := ⟨0, 1, X ^ 3, by simp, by simp, by simp [hz]⟩

/-- When `q` is transcendental over `ℤ` the degree is well defined. -/
theorem HasDegree.unique {q : R} (hq : Function.Injective (aeval q : ℤ[X] →ₐ[ℤ] R)) {d e : ℕ}
    {x : R} (h1 : HasDegree q d x) (h2 : HasDegree q e x) : d = e := by
  obtain ⟨M, N, p, hp, hd, hx⟩ := h1
  obtain ⟨M', N', p', hp', hd', hy⟩ := h2
  have key : p * clear M' N' = p' * clear M N := by
    apply hq
    simp only [map_mul, ← hx, ← hy, aeval_clear]; ring
  have := congrArg natDegree key
  rw [natDegree_mul_clear hp, natDegree_mul_clear hp', hd, hd'] at this
  omega

/-- **Fewest crossings is least degree** on every set of positive words. -/
theorem fewest_crossings_least_degree {H : Type*} [Ring H] [Algebra R H] {T : ℕ → H} {q h z : R}
    {τ : H →ₗ[R] R} (hT : HeckeMarkov T h z τ) (hh : q * h = q ^ 2 - 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) (hq : Function.Injective (aeval q : ℤ[X] →ₐ[ℤ] R))
    (F : Set (List ℕ)) {w : List ℕ} :
    (∀ v ∈ F, w.length ≤ v.length) ↔
      ∀ v ∈ F, ∀ d e, HasDegree q d (τ (ev T w)) → HasDegree q e (τ (ev T v)) → d ≤ e := by
  have key := trace_degree hT (hasDegree_rules hh hz)
  constructor
  · intro H v hv d e hd he
    rw [hd.unique hq (key w), he.unique hq (key v)]
    exact H v hv
  · intro H v hv
    exact H v hv _ _ (key w) (key v)

end Degree

end PositiveWordTraceDegree
