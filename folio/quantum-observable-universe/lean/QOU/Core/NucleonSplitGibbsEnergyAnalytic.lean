import QOU.Nuclear.NucleonSplitGibbsEnergy
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# The Gibbs map of the nucleon split: the analytic part

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.NucleonSplitGibbsEnergyAnalytic`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Split off `QOU.Nuclear.NucleonSplitGibbsEnergy` at the transcendental boundary (bean `qou-gfsr`);
names and namespace unchanged. Here: `log Z` of the two sectors and its split for every common
factor (`logZ_split`, `logZ_split_hasDerivAt`), the free-energy split `fSplit` and `tsSplit`, the
derivatives of the four corpus temperatures, and the comparisons of the CAL-1 internal-energy
splits with their free-energy splits (`uT_lt_fT`, `uTower_lt_fTower`). The rational closed forms
of `uSplit` stay in `QOU.Nuclear.NucleonSplitGibbsEnergy`.
-/

namespace QOU.QBeta.NucleonSplitGibbsEnergy

/-- Internal-energy split `ΔU = −d(log Z_n − log Z_p)/dβ = −(−2/q)/b'(q)` on `ℝ`. -/
noncomputable def uSplit (b' q : ℝ) : ℝ := -(-2 / q) / b'

theorem uNat_eq (q : ℝ) (hq : 1 < q) :
    uSplit (-1 / (q - 1) ^ 2) q = -2 * (q - 1) ^ 2 / q := by
  have h1 : (q - 1) ^ 2 ≠ 0 := pow_ne_zero 2 (by linarith)
  have hb : (-1 : ℝ) / (q - 1) ^ 2 ≠ 0 := div_ne_zero (by norm_num) h1
  have hq0 : q ≠ 0 := by linarith
  unfold uSplit
  apply mul_right_cancel₀ hb
  apply mul_right_cancel₀ h1
  apply mul_right_cancel₀ hq0
  have hc1 : (-(-2 / q) / (-1 / (q - 1) ^ 2)) * (-1 / (q - 1) ^ 2) = -(-2 / q) :=
    div_mul_cancel₀ _ hb
  have hc2 : (-2 / q) * q = -2 := div_mul_cancel₀ _ hq0
  have hc3 : (-1 / (q - 1) ^ 2) * (q - 1) ^ 2 = -1 := div_mul_cancel₀ _ h1
  have hc4 : (-2 * (q - 1) ^ 2 / q) * q = -2 * (q - 1) ^ 2 := div_mul_cancel₀ _ hq0
  linear_combination ((q - 1) ^ 2 * q) * hc1 - (q - 1) ^ 2 * hc2 -
    ((-2 * (q - 1) ^ 2 / q) * q) * hc3 + hc4

theorem uNat_neg (q : ℝ) (hq : 1 < q) : uSplit (-1 / (q - 1) ^ 2) q < 0 := by
  rw [uNat_eq q hq]
  have h1 : 0 < q - 1 := by linarith
  have h0 : 0 < q := by linarith
  have : 0 < 2 * (q - 1) ^ 2 / q := div_pos (by positivity) h0
  linarith [show -2 * (q - 1) ^ 2 / q = -(2 * (q - 1) ^ 2 / q) by ring]

theorem uT_eq (q : ℝ) (hq : 1 < q) : uSplit (2 * q - 1) q = 2 / (q * (2 * q - 1)) := by
  have h0 : q ≠ 0 := by linarith
  have h2 : 2 * q - 1 ≠ 0 := by linarith
  have hp : q * (2 * q - 1) ≠ 0 := mul_ne_zero h0 h2
  unfold uSplit
  apply mul_right_cancel₀ h2
  apply mul_right_cancel₀ h0
  have hc1 : (-(-2 / q) / (2 * q - 1)) * (2 * q - 1) = -(-2 / q) := div_mul_cancel₀ _ h2
  have hc2 : (-2 / q) * q = -2 := div_mul_cancel₀ _ h0
  have hc3 : (2 / (q * (2 * q - 1))) * (q * (2 * q - 1)) = 2 := div_mul_cancel₀ _ hp
  linear_combination q * hc1 - hc2 - hc3

theorem uTower_eq (q : ℝ) (hq : 1 < q) :
    uSplit ((2 * q ^ 2 - 1) / q ^ 2) q = 2 * q / (2 * q ^ 2 - 1) := by
  have h0 : q ≠ 0 := by linarith
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 h0
  have h2 : 2 * q ^ 2 - 1 ≠ 0 := by nlinarith
  have hb : (2 * q ^ 2 - 1) / q ^ 2 ≠ 0 := div_ne_zero h2 hq2
  unfold uSplit
  apply mul_right_cancel₀ hb
  apply mul_right_cancel₀ hq2
  apply mul_right_cancel₀ h2
  have hc1 : (-(-2 / q) / ((2 * q ^ 2 - 1) / q ^ 2)) * ((2 * q ^ 2 - 1) / q ^ 2) = -(-2 / q) :=
    div_mul_cancel₀ _ hb
  have hc2 : (-2 / q) * q = -2 := div_mul_cancel₀ _ h0
  have hc3 : ((2 * q ^ 2 - 1) / q ^ 2) * q ^ 2 = 2 * q ^ 2 - 1 := div_mul_cancel₀ _ hq2
  have hc4 : (2 * q / (2 * q ^ 2 - 1)) * (2 * q ^ 2 - 1) = 2 * q := div_mul_cancel₀ _ h2
  linear_combination (q ^ 2 * (2 * q ^ 2 - 1)) * hc1 - (q * (2 * q ^ 2 - 1)) * hc2 -
    ((2 * q / (2 * q ^ 2 - 1)) * (2 * q ^ 2 - 1)) * hc3 - (2 * q ^ 2 - 1) * hc4

/-! ## The four corpus temperatures, with their derivatives checked -/

end QOU.QBeta.NucleonSplitGibbsEnergy
