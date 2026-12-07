import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Positivity
import QOU.Core.DEigenphaseRealOrImaginary

/-!
# DEigenphaseRealOrImaginary: the archimedean step

The algebraic part of this module lives in `QOU.Core.DEigenphaseRealOrImaginary` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `real_phase_factor_le_one` (kept with it, because their statements or proofs are analytic or use it: `imaginary_phase_is_cosh`, `real_phase_of_disc_nonpos`, `le_cosh_log_two_mul`, `imaginary_phase_of_factor_ge_one`, `cos_bar_odd_on_circle_is_cosh`, `zD_sub_one`, `alphaD_neg`, `alphaD_eq_zero_iff`, `alphaD_bar_sum`, `betaD_bar_odd`, `d_ladder_factor_le_one`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 real_phase_factor_le_one
-/
set_option autoImplicit false

namespace QOU.QBeta.DEigenphase

open Complex

/-- A real eigenphase gives an N=1 factor at most 1. -/
theorem real_phase_factor_le_one (φ : ℝ) : Real.cos φ ≤ 1 :=
  Real.cos_le_one φ

/-- An imaginary eigenphase `φ = a·i` gives the factor `cosh a`. -/
theorem imaginary_phase_is_cosh (a : ℝ) :
    Complex.cos ((a : ℂ) * I) = ((Real.cosh a : ℝ) : ℂ) := by
  rw [Complex.cos_mul_I, Complex.ofReal_cosh]

/-- If the discriminant is non-positive (`T² ≤ 4s²`), the half-normalised trace
is a real cosine: the eigenphase is real. -/
theorem real_phase_of_disc_nonpos {T s : ℝ} (hs : 0 < s)
    (hdisc : T ^ 2 ≤ 4 * s ^ 2) : ∃ φ : ℝ, Real.cos φ = T / (2 * s) := by
  have h2s : 0 < 2 * s := by linarith
  have hsq : T ^ 2 ≤ (2 * s) ^ 2 := by nlinarith
  obtain ⟨hlo, hhi⟩ := abs_le_of_sq_le_sq' hsq h2s.le
  have h1 : -1 ≤ T / (2 * s) := by
    rw [le_div_iff₀ h2s]; linarith
  have h2 : T / (2 * s) ≤ 1 := by
    rw [div_le_iff₀ h2s]; linarith
  exact ⟨Real.arccos (T / (2 * s)), Real.cos_arccos h1 h2⟩

/-- `cosh (log (2t)) ≥ t` for `t ≥ 1` — the upper end for the intermediate
value step below. -/
theorem le_cosh_log_two_mul {t : ℝ} (ht : 1 ≤ t) : t ≤ Real.cosh (Real.log (2 * t)) := by
  have h2t : 0 < 2 * t := by linarith
  rw [Real.cosh_eq, Real.exp_neg, Real.exp_log h2t]
  have : 0 < (2 * t)⁻¹ := inv_pos.mpr h2t
  linarith

/-- A factor `t ≥ 1` is `cosh a` for a real `a ≥ 0`: the eigenphase is `i a`. -/
theorem imaginary_phase_of_factor_ge_one {t : ℝ} (ht : 1 ≤ t) :
    ∃ a : ℝ, 0 ≤ a ∧ Real.cosh a = t := by
  have hlog : 0 ≤ Real.log (2 * t) := Real.log_nonneg (by linarith)
  have hmem : t ∈ Set.Icc (Real.cosh 0) (Real.cosh (Real.log (2 * t))) :=
    ⟨by rw [Real.cosh_zero]; exact ht, le_cosh_log_two_mul ht⟩
  obtain ⟨a, ⟨ha0, _⟩, ha⟩ :=
    intermediate_value_Icc hlog Real.continuous_cosh.continuousOn hmem
  exact ⟨a, ha0, ha⟩

/-- Hence on the unit circle the factor `cos (f w)` is a `cosh` of a real number,
so it is real and at least 1. -/
theorem cos_bar_odd_on_circle_is_cosh (f : ℂ → ℂ)
    (hreal : ∀ w, f (starRingEnd ℂ w) = starRingEnd ℂ (f w))
    (hodd : ∀ w, w ≠ 0 → f w⁻¹ = -f w) {w : ℂ} (hw : ‖w‖ = 1) :
    Complex.cos (f w) = ((Real.cosh (f w).im : ℝ) : ℂ) := by
  have hre := bar_odd_real_coeff_im_on_circle f hreal hodd hw
  have hfw : f w = ((f w).im : ℂ) * I := by
    apply Complex.ext <;> simp [hre]
  rw [hfw, imaginary_phase_is_cosh]
  simp

theorem zD_sub_one (q : ℝ) : zD q - 1 = (q ^ 3 - q ^ 2 - 1) / (q ^ 2 + 1) := by
  have : q ^ 2 + 1 ≠ 0 := by positivity
  unfold zD; field_simp; ring

/-- **At the substrate window the D phase is real and strictly negative.** -/
theorem alphaD_neg {q : ℝ} (h1 : 1 < q) (h2 : q ^ 3 < q ^ 2 + 1) : alphaD q < 0 := by
  have hq0 : 0 < q := by linarith
  have hz : zD q - 1 < 0 := by
    rw [zD_sub_one]; exact div_neg_of_neg_of_pos (by linarith) (by positivity)
  have hh : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
    linarith
  unfold alphaD
  have : (zD q - 1) * (q - q⁻¹) < 0 := mul_neg_of_neg_of_pos hz hh
  linarith

/-- `α_D` vanishes, for `q > 1`, exactly on `q³ = q² + 1`. -/
theorem alphaD_eq_zero_iff {q : ℝ} (h1 : 1 < q) : alphaD q = 0 ↔ q ^ 3 = q ^ 2 + 1 := by
  have hh : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
    linarith
  have hd : q ^ 2 + 1 ≠ 0 := by positivity
  unfold alphaD
  rw [zD_sub_one]
  constructor
  · intro h
    have h' : (q ^ 3 - q ^ 2 - 1) / (q ^ 2 + 1) * (q - q⁻¹) = 0 := by linarith
    rcases mul_eq_zero.mp h' with h3 | h3
    · rcases div_eq_zero_iff.mp h3 with h4 | h4
      · linarith
      · exact absurd h4 hd
    · exact absurd h3 hh
  · intro h
    have : q ^ 3 - q ^ 2 - 1 = 0 := by linarith
    rw [this]; simp

/-- **The D bar defect.** `α_D(q) + α_D(q⁻¹) = h²/2`, so `α_D` is not bar-odd. -/
theorem alphaD_bar_sum {q : ℝ} (hq : q ≠ 0) :
    alphaD q + alphaD q⁻¹ = (q - q⁻¹) ^ 2 / 2 := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : (q⁻¹) ^ 2 + 1 ≠ 0 := by positivity
  unfold alphaD zD
  field_simp
  ring

/-- **`β_D = α_D − h²/4` is exactly bar-odd.** -/
theorem betaD_bar_odd {q : ℝ} (hq : q ≠ 0) : betaD q + betaD q⁻¹ = 0 := by
  have hs := alphaD_bar_sum hq
  unfold betaD
  rw [inv_inv]
  have : (q⁻¹ - q) ^ 2 = (q - q⁻¹) ^ 2 := by ring
  rw [this]
  linarith

/-- **Hence at the substrate the D ladder factor is a cosine, at most 1**, for
either reading of the phase (`α_D` or its bar-odd part `β_D`), and for every
real shift `δ`. -/
theorem d_ladder_factor_le_one (q δ : ℝ) :
    Real.cos (alphaD q - δ) ≤ 1 ∧ Real.cos (betaD q - δ) ≤ 1 :=
  ⟨Real.cos_le_one _, Real.cos_le_one _⟩

end QOU.QBeta.DEigenphase
