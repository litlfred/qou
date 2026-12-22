import Mathlib.Tactic
import QOU.BraidsAndKnots.WeakDoubletRankNaturality

/-!
# Fibre rank two from polynomial growth of the simple fibres

Let `τ` be a fibre functor on the Temperley–Lieb category of the fundamental
object `V = V₁`, with `τ(V) ≅ Rⁿ` free of rank `n` over a nonzero commutative
ring. The simple objects `V_k` satisfy the categorical Clebsch–Gordan rule
`V₁ ⊗ V_{k+1} ≅ V_k ⊕ V_{k+2}`, `V₀ = 𝟙`. An additive strong monoidal functor
carries it to ranks, so `d k := rank τ(V_k)` satisfies

  `d 0 = 1`, `d 1 = n`, `d (k + 2) = n * d (k + 1) - d k`.

This file proves, with no parameter `q`, no classical limit and no real
numbers:

* `two_le_of_nonneg` : ranks are non-negative, so `2 ≤ n`;
* `eq_succ_of_two` : if `n = 2` then `d k = k + 1` for every `k`;
* `two_pow_le_of_three_le` : if `3 ≤ n` then `2 ^ k ≤ d k` for every `k`;
* `eq_two_of_polyBounded` : if `d` is bounded by a polynomial in `k`,
  then `n = 2`;
* `polyBounded_iff_eq_two` : for non-negative ranks, polynomial growth holds
  exactly when `n = 2`.

The rank recurrence is the input (`FibreRanks`); deriving it from a model is
the Clebsch–Gordan rule of the category and the additivity and monoidality of
`τ`. Polynomial growth is a hypothesis: it is not derived here.
-/

namespace QOU.BraidsAndKnots.FibreRankGrowth

/-- The fibre ranks `d k = rank τ(V_k)` of the simple objects, as forced by
the Clebsch–Gordan rule `V₁ ⊗ V_{k+1} ≅ V_k ⊕ V_{k+2}` and `τ(𝟙) ≅ R`. -/
structure FibreRanks (n : ℤ) (d : ℕ → ℤ) : Prop where
  zero : d 0 = 1
  one : d 1 = n
  step : ∀ k, d (k + 2) = n * d (k + 1) - d k

/-- Polynomial growth: some `C` and `m` bound every rank by `C (k + 1)^m`. -/
def PolyBounded (d : ℕ → ℤ) : Prop :=
  ∃ C m : ℕ, ∀ k, d k ≤ (C : ℤ) * ((k : ℤ) + 1) ^ m

variable {n : ℤ} {d : ℕ → ℤ}

/-- Non-negative ranks force `2 ≤ n`: for `n = 0` the rank of `V₂` would be
`-1`, for `n = 1` the rank of `V₃` would be `-1`. -/
theorem two_le_of_nonneg (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) : 2 ≤ n := by
  by_contra hn
  have h1 := hd 1
  rw [h.one] at h1
  have h2 := h.step 0
  have h3 := h.step 1
  rw [h.zero, h.one] at h2
  rw [h2, h.one] at h3
  have hn0 : n = 0 ∨ n = 1 := by omega
  rcases hn0 with rfl | rfl
  · have := hd 2; rw [h2] at this; norm_num at this
  · have := hd 3; rw [h3] at this; norm_num at this

/-- At `n = 2` the rank of `V_k` is `k + 1`. -/
theorem eq_succ_of_two (h : FibreRanks 2 d) (k : ℕ) : d k = (k : ℤ) + 1 := by
  have key : ∀ k : ℕ, d k = (k : ℤ) + 1 ∧ d (k + 1) = (k : ℤ) + 2 := by
    intro k
    induction k with
    | zero => exact ⟨by simp [h.zero], by simp [h.one]⟩
    | succ j ih =>
      refine ⟨by rw [ih.2]; push_cast; ring, ?_⟩
      rw [h.step j, ih.1, ih.2]; push_cast; ring
  exact (key k).1

