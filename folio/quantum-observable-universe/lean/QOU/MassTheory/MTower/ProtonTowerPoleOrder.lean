import QOU.MassTheory.MTower.ProtonTowerBound

/-!
# The proton identity and the ruled tower differ at leading order in ħ (no-go, scope b)

Owner, 2026-12-07: "what happens if you formally write out each side, level by level?" and
"can you try and prove?".

Over a strict ordered commutative ring, with `q⁻¹` carried as a witness `qi` (`q·qi = 1`), the
trace of `β_Bor` as a witness `t` (`t (h² + 4) = 4 + h² − 3h⁴ − h⁶`, `h = q − qi`) and
`ħ_q = 1 − qi`:

* the proton identity in units of `m_e`, cleared of its `ħ_q²` denominator, is
  `ħ_q² · I = 2 v F − 12 ħ_q²`, `F = |t| [3][2] qi³`, `v > 0` the period `Vol(4₁)` (a parameter);
  at `q = 1` the right side is `2 v F(1) = 12 v`: a double pole (`fBor_at_one`);
* the ruled tower allows at most a simple pole (`ProtonTowerBound.mass_ratio_le`).

`identity_exceeds_tower_bound`: for `1 < q ≤ 21/20` and `q − 1 < v/20`,
`([2]² − 1)(q⁴ + 1) ħ_q² < (2 v F − 12 ħ_q²) q²(q² − 1)`.
`identity_ne_tower_mass`: there, no rest mass `U·|M|` of the ruled tower (any word, any truncation)
satisfies the cleared identity `m ħ_q² = m_e (2 v F − 12 ħ_q²)`.

Everything is algebraic (explicit neighbourhood, no limit). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonTowerPoleOrder

open QOU.MassTheory.MTower.ProtonTowerBound QOU.MTower.ColourTailBound Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- At `q = 1` (`qi = 1`, `h = 0`, `t = 1`): `F = 6`, so `ħ² I → 12 v`. -/
theorem fBor_at_one : |(1 : K)| * ((1 : K) ^ 2 + 1 + 1 ^ 2) * (1 + 1) * 1 ^ 3 = 6 := by
  norm_num

/-- **Algebraic core.** The tower bound `m q²(q² − 1) ≤ m_e B` and a double-pole lower bound
`c m_e q² ≤ m (q − 1)²` force `c q⁴ (q + 1) ≤ B (q − 1)`. -/
theorem no_double_pole {q m me B c : K} (hq : 1 < q) (hme : 0 < me)
    (hT : m * (q ^ 2 * (q ^ 2 - 1)) ≤ me * B) (hI : c * me * q ^ 2 ≤ m * (q - 1) ^ 2) :
    c * q ^ 4 * (q + 1) ≤ B * (q - 1) := by
  have hq1 : 0 < q - 1 := by linarith
  have hk : 0 ≤ q ^ 2 * (q + 1) := by positivity
  have h1 : c * me * q ^ 2 * (q ^ 2 * (q + 1)) ≤ m * (q - 1) ^ 2 * (q ^ 2 * (q + 1)) :=
    mul_le_mul_of_nonneg_right hI hk
  have h3 : m * (q ^ 2 * (q ^ 2 - 1)) * (q - 1) ≤ me * B * (q - 1) :=
    mul_le_mul_of_nonneg_right hT hq1.le
  have h4 : me * (c * q ^ 4 * (q + 1)) ≤ me * (B * (q - 1)) := by nlinarith
  exact le_of_mul_le_mul_left h4 hme

