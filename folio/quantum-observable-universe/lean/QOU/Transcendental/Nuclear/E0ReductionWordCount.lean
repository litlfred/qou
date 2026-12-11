import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.E0ReductionWordCount

/-!
# E0ReductionWordCount: the archimedean step

The algebraic part of this module lives in `QOU.Core.E0ReductionWordCount` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `cq_eq_tsum` (kept with it, because their statements or proofs are analytic or use it: `E0_ratio_eq_cq_sub`, `one_sub_hbar_sq`, `idealPowers_factor_eq_tower_iff`, `t_bounds`, `E0_ratio_eq_tsum`, `E0_ratio_eq_free_sub_nf`, `leadingIdealPowers_sum`, `free_two_gen_diverges`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 cq_eq_tsum
-/
namespace QOU.QBeta.E0Words

section Generic

variable {R : Type*} [Field R]

/-- `E₀/m_e = 1/(q(q-1))` equals `c_q − q⁻¹ = 1/(q-1) − 1/q`, over any field. -/
theorem E0_ratio_eq_cq_sub (q : R) (hq0 : q ≠ 0) (hq1 : q - 1 ≠ 0) :
    1 / (q * (q - 1)) = 1 / (q - 1) - 1 / q := by
  field_simp
  ring

/-- The two-term tower factor is also a rational identity: with `ℏ_q = 1 - 1/q`,
`1 - ℏ_q² = (2q - 1)/q²`. -/
theorem one_sub_hbar_sq (q : R) (hq0 : q ≠ 0) :
    1 - (1 - 1 / q) ^ 2 = (2 * q - 1) / q ^ 2 := by
  field_simp
  ring

/-- **The ideal-powers grading reproduces the tower factor only at `q = 2`.**
`1/(1 - q⁻²) = 1/(1 - ℏ_q²)` iff `q⁻² = ℏ_q² = (1 - q⁻¹)²`, and over any field
that holds iff `q = 2` (the branch `q⁻¹ = -(1 - q⁻¹)` would
force `0 = 1`). -/
theorem idealPowers_factor_eq_tower_iff (q : R) (hq0 : q ≠ 0) :
    (1 / q) ^ 2 = (1 - 1 / q) ^ 2 ↔ q = 2 := by
  rw [sq_eq_sq_iff_eq_or_eq_neg]
  constructor
  · rintro (h | h)
    · field_simp at h
      linear_combination -h
    · exfalso
      have : (1 : R) = 0 := by linear_combination h
      exact one_ne_zero this
  · intro h
    left
    subst h
    field_simp
    ring

end Generic

section Archimedean

private lemma t_bounds {q : ℝ} (hq : 1 < q) : 0 ≤ 1 / q ∧ 1 / q < 1 := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  exact ⟨le_of_lt (by positivity), (div_lt_one hq0).mpr hq⟩

/-- **`c_q` counts the non-empty words.** `Σ_{k≥1} q^{-k} = 1/(q-1)`. -/
theorem cq_eq_tsum {q : ℝ} (hq : 1 < q) :
    ∑' k : ℕ, wt q (k + 1) = 1 / (q - 1) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have e : ∀ k : ℕ, wt q (k + 1) = (1 / q) * (1 / q) ^ k := by
    intro k; unfold wt; ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  field_simp

/-- **`E₀/m_e` counts the words that contain a reduction.**
`Σ_{k≥2} q^{-k} = 1/(q(q-1))`. -/
theorem E0_ratio_eq_tsum {q : ℝ} (hq : 1 < q) :
    ∑' k : ℕ, wt q (k + 2) = 1 / (q * (q - 1)) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have e : ∀ k : ℕ, wt q (k + 2) = (1 / q) ^ 2 * (1 / q) ^ k := by
    intro k; unfold wt; ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one h0 h1]
  field_simp

/-- **Free minus normal forms.** The Hilbert series of all words in one generator,
minus that of the `H₂` normal forms `{1, σ}`, is `E₀/m_e`. -/
theorem E0_ratio_eq_free_sub_nf {q : ℝ} (hq : 1 < q) :
    (∑' k : ℕ, wt q k) - (wt q 0 + wt q 1) = 1 / (q * (q - 1)) := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  unfold wt
  rw [tsum_geometric_of_lt_one h0 h1]
  field_simp
  ring

/-- **The ideal-powers grading.** Summing the Hilbert series of `(σ^{2n})`,
`t^{2n}/(1-t)`, over `n ≥ 1` gives `E₀/m_e · 1/(1 - q⁻²)`. -/
theorem leadingIdealPowers_sum {q : ℝ} (hq : 1 < q) :
    ∑' n : ℕ, (1 / q) ^ (2 * (n + 1)) / (1 - 1 / q)
      = 1 / (q * (q - 1)) * (1 - (1 / q) ^ 2)⁻¹ := by
  obtain ⟨h0, h1⟩ := t_bounds hq
  have hq0 : q ≠ 0 := ne_of_gt (lt_trans zero_lt_one hq)
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr (ne_of_gt hq)
  have ht2 : 0 ≤ (1 / q) ^ 2 := sq_nonneg _
  have ht2' : (1 / q) ^ 2 < 1 := by nlinarith
  have hne : 1 - 1 / q ≠ 0 := by linarith
  have e : ∀ n : ℕ, (1 / q) ^ (2 * (n + 1)) / (1 - 1 / q)
      = ((1 / q) ^ 2 / (1 - 1 / q)) * ((1 / q) ^ 2) ^ n := by
    intro n
    rw [← pow_mul, show 2 * (n + 1) = 2 + 2 * n by ring, pow_add]
    ring
  rw [tsum_congr e, tsum_mul_left, tsum_geometric_of_lt_one ht2 ht2']
  field_simp

/-- **The two-generator free series diverges at the substrate.** For `1 < q ≤ 2`
the ratio `2t = 2/q ≥ 1`, so `Σ (2t)^k` is not summable: the counting reading does
not extend to `H₃` as stated. -/
theorem free_two_gen_diverges {q : ℝ} (hq : 1 < q) (hq2 : q ≤ 2) :
    ¬ Summable (fun k : ℕ => (2 / q) ^ k) := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  have h1 : 1 ≤ 2 / q := by rw [le_div_iff₀ hq0]; linarith
  rw [summable_geometric_iff_norm_lt_one]
  rw [Real.norm_eq_abs, abs_of_nonneg (by linarith)]
  linarith

end Archimedean

end QOU.QBeta.E0Words
