import QOU.MassTheory.MTower.ProtonTowerBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The proton identity and the ruled tower differ at leading order in ħ (no-go, scope b)

Owner, 2026-12-07: "what happens if you formally write out each side, level by level?" and
"can you try and prove?".

The proton identity, read as a function of `q > 1` in units of `m_e`, is
`I(q) = 2 v F_Bor(q)/ħ_q² − 12`, with `ħ_q = 1 − q⁻¹`, `v > 0` the period `Vol(4₁)` (a parameter),
and `F_Bor(q) = |tr_M(β_Bor)| [3]_q [2]_q / q³`, `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`,
`h = q − q⁻¹` (as in `computations/probes/rgb_twelve_test/rgb_twelve_probe.py`). It has a double
pole at `q = 1`: `ħ_q² I(q) → 2 v F_Bor(1) = 12 v` (`fBor_one`).

The ruled tower bounds a rest mass by `m · q²(q² − 1) ≤ m_e ([2]² − 1)(q⁴ + 1)`
(`ProtonTowerBound.mass_ratio_le`), which allows at most a simple pole. So:

* `no_double_pole`: an algebraic lemma; a mass with `m ħ² ≥ c m_e` (`c > 0`) and the tower bound
  forces `c q⁴(q + 1) ≤ B (q − 1)`, impossible as `q → 1`.
* `identity_exceeds_tower_bound`: for every `v > 0`, on a right neighbourhood of `q = 1`,
  `([2]² − 1)(q⁴ + 1) < I(q) · q²(q² − 1)`.
* `identity_ne_tower_mass`: hence, on that neighbourhood, `m_e · I(q)` is not the rest mass `U·|M|`
  of any ruled tower (any word, any truncation).

No measured value enters; `v` is a free positive parameter, so the statement holds for the period
`Vol(4₁)` and for any other positive leading constant.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonTowerPoleOrder

open Filter Topology QOU.MassTheory.MTower.ProtonTowerBound QOU.MTower.ColourTailBound Finset

/-- **Algebraic core.** With the tower bound `m q²(q² − 1) ≤ m_e B` and a double-pole lower bound
`c m_e q² ≤ m (q − 1)²` (that is `m ħ_q² ≥ c m_e`), `c q⁴ (q + 1) ≤ B (q − 1)`. -/
theorem no_double_pole {q m me B c : ℝ} (hq : 1 < q) (hme : 0 < me)
    (hT : m * (q ^ 2 * (q ^ 2 - 1)) ≤ me * B) (hI : c * me * q ^ 2 ≤ m * (q - 1) ^ 2) :
    c * q ^ 4 * (q + 1) ≤ B * (q - 1) := by
  have hq1 : 0 < q - 1 := by linarith
  have hk : 0 ≤ q ^ 2 * (q + 1) := by positivity
  have h1 : c * me * q ^ 2 * (q ^ 2 * (q + 1)) ≤ m * (q - 1) ^ 2 * (q ^ 2 * (q + 1)) :=
    mul_le_mul_of_nonneg_right hI hk
  have h2 : m * (q - 1) ^ 2 * (q ^ 2 * (q + 1)) = m * (q ^ 2 * (q ^ 2 - 1)) * (q - 1) := by ring
  have h3 : m * (q ^ 2 * (q ^ 2 - 1)) * (q - 1) ≤ me * B * (q - 1) :=
    mul_le_mul_of_nonneg_right hT hq1.le
  have h4 : me * (c * q ^ 4 * (q + 1)) ≤ me * (B * (q - 1)) := by nlinarith
  exact le_of_mul_le_mul_left h4 hme

/-- `h = q − q⁻¹`. -/
noncomputable def hq (q : ℝ) : ℝ := q - q⁻¹

/-- `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`. -/
noncomputable def trBor (q : ℝ) : ℝ :=
  (4 + hq q ^ 2 - 3 * hq q ^ 4 - hq q ^ 6) / (hq q ^ 2 + 4)