/-- **The identity exceeds the tower bound near `q = 1`** (explicit neighbourhood). -/
theorem identity_exceeds_tower_bound {q qi t v : K} (hqi : q * qi = 1) (hq : 1 < q)
    (hq21 : 20 * q ≤ 21) (hv : 0 < v) (hqv : 20 * (q - 1) < v)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) :
    ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) * (1 - qi) ^ 2 <
      (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hq1 : 0 < q - 1 := by linarith
  have hq20 : 20 * (q - 1) ≤ 1 := by linarith
  -- 20 ≤ 21 qi and qi < 1
  have hqi20 : 20 ≤ 21 * qi := by
    have := mul_le_mul_of_nonneg_right hq21 hqi0.le
    linarith [show 20 * q * qi = 20 by linear_combination 20 * hqi]
  have hqi1 : qi < 1 := by
    have := mul_lt_mul_of_pos_right hq hqi0
    linarith
  -- ħ = 1 − qi = (q − 1) qi ∈ (0, q − 1]
  have hb : 1 - qi = (q - 1) * qi := by linear_combination (-1 : K) * hqi
  have hb0 : 0 ≤ 1 - qi := by linarith
  have hbq : 1 - qi ≤ q - 1 := by
    rw [hb]; have := mul_le_mul_of_nonneg_left hqi1.le hq1.le; linarith
  have hbsq : (1 - qi) ^ 2 ≤ (q - 1) ^ 2 := pow_le_pow_left₀ hb0 hbq 2
  -- h = q − qi = (q − 1)(1 + qi) ∈ [0, 1/10]
  have hh : q - qi = (q - 1) * (1 + qi) := by linear_combination (-1 : K) * hqi
  have hh0 : 0 ≤ q - qi := by rw [hh]; exact mul_nonneg hq1.le (by linarith)
  have hh1 : 10 * (q - qi) ≤ 1 := by
    rw [hh]
    have h1 : (q - 1) * (1 + qi) ≤ (q - 1) * 2 := mul_le_mul_of_nonneg_left (by linarith) hq1.le
    linarith
  set x := (q - qi) ^ 2 with hx
  have hx0 : 0 ≤ x := sq_nonneg _
  have hx1 : 100 * x ≤ 1 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 10 * (q - qi)) hh1 2
    rw [hx]; linarith
  have hx6 : (q - qi) ^ 4 = x ^ 2 := by rw [hx]; ring
  have hx6' : (q - qi) ^ 6 = x ^ 3 := by rw [hx]; ring
  rw [hx6, hx6'] at ht
  -- 50 t ≥ 49
  have hx2 : 100 * x ^ 2 ≤ x := by
    have := mul_nonneg hx0 (by linarith : (0 : K) ≤ 1 - 100 * x)
    linarith
  have hx3 : 100 * x ^ 3 ≤ x ^ 2 := by
    have := mul_nonneg (sq_nonneg x) (by linarith : (0 : K) ≤ 1 - 100 * x)
    linarith
  have hnum : 99 ≤ 25 * (4 + x - 3 * x ^ 2 - x ^ 3) := by linarith
  have hden : 0 < x + 4 := by linarith
  have ht98 : 49 ≤ 50 * t := by
    by_contra hc
    push_neg at hc
    have : 50 * t * (x + 4) < 49 * (x + 4) := mul_lt_mul_of_pos_right hc hden
    linarith
  have ht0 : 0 ≤ t := by linarith
  have habs : |t| = t := abs_of_nonneg ht0
  -- [3] ≥ 3, [2] ≥ 2, 5 qi³ ≥ 4
  have h3 : 3 ≤ q ^ 2 + 1 + qi ^ 2 := by
    have e : q ^ 2 + 1 + qi ^ 2 = (q - qi) ^ 2 + 3 := by linear_combination 2 * hqi
    rw [e]; linarith [sq_nonneg (q - qi)]
  have h2 : 2 ≤ q + qi := by
    have e : q + qi - 2 = (q - 1) * (1 - qi) := by linear_combination hqi
    have : 0 ≤ (q - 1) * (1 - qi) := mul_nonneg hq1.le hb0
    linarith
  have hqi3 : 4 ≤ 5 * qi ^ 3 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : K) ≤ 20) hqi20 3
    linarith
  have hA : 6 ≤ (q ^ 2 + 1 + qi ^ 2) * (q + qi) := by
    have := mul_le_mul h3 h2 (by norm_num) (by linarith)
    linarith
  have hF : 4 ≤ |t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3 := by
    rw [habs]
    have hB := mul_le_mul hA hqi3 (by norm_num) (by linarith)
    have hC := mul_le_mul ht98 hB (by norm_num) (by linarith)
    linarith
  -- g := 2 v F − 12 ħ² ≥ 6 v
  have hb2 : 12 * (1 - qi) ^ 2 ≤ v := by
    have := mul_le_mul_of_nonneg_right hq20 hq1.le
    linarith
  have hg : 6 * v ≤ 2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hF (by linarith : (0 : K) ≤ 2 * v)
    linarith
  -- right side ≥ 6 v · q²(q² − 1) ≥ 12 v (q − 1)
  have hQ : q ^ 2 * (q ^ 2 - 1) = q ^ 2 * (q + 1) * (q - 1) := by ring
  have hq2 : 2 ≤ q ^ 2 * (q + 1) := by
    have h1 : 1 ≤ q ^ 2 := one_le_pow₀ hq.le
    have := mul_le_mul h1 (by linarith : (2 : K) ≤ q + 1) (by norm_num) (by linarith)
    linarith
  have hqq : 2 * (q - 1) ≤ q ^ 2 * (q ^ 2 - 1) := by
    rw [hQ]; exact mul_le_mul_of_nonneg_right hq2 hq1.le
  have hR : 12 * v * (q - 1) ≤
      (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) := by
    have h0 : 0 ≤ q ^ 2 * (q ^ 2 - 1) := by linarith
    have a1 := mul_le_mul_of_nonneg_right hg h0
    have a2 := mul_le_mul_of_nonneg_left hqq (by linarith : (0 : K) ≤ 6 * v)
    linarith
  -- left side ≤ 12 (q − 1)² < 12 v (q − 1)
  have hs : 20 * (q + qi) ≤ 41 := by linarith
  have hT2 : (q + qi) ^ 2 - 1 ≤ 4 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * (q + qi)) hs 2
    linarith
  have hT20 : 0 ≤ (q + qi) ^ 2 - 1 := by
    have := pow_le_pow_left₀ (by norm_num : (0 : K) ≤ 2) h2 2
    linarith
  have hq4 : q ^ 4 + 1 ≤ 3 := by
    have := pow_le_pow_left₀ (by linarith : (0 : K) ≤ 20 * q) hq21 4
    linarith
  have hA2 : ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) ≤ 12 := by
    have := mul_le_mul hT2 hq4 (by positivity) (by norm_num)
    linarith
  have hA0 : 0 ≤ ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) := mul_nonneg hT20 (by positivity)
  have hL : ((q + qi) ^ 2 - 1) * (q ^ 4 + 1) * (1 - qi) ^ 2 ≤ 12 * (q - 1) ^ 2 := by
    have a1 := mul_le_mul_of_nonneg_left hbsq hA0
    have a2 := mul_le_mul_of_nonneg_right hA2 (sq_nonneg (q - 1))
    linarith
  have hfin : 12 * (q - 1) ^ 2 < 12 * v * (q - 1) := by
    have := mul_lt_mul_of_pos_left (by linarith : q - 1 < v) hq1
    linarith
  linarith

