import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Nuclear.OneDensityThreeReadings

/-!
# The FCC packing coefficient squared is not `11/16`

Audit `docs/audits/2026-12-07-one-density-three-radii.md` (units finding F2); issue #12686.

The FCC Wigner–Seitz coefficient is `c_fcc = (3/(4π√2))^{1/3}·(3/2)`, i.e. the positive real with
`c_fcc³ = 81/(32·π·√2)`. Its square `0.687247939…` sits `3.7·10⁻⁴` (relative) from `11/16 = 0.6875`, and
the ratio of the two ladder scales (`11.67/8.02`) is exactly `c_fcc²`. This file proves the two are
different, so no trace-ring or Hecke reading that produces `11/16` can produce this ratio.

* `QOU.Nuclear.OneDensityThreeReadings.sq_of_fcc_cube_and_eleven_sixteenths` (proved, algebraic):
  `c³ = 81/(32π√2)` and `c² = 11/16` give `1331·π² = 13122`.
* `fcc_sq_ne_eleven_sixteenths` (proved): for every real `c` with `c³ = 81/(32π√2)`, `c² ≠ 11/16`.
  The proof uses only Mathlib's bound `3.14 < π`: it gives `π² > 9.8596`, while `13122/1331 < 9.8588`.
  No transcendence result is needed.

It lives under `QOU/Transcendental/` because it names `π`. No measured number appears.
-/

namespace QOU.Transcendental.Nuclear.FccPackingNotElevenSixteenths

open Real

/-- **`c_fcc² ≠ 11/16`.** The algebraic part (`1331·π² = 13122` would follow) is
`sq_of_fcc_cube_and_eleven_sixteenths`; the one archimedean step is `3.14 < π`. -/
theorem fcc_sq_ne_eleven_sixteenths (c : ℝ) (hc : c ^ 3 = 81 / (32 * π * √2)) :
    c ^ 2 ≠ 11 / 16 := by
  intro h
  have hs : (√2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 < √2 := Real.sqrt_pos.mpr (by norm_num)
  have hc' : 32 * π * √2 * c ^ 3 = 81 := by
    rw [hc]; field_simp
  have h' : 16 * c ^ 2 = 11 := by rw [h]; norm_num
  have h2 := QOU.Nuclear.OneDensityThreeReadings.sq_of_fcc_cube_and_eleven_sixteenths c π √2 hs hc' h'
  have hgt : (3.14 : ℝ) < π := pi_gt_d2
  nlinarith [hgt, h2]

end QOU.Transcendental.Nuclear.FccPackingNotElevenSixteenths
