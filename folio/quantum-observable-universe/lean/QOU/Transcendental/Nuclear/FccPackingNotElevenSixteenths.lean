import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The FCC packing coefficient squared is not `11/16`

Audit `docs/audits/2026-12-07-one-density-three-radii.md` (units finding F2); issue #12686.

The FCC Wigner–Seitz coefficient is `c_fcc = (3/(4π√2))^{1/3}·(3/2)`, i.e. the positive real with
`c_fcc³ = 81/(32·π·√2)`. Its square `0.687247939…` sits `3.7·10⁻⁴` (relative) from `11/16 = 0.6875`, and
the ratio of the two ladder scales (`11.67/8.02`) is exactly `c_fcc²`. This file proves the two are
different, so no trace-ring or Hecke reading that produces `11/16` can produce this ratio.

* `pi_sq_of_sq_eq` (proved): if `c³ = 81/(32π√2)` and `c² = 11/16`, then `π² = 13122/1331`.
* `fcc_sq_ne_eleven_sixteenths` (proved): for every real `c` with `c³ = 81/(32π√2)`, `c² ≠ 11/16`.
  The proof uses only Mathlib's bound `3.14 < π`: it gives `π² > 9.8596`, while `13122/1331 < 9.8588`.
  No transcendence result is needed.

It lives under `QOU/Transcendental/` because it names `π`. No measured number appears.
-/

namespace QOU.Transcendental.Nuclear.FccPackingNotElevenSixteenths

open Real

/-- If the FCC coefficient's square were `11/16`, then `π² = 13122/1331`. -/
theorem pi_sq_of_sq_eq (c : ℝ) (hc : c ^ 3 = 81 / (32 * π * √2)) (h : c ^ 2 = 11 / 16) :
    π ^ 2 = 13122 / 1331 := by
  have hpi : 0 < π := pi_pos
  have hs : (√2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 < √2 := Real.sqrt_pos.mpr (by norm_num)
  -- (c²)³ = (c³)²
  have h6 : (11 / 16 : ℝ) ^ 3 = (81 / (32 * π * √2)) ^ 2 := by
    rw [← h, ← hc]; ring
  have hden : (32 * π * √2) ^ 2 = 2048 * π ^ 2 := by
    rw [mul_pow, mul_pow, hs]; ring
  simp only [div_pow] at h6
  rw [hden] at h6
  have hp2 : 0 < π ^ 2 := by positivity
  field_simp at h6
  nlinarith [h6]

/-- **`c_fcc² ≠ 11/16`.** -/
theorem fcc_sq_ne_eleven_sixteenths (c : ℝ) (hc : c ^ 3 = 81 / (32 * π * √2)) :
    c ^ 2 ≠ 11 / 16 := by
  intro h
  have h2 := pi_sq_of_sq_eq c hc h
  have hgt : (3.14 : ℝ) < π := pi_gt_d2
  nlinarith [hgt, h2]

end QOU.Transcendental.Nuclear.FccPackingNotElevenSixteenths