/-- `F_Bor(q) = |tr_M(β_Bor)| [3]_q [2]_q / q³`. -/
noncomputable def fBor (q : ℝ) : ℝ := |trBor q| * (q ^ 2 + 1 + q⁻¹ ^ 2) * (q + q⁻¹) / q ^ 3

/-- `ħ_q = 1 − q⁻¹`. -/
noncomputable def hbar (q : ℝ) : ℝ := 1 - q⁻¹

/-- The proton identity in units of `m_e`: `I(q) = 2 v F_Bor(q)/ħ_q² − 12`. -/
noncomputable def identity (v q : ℝ) : ℝ := 2 * v * fBor q / hbar q ^ 2 - 12

/-- `F_Bor(1) = 6`. -/
theorem fBor_one : fBor 1 = 6 := by
  norm_num [fBor, trBor, hq]

theorem fBor_continuousAt : ContinuousAt fBor 1 := by
  have h1 : ContinuousAt (fun q : ℝ => q⁻¹) 1 := continuousAt_inv₀ one_ne_zero
  have hh : ContinuousAt hq 1 := continuousAt_id.sub h1
  have hden : hq 1 ^ 2 + 4 ≠ 0 := by positivity
  have htr : ContinuousAt trBor 1 :=
    ((((continuousAt_const.add (hh.pow 2)).sub (continuousAt_const.mul (hh.pow 4))).sub
      (hh.pow 6))).div ((hh.pow 2).add continuousAt_const) hden
  unfold fBor
  exact (((htr.abs.mul (((continuousAt_id.pow 2).add continuousAt_const).add (h1.pow 2))).mul
    (continuousAt_id.add h1))).div (continuousAt_id.pow 3) (by norm_num)

/-- **The identity exceeds the tower bound near `q = 1`.** -/
theorem identity_exceeds_tower_bound (v : ℝ) (hv : 0 < v) :
    ∀ᶠ q in 𝓝[>] (1 : ℝ),
      ((q + q⁻¹) ^ 2 - 1) * (q ^ 4 + 1) < identity v q * (q ^ 2 * (q ^ 2 - 1)) := by
  -- `g(q) = 2 v F_Bor(q) − 12 ħ_q²` is continuous at 1 with value `12 v > 6 v`.
  have hg : ContinuousAt (fun q => 2 * v * fBor q - 12 * hbar q ^ 2) 1 :=
    (continuousAt_const.mul fBor_continuousAt).sub
      (continuousAt_const.mul (((continuousAt_const.sub (continuousAt_inv₀ one_ne_zero))).pow 2))
  have hg1 : 2 * v * fBor 1 - 12 * hbar 1 ^ 2 = 12 * v := by
    rw [fBor_one]; norm_num [hbar]; ring
  have hev : ∀ᶠ q in 𝓝 (1 : ℝ), 6 * v < 2 * v * fBor q - 12 * hbar q ^ 2 :=
    hg.eventually (lt_mem_nhds (by show 6 * v < 2 * v * fBor 1 - 12 * hbar 1 ^ 2; rw [hg1]; linarith))
  have hsmall : ∀ᶠ q in 𝓝 (1 : ℝ), q < 1 + v / 20 :=
    gt_mem_nhds (show (1 : ℝ) < 1 + v / 20 by linarith [div_pos hv (by norm_num : (0 : ℝ) < 20)])
  have hlt2 : ∀ᶠ q in 𝓝 (1 : ℝ), q < 2 := gt_mem_nhds (show (1 : ℝ) < 2 by norm_num)
  filter_upwards [nhdsWithin_le_nhds hev, nhdsWithin_le_nhds hsmall, nhdsWithin_le_nhds hlt2,
    self_mem_nhdsWithin] with q hgq hqs hq2 hq1
  have hq1 : (1 : ℝ) < q := hq1
  have hq0 : 0 < q := by linarith
  have hqm : 0 < q - 1 := by linarith
  -- `ħ_q = (q − 1)/q`, so `I · q²(q² − 1) = g · q⁴(q + 1)/(q − 1)`.
  have hb : hbar q = (q - 1) / q := by unfold hbar; field_simp
  have hbne : hbar q ≠ 0 := by rw [hb]; positivity
  have hI : identity v q * (q ^ 2 * (q ^ 2 - 1)) =
      (2 * v * fBor q - 12 * hbar q ^ 2) * (q ^ 4 * (q + 1) / (q - 1)) := by
    unfold identity
    rw [hb] at hbne ⊢
    field_simp
    ring
  rw [hI]
  -- lower bound: `g · q⁴(q+1)/(q−1) > 6v · 2/(q − 1) = 12 v/(q − 1) ≥ 240`
  have hfac : 2 / (q - 1) ≤ q ^ 4 * (q + 1) / (q - 1) := by
    apply div_le_div_of_nonneg_right _ hqm.le
    have : 1 ≤ q ^ 4 := one_le_pow₀ hq1.le
    nlinarith
  have hfac0 : 0 < 2 / (q - 1) := by positivity
  have hlow : 6 * v * (2 / (q - 1)) < (2 * v * fBor q - 12 * hbar q ^ 2) * (q ^ 4 * (q + 1) / (q - 1)) :=
    calc 6 * v * (2 / (q - 1)) < (2 * v * fBor q - 12 * hbar q ^ 2) * (2 / (q - 1)) :=
          mul_lt_mul_of_pos_right hgq hfac0
      _ ≤ (2 * v * fBor q - 12 * hbar q ^ 2) * (q ^ 4 * (q + 1) / (q - 1)) :=
          mul_le_mul_of_nonneg_left hfac (by nlinarith)
  have h120 : (240 : ℝ) ≤ 6 * v * (2 / (q - 1)) := by
    rw [show 6 * v * (2 / (q - 1)) = 12 * v / (q - 1) by ring, le_div_iff₀ hqm]
    linarith
  -- upper bound on the tower side for `1 < q < 2`: `([2]² − 1)(q⁴ + 1) < 136`
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq1
  have hinv0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have ht : (q + q⁻¹) ^ 2 - 1 < 8 := by nlinarith
  have ht0 : 0 ≤ (q + q⁻¹) ^ 2 - 1 := by nlinarith
  have hq4 : q ^ 4 + 1 < 17 := by
    have : q ^ 4 < 16 := by
      have h := pow_lt_pow_left₀ hq2 hq0.le (by norm_num : (4 : ℕ) ≠ 0)
      norm_num at h; exact h
    linarith
  have hup : ((q + q⁻¹) ^ 2 - 1) * (q ^ 4 + 1) < 240 := by nlinarith
  linarith