/-- For `3 ≤ n` each rank at least doubles the previous one. -/
theorem double_of_three_le (h : FibreRanks n d) (hn : 3 ≤ n) (k : ℕ) :
    0 < d k ∧ 2 * d k ≤ d (k + 1) := by
  induction k with
  | zero => exact ⟨by rw [h.zero]; norm_num, by rw [h.zero, h.one]; omega⟩
  | succ j ih =>
    obtain ⟨hpos, hdbl⟩ := ih
    have hpos' : 0 < d (j + 1) := by omega
    refine ⟨hpos', ?_⟩
    rw [h.step j]
    nlinarith

/-- For `3 ≤ n` the ranks grow at least like `2 ^ k`. -/
theorem two_pow_le_of_three_le (h : FibreRanks n d) (hn : 3 ≤ n) (k : ℕ) :
    (2 : ℤ) ^ k ≤ d k := by
  induction k with
  | zero => rw [h.zero]; norm_num
  | succ j ih =>
    have := (double_of_three_le h hn j).2
    rw [pow_succ]; linarith

/-- An affine function of `t` is eventually below `2 ^ t`. -/
theorem exists_affine_lt_two_pow (a b : ℕ) : ∃ t : ℕ, a + b * t < 2 ^ t := by
  set s := a + 2 * b + 1 with hs
  refine ⟨2 * s, ?_⟩
  have h1 : s < 2 ^ s := Nat.lt_two_pow_self
  have h2 : 2 ^ (2 * s) = 2 ^ s * 2 ^ s := by rw [two_mul, pow_add]
  rw [h2]
  have h3 : (s + 1) * (s + 1) ≤ 2 ^ s * 2 ^ s := Nat.mul_le_mul h1 h1
  nlinarith

/-- Every polynomial bound `C (k + 1)^m` is beaten by `2 ^ k` at some `k`. -/
theorem exists_poly_lt_two_pow (C m : ℕ) : ∃ k : ℕ, C * (k + 1) ^ m < 2 ^ k := by
  obtain ⟨t, ht⟩ := exists_affine_lt_two_pow (C + 1) m
  have hpos : 0 < 2 ^ t := Nat.pos_of_ne_zero (by positivity)
  refine ⟨2 ^ t - 1, ?_⟩
  have hk : 2 ^ t - 1 + 1 = 2 ^ t := Nat.sub_add_cancel hpos
  rw [hk, ← pow_mul]
  have hC : C < 2 ^ C := Nat.lt_two_pow_self
  have hle : C + t * m ≤ 2 ^ t - 1 := by
    have : C + t * m < 2 ^ t := by nlinarith
    omega
  calc C * 2 ^ (t * m) < 2 ^ C * 2 ^ (t * m) :=
        Nat.mul_lt_mul_of_pos_right hC (by positivity)
    _ = 2 ^ (C + t * m) := by rw [pow_add]
    _ ≤ 2 ^ (2 ^ t - 1) := Nat.pow_le_pow_right (by norm_num) hle

/-- **Rank two from polynomial growth.** If the fibre ranks of the simple
objects are non-negative and bounded by a polynomial in `k`, the fundamental
fibre has rank two. No `q`, no classical limit, no inner product. -/
theorem eq_two_of_polyBounded (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k)
    (hpoly : PolyBounded d) : n = 2 := by
  have h2 := two_le_of_nonneg h hd
  by_contra hne
  have h3 : 3 ≤ n := by omega
  obtain ⟨C, m, hb⟩ := hpoly
  obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
  have hlow := two_pow_le_of_three_le h h3 k
  have hup := hb k
  have hk' : ((C : ℤ) * ((k : ℤ) + 1) ^ m) < (2 : ℤ) ^ k := by exact_mod_cast hk
  linarith

/-- At `n = 2` the ranks are polynomially bounded (by `k + 1`). -/
theorem polyBounded_of_two (h : FibreRanks 2 d) : PolyBounded d :=
  ⟨1, 1, fun k => by rw [eq_succ_of_two h k]; simp⟩