/-- **No-go.** Near `q = 1` (`1 < q ≤ 21/20`, `q − 1 < v/20`) no rest mass `U·|M|` of the ruled
tower satisfies the proton identity cleared of `ħ_q²`, `m ħ_q² = m_e (2 v F − 12 ħ_q²)`.
(`q² − 1`, `q² + 1` units: automatic over an ordered field.) -/
theorem identity_ne_tower_mass {q qi t v me C U : K} (hqi : q * qi = 1) (hq : 1 < q)
    (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (hq21 : 20 * q ≤ 21) (hv : 0 < v) (hqv : 20 * (q - 1) < v) (hme : 0 < me)
    (ht : t * ((q - qi) ^ 2 + 4) = 4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6)
    (hC : C ≤ 1) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (n : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1)) :
    U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| * (1 - qi) ^ 2 ≠
      me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) := by
  intro heq
  have hu : IsUnit q := ⟨⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩, rfl⟩
  have hinv : Ring.inverse q = qi := QOU.Core.RingInverse.inverse_eq_of_mul_eq_one hqi
  have hb := mass_ratio_le hq hu hm hp hC s hlo hhi n hU0 hU rfl
  rw [hinv] at hb
  have hE := identity_exceeds_tower_bound hqi hq hq21 hv hqv ht
  set m := U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|
  have hb2 : 0 ≤ (1 - qi) ^ 2 := sq_nonneg _
  -- m q²(q²−1) ħ² ≤ m_e B ħ², and m ħ² = m_e g, so m_e g q²(q²−1) ≤ m_e B ħ² < m_e g q²(q²−1)
  have h1 : m * (q ^ 2 * (q ^ 2 - 1)) * (1 - qi) ^ 2 ≤
      me * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1)) * (1 - qi) ^ 2 :=
    mul_le_mul_of_nonneg_right hb hb2
  have h2 : m * (q ^ 2 * (q ^ 2 - 1)) * (1 - qi) ^ 2 =
      me * (2 * v * (|t| * (q ^ 2 + 1 + qi ^ 2) * (q + qi) * qi ^ 3) - 12 * (1 - qi) ^ 2) *
        (q ^ 2 * (q ^ 2 - 1)) := by
    rw [← heq]; ring
  have h3 := mul_lt_mul_of_pos_left hE hme
  linarith

end QOU.MassTheory.MTower.ProtonTowerPoleOrder