/-- **No-go.** Near `q = 1`, `m_e · I(q)` is not the rest mass `U·|M|` of any ruled tower: for every
word data `s` (colour terms in `[−C, 0]`, `C ≤ 1`), truncation `n` and unit `U` with
`U q²(q² − 1) = m_e(q⁴ + 1)`. -/
theorem identity_ne_tower_mass (v me : ℝ) (hv : 0 < v) (hme : 0 < me) :
    ∀ᶠ q in 𝓝[>] (1 : ℝ), ∀ (C U : ℝ) (s : ℕ → ℝ) (n : ℕ), C ≤ 1 → (∀ k, -C ≤ s k) →
      (∀ k, s k ≤ 0) → 0 ≤ U → U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1) →
      me * identity v q ≠ U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)| := by
  filter_upwards [identity_exceeds_tower_bound v hv, self_mem_nhdsWithin] with q hq hq1
  intro C U s n hC hlo hhi hU0 hU heq
  have hq1 : (1 : ℝ) < q := hq1
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have hm : IsUnit (q ^ 2 - 1) := isUnit_iff_ne_zero.mpr (by nlinarith)
  have hp : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  have hb := mass_ratio_le hq1 hu hm hp hC s hlo hhi n hU0 hU heq
  rw [Ring.inverse_eq_inv'] at hb
  have : me * (identity v q * (q ^ 2 * (q ^ 2 - 1))) ≤ me * (((q + q⁻¹) ^ 2 - 1) * (q ^ 4 + 1)) := by
    linarith [hb]
  have := le_of_mul_le_mul_left this hme
  linarith

end QOU.MassTheory.MTower.ProtonTowerPoleOrder