/-- For non-negative ranks, polynomial growth holds exactly at `n = 2`. -/
theorem polyBounded_iff_eq_two (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    PolyBounded d ↔ n = 2 := by
  refine ⟨eq_two_of_polyBounded h hd, ?_⟩
  rintro rfl
  exact polyBounded_of_two h

/-- The rank sequence exists for every `n`: the recurrence alone (the
categorical data) does not select `n`. For `n ≥ 2` it is non-negative, so
it is the rank sequence of a Bichon fibre functor of rank `n`. -/
def ranks (n : ℤ) : ℕ → ℤ
  | 0 => 1
  | 1 => n
  | k + 2 => n * ranks n (k + 1) - ranks n k

theorem ranks_fibreRanks (n : ℤ) : FibreRanks n (ranks n) :=
  ⟨rfl, rfl, fun _ => rfl⟩

/-- For every `n ≥ 2` the rank sequence is non-negative and non-decreasing,
so non-negativity alone does not force `n = 2`. -/
theorem ranks_mono_of_two_le (hn : 2 ≤ n) (k : ℕ) :
    0 ≤ ranks n k ∧ ranks n k ≤ ranks n (k + 1) := by
  induction k with
  | zero => exact ⟨by simp [ranks], by simp [ranks]; omega⟩
  | succ j ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨by omega, ?_⟩
    show ranks n (j + 1) ≤ n * ranks n (j + 1) - ranks n j
    nlinarith

theorem ranks_nonneg_of_two_le (hn : 2 ≤ n) (k : ℕ) : 0 ≤ ranks n k :=
  (ranks_mono_of_two_le hn k).1

/-- Rank three is consistent with every categorical rank count and with
non-negativity, and it is excluded only by the growth hypothesis. -/
theorem rank_three_not_polyBounded : ¬ PolyBounded (ranks 3) := by
  intro hp
  have := eq_two_of_polyBounded (ranks_fibreRanks 3)
    (ranks_nonneg_of_two_le (by norm_num)) hp
  norm_num at this

/-! ### From the Clebsch–Gordan rule to the rank recurrence

An abstract rank datum: a type of objects with tensor product, direct sum,
unit and an isomorphism relation, and a rank that is invariant under
isomorphism, additive and multiplicative, with rank one on the unit. This is
what an additive strong monoidal fibre functor to free modules over a nonzero
commutative ring gives. With the Clebsch–Gordan isomorphisms for the simple
objects `V k` it yields `FibreRanks`. -/

/-- Rank data of an additive strong monoidal functor, on an abstract type of
objects. -/
structure RankDatum (Obj : Type*) where
  tensor : Obj → Obj → Obj
  sum : Obj → Obj → Obj
  unit : Obj
  Iso : Obj → Obj → Prop
  rank : Obj → ℤ
  rank_iso : ∀ {X Y}, Iso X Y → rank X = rank Y
  rank_tensor : ∀ X Y, rank (tensor X Y) = rank X * rank Y
  rank_sum : ∀ X Y, rank (sum X Y) = rank X + rank Y
  rank_unit : rank unit = 1

/-- The Clebsch–Gordan rule for a family of simple objects:
`V 0 ≅ 𝟙` and `V 1 ⊗ V (k+1) ≅ V k ⊕ V (k+2)`. -/
structure ClebschGordan {Obj : Type*} (D : RankDatum Obj) (V : ℕ → Obj) : Prop where
  zero : D.Iso (V 0) D.unit
  step : ∀ k, D.Iso (D.tensor (V 1) (V (k + 1))) (D.sum (V k) (V (k + 2)))

/-- **Clebsch–Gordan gives the rank recurrence.** -/
theorem fibreRanks_of_clebschGordan {Obj : Type*} (D : RankDatum Obj) (V : ℕ → Obj)
    (hCG : ClebschGordan D V) : FibreRanks (D.rank (V 1)) (fun k => D.rank (V k)) where
  zero := by rw [D.rank_iso hCG.zero, D.rank_unit]
  one := rfl
  step k := by
    have h := D.rank_iso (hCG.step k)
    rw [D.rank_tensor, D.rank_sum] at h
    linarith

/-- **Rank two from the Clebsch–Gordan rule and polynomial growth.** -/
theorem rank_two_of_clebschGordan {Obj : Type*} (D : RankDatum Obj) (V : ℕ → Obj)
    (hCG : ClebschGordan D V) (hd : ∀ k, 0 ≤ D.rank (V k))
    (hpoly : PolyBounded (fun k => D.rank (V k))) : D.rank (V 1) = 2 :=
  eq_two_of_polyBounded (fibreRanks_of_clebschGordan D V hCG) hd hpoly

/-! ### Growth gives rank-naturality

Under polynomial growth, with the antisymmetric channel of rank one (the
volume axiom) and the two channels spanning `τ(V) ⊗ τ(V)`, the channel
ranks are those of a symmetry, so every block stated under
`RankNaturality` holds under the growth hypothesis. -/

theorem rankNaturality_of_polyBounded {n s : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) (hpoly : PolyBounded d)
    (hspan : s + 1 = n ^ 2) :
    QOU.BraidsAndKnots.WeakDoublet.RankNaturality n s 1 := by
  have h2 : (n : ℤ) = 2 := eq_two_of_polyBounded h hd hpoly
  have hn : n = 2 := by exact_mod_cast h2
  subst hn
  have hs : s = 3 := by omega
  subst hs
  exact ⟨by norm_num, by norm_num⟩

/-- **Named choice N46 (`conj:fibre-polynomial-growth`) as a carrier class.**
`FibrePolynomialGrowth n d` is the premise that the fibre ranks `d k = rank τ(V_k)`
of a fibre functor with `τ(V) ≅ Rⁿ` follow the Clebsch–Gordan recurrence, are
non-negative, and grow at most polynomially. It is a premise, not derived here:
no instance is asserted for the framework. A theorem that rests on N46 takes it
as an instance argument, so the dependency is visible in its type
(owner card 2026-12-19, "Yes, add the carrier class"). -/
class FibrePolynomialGrowth (n : ℕ) (d : ℕ → ℤ) : Prop where
  ranks : FibreRanks (n : ℤ) d
  nonneg : ∀ k, 0 ≤ d k
  poly : PolyBounded d

/-- Under N46 the fibre has rank two. -/
theorem FibrePolynomialGrowth.eq_two {n : ℕ} {d : ℕ → ℤ}
    (h : FibrePolynomialGrowth n d) : n = 2 := by
  have h2 : (n : ℤ) = 2 := eq_two_of_polyBounded h.ranks h.nonneg h.poly
  exact_mod_cast h2

/-- N46 gives rank-naturality with antisymmetric rank one, for the symmetric rank
`s` fixed by the span `s + 1 = n²`. -/
theorem FibrePolynomialGrowth.rankNaturality {n s : ℕ} {d : ℕ → ℤ}
    (h : FibrePolynomialGrowth n d) (hspan : s + 1 = n ^ 2) :
    QOU.BraidsAndKnots.WeakDoublet.RankNaturality n s 1 :=
  rankNaturality_of_polyBounded h.ranks h.nonneg h.poly hspan

/-- The carrier is consistent: the rank-two fibre, `d k = k + 1`, satisfies it. -/
theorem fibrePolynomialGrowth_two : FibrePolynomialGrowth 2 (fun k => (k : ℤ) + 1) where
  ranks := ⟨by norm_num, by norm_num, fun k => by push_cast; ring⟩
  nonneg := fun k => by positivity
  poly := ⟨1, 1, fun k => by simp⟩

end QOU.BraidsAndKnots.FibreRankGrowth
