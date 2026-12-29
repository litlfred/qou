import Mathlib.Tactic
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import QOU.BraidsAndKnots.FibreRankGrowth

/-!
# Weaker premises for named choice N46 (fibre growth)

`FibreRankGrowth` proves that the fibre ranks `d k = rank τ(V_k)` of the
Temperley–Lieb simples are polynomially bounded exactly when `n = rank τ(V) = 2`.
Bichon (math/0111114) gives fibre functors of every rank `n ≥ 2` on the same
category, so the categorical axioms alone cannot force `n = 2`; some premise
is needed. This file proves that two premises which are weaker *as
statements* than polynomial growth are each equivalent to it.

* **Single level.** `exists_lt_two_pow_iff_eq_two`: it is enough that one
  simple object `V_k` has fibre rank below `2 ^ k`.
* **Kesten bound (co-amenability, ring-first).** `kestenBound_iff_eq_two`:
  write `Cat_k = catalan k` for the multiplicity of the unit in `V^{⊗2k}`
  (the dimension of the Temperley–Lieb invariants). The premise is that the
  fibre `τ(V)^{⊗2k}`, of rank `n^{2k}`, is at most polynomially larger than
  its invariant part: `n^{2k} ≤ C (k+1)^m Cat_k`. This is the integer form of
  Kesten's amenability criterion for the fusion ring with dimension function
  the fibre rank, which by Kyed (0704.1582, Thm 3.3) is co-amenability.
* **The Banica–Vergnioux step.** `TensorPowerData.pow_two_mul_le` and
  `kesten_of_ballPoly`: for any fusion data, Cauchy–Schwarz gives
  `n^{2k} ≤ m_{2k}(1) · Σ_{r ∈ B_k} dim(r)²`, so polynomial growth of the
  ball sums forces the Kesten bound (math/0611232, Prop. 2.1, whose last
  analytic step is replaced here by the explicit Catalan bound).

Everything is over `ℕ` and `ℤ`: no `q`, no real numbers, no C*-algebra.
None of the premises is derived; each is a hypothesis.
-/

namespace QOU.BraidsAndKnots.FibreGrowthWeakPremises

open QOU.BraidsAndKnots.FibreRankGrowth Finset

/-! ## Single-level premise -/

section SingleLevel

variable {n : ℤ} {d : ℕ → ℤ}

/-- One simple object with fibre rank below `2 ^ k` forces `n = 2`. -/
theorem eq_two_of_exists_lt_two_pow (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k)
    (hw : ∃ k, d k < 2 ^ k) : n = 2 := by
  have h2 := two_le_of_nonneg h hd
  by_contra hne
  obtain ⟨k, hk⟩ := hw
  have := two_pow_le_of_three_le h (by omega) k
  linarith

/-- At `n = 2` the object `V_2` has fibre rank `3 < 4`. -/
theorem exists_lt_two_pow_of_two (h : FibreRanks 2 d) : ∃ k, d k < 2 ^ k :=
  ⟨2, by rw [eq_succ_of_two h 2]; norm_num⟩

/-- For non-negative ranks, one level below `2 ^ k` holds exactly at `n = 2`. -/
theorem exists_lt_two_pow_iff_eq_two (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    (∃ k, d k < 2 ^ k) ↔ n = 2 := by
  refine ⟨eq_two_of_exists_lt_two_pow h hd, ?_⟩
  rintro rfl
  exact exists_lt_two_pow_of_two h

/-- The single-level premise is equivalent to polynomial growth (N46). -/
theorem exists_lt_two_pow_iff_polyBounded (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    (∃ k, d k < 2 ^ k) ↔ PolyBounded d := by
  rw [exists_lt_two_pow_iff_eq_two h hd, polyBounded_iff_eq_two h hd]

/-- The two-strand form: `rank τ(V₂) ≤ 3` holds exactly at `n = 2`. Since
`rank τ(V₂) = n² - 1`, this says the two-strand fibre `τ(V ⊗ V)` has at most
four states. -/
theorem rank_two_le_three_iff_eq_two (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    d 2 ≤ 3 ↔ n = 2 := by
  rw [← exists_lt_two_pow_iff_eq_two h hd]
  constructor
  · intro h2
    exact ⟨2, by norm_num; omega⟩
  · intro hw
    have hn := eq_two_of_exists_lt_two_pow h hd hw
    subst hn
    rw [eq_succ_of_two h 2]
    norm_num

/-- N46 in its two-strand form: `rank τ(V₂) ≤ 3` is equivalent to polynomial
growth of the fibre. -/
theorem rank_two_le_three_iff_polyBounded (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    d 2 ≤ 3 ↔ PolyBounded d := by
  rw [rank_two_le_three_iff_eq_two h hd, polyBounded_iff_eq_two h hd]

end SingleLevel

/-! ## Catalan bounds -/

/-- `Cat_k ≤ 4 ^ k`. -/
theorem catalan_le_four_pow (k : ℕ) : catalan k ≤ 4 ^ k := by
  have h1 := succ_mul_catalan_eq_centralBinom k
  have h2 : k.centralBinom ≤ 4 ^ k := by
    rw [Nat.centralBinom_eq_two_mul_choose]
    calc (2 * k).choose k ≤ 2 ^ (2 * k) := Nat.choose_le_two_pow _ _
      _ = 4 ^ k := by rw [pow_mul]; norm_num
  nlinarith

/-- `4 ^ k ≤ 2 (k + 1)^2 Cat_k`. -/
theorem four_pow_le_catalan (k : ℕ) : 4 ^ k ≤ 2 * (k + 1) ^ 2 * catalan k := by
  have h1 := Nat.four_pow_le_two_mul_add_one_mul_central_binom k
  have h2 := succ_mul_catalan_eq_centralBinom k
  rw [Nat.centralBinom_eq_two_mul_choose] at h2
  rw [← h2] at h1
  calc 4 ^ k ≤ (2 * k + 1) * ((k + 1) * catalan k) := h1
    _ ≤ 2 * (k + 1) ^ 2 * catalan k := by
        have : (2 * k + 1) * (k + 1) ≤ 2 * (k + 1) ^ 2 := by nlinarith
        calc (2 * k + 1) * ((k + 1) * catalan k)
            = ((2 * k + 1) * (k + 1)) * catalan k := by ring
          _ ≤ 2 * (k + 1) ^ 2 * catalan k := Nat.mul_le_mul_right _ this

/-! ## Kesten bound -/

/-- **Kesten bound.** The rank `n^{2k}` of `τ(V)^{⊗2k}` exceeds the number
`Cat_k` of Temperley–Lieb invariants by at most a polynomial in `k`. -/
def KestenBound (n : ℕ) : Prop :=
  ∃ C m : ℕ, ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ m * catalan k

/-- The rank-two fibre meets the Kesten bound (with `C = 2`, `m = 2`). -/
theorem kestenBound_two : KestenBound 2 :=
  ⟨2, 2, fun k => by
    have : 2 ^ (2 * k) = 4 ^ k := by rw [pow_mul]; norm_num
    rw [this]; exact four_pow_le_catalan k⟩

/-- The Kesten bound forces `n ≤ 2`. -/
theorem le_two_of_kestenBound {n : ℕ} (hk : KestenBound n) : n ≤ 2 := by
  by_contra hne
  have h3 : 3 ≤ n := by omega
  obtain ⟨C, m, hb⟩ := hk
  obtain ⟨k, hk⟩ := exists_poly_lt_two_pow C m
  have hup := hb k
  have hcat := catalan_le_four_pow k
  have h9 : 9 ^ k ≤ n ^ (2 * k) := by
    rw [pow_mul]; exact Nat.pow_le_pow_left (by nlinarith) k
  have h8 : 8 ^ k ≤ 9 ^ k := Nat.pow_le_pow_left (by norm_num) k
  have h4pos : 0 < 4 ^ k := by positivity
  have hlt : C * (k + 1) ^ m * catalan k < 8 ^ k :=
    calc C * (k + 1) ^ m * catalan k ≤ C * (k + 1) ^ m * 4 ^ k :=
          Nat.mul_le_mul_left _ hcat
      _ < 2 ^ k * 4 ^ k := Nat.mul_lt_mul_of_pos_right hk h4pos
      _ = 8 ^ k := by rw [← mul_pow]; norm_num
  omega

/-- For `n ≥ 2`, the Kesten bound holds exactly at `n = 2`. -/
theorem kestenBound_iff_eq_two {n : ℕ} (hn : 2 ≤ n) : KestenBound n ↔ n = 2 := by
  refine ⟨fun hk => le_antisymm (le_two_of_kestenBound hk) hn, ?_⟩
  rintro rfl
  exact kestenBound_two

/-- On the Temperley–Lieb rank sequence, the Kesten bound is equivalent to
polynomial growth (N46). -/
theorem kestenBound_iff_polyBounded {n : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k) :
    KestenBound n ↔ PolyBounded d := by
  have h2 : (2 : ℤ) ≤ n := two_le_of_nonneg h hd
  have hn : 2 ≤ n := by exact_mod_cast h2
  rw [kestenBound_iff_eq_two hn, polyBounded_iff_eq_two h hd]
  constructor
  · rintro rfl; norm_num
  · intro h'; exact_mod_cast h'

/-! ## The Banica–Vergnioux step -/

/-- Fusion data for the tensor powers of a self-dual object of fibre rank `n`:
`mult k r` is the multiplicity of the simple `r` in `V^{⊗k}`, supported on the
ball `ball k`; `unitMult k` is the multiplicity of the unit in `V^{⊗2k}`.
The two fields are the rank of `τ(V^{⊗k})` and Frobenius reciprocity for a
self-dual `V`. -/
structure TensorPowerData (ι : Type*) (n : ℕ) where
  ball : ℕ → Finset ι
  mult : ℕ → ι → ℕ
  dim : ι → ℕ
  unitMult : ℕ → ℕ
  rank_eq : ∀ k, ∑ r ∈ ball k, mult k r * dim r = n ^ k
  unit_eq : ∀ k, unitMult k = ∑ r ∈ ball k, mult k r ^ 2

namespace TensorPowerData

variable {ι : Type*} {n : ℕ} (D : TensorPowerData ι n)

/-- **Banica–Vergnioux inequality.** `n^{2k} ≤ m_{2k}(1) · Σ_{r ∈ B_k} dim(r)²`,
by Cauchy–Schwarz. -/
theorem pow_two_mul_le (k : ℕ) :
    n ^ (2 * k) ≤ D.unitMult k * ∑ r ∈ D.ball k, D.dim r ^ 2 := by
  have hcs := sum_mul_sq_le_sq_mul_sq (D.ball k) (D.mult k) D.dim
  rw [D.rank_eq k, ← D.unit_eq k, ← pow_mul, mul_comm k 2] at hcs
  exact hcs

/-- Polynomial growth of the ball sums gives the Kesten bound against the
unit multiplicities. -/
theorem kesten_of_ballPoly
    (hb : ∃ C m : ℕ, ∀ k, ∑ r ∈ D.ball k, D.dim r ^ 2 ≤ C * (k + 1) ^ m) :
    ∃ C m : ℕ, ∀ k, n ^ (2 * k) ≤ C * (k + 1) ^ m * D.unitMult k := by
  obtain ⟨C, m, hb⟩ := hb
  refine ⟨C, m, fun k => ?_⟩
  calc n ^ (2 * k) ≤ D.unitMult k * ∑ r ∈ D.ball k, D.dim r ^ 2 := D.pow_two_mul_le k
    _ ≤ D.unitMult k * (C * (k + 1) ^ m) := Nat.mul_le_mul_left _ (hb k)
    _ = C * (k + 1) ^ m * D.unitMult k := by ring

/-- With the Temperley–Lieb unit multiplicities `Cat_k`, polynomial growth of
the ball sums (the truncated coend) forces `n ≤ 2`. -/
theorem le_two_of_ballPoly (hcat : ∀ k, D.unitMult k = catalan k)
    (hb : ∃ C m : ℕ, ∀ k, ∑ r ∈ D.ball k, D.dim r ^ 2 ≤ C * (k + 1) ^ m) :
    n ≤ 2 := by
  apply le_two_of_kestenBound
  obtain ⟨C, m, h⟩ := D.kesten_of_ballPoly hb
  exact ⟨C, m, fun k => by rw [← hcat k]; exact h k⟩

end TensorPowerData

end QOU.BraidsAndKnots.FibreGrowthWeakPremises
