import QOU.Nuclear.SpacingVolumeRulesExcluded
import QOU.Transcendental.Nuclear.SpacingVolumeRulesReal.PiSqNeRatio

/-!
# The volume-rule exclusion at `ℝ`, unconditionally

Bean `qou-djv9`. `QOU.Nuclear.SpacingVolumeRulesExcluded.ne_three_of_volume_rule` takes "`π²` is
not a ratio of integers" as a hypothesis. Here it is discharged by
`QOU.Transcendental.PiSqIrrational.irrational_pi_sq`, so over `ℝ` with `s = √2` and `p = π` no
cell-volume or Wigner–Seitz rule `den·d³ = num·√2·π·a³` gives the site spacing `d = 3a`.

Archimedean step: T3 ne_three_of_volume_rule_real
-/

namespace QOU.Transcendental.SpacingVolumeRulesReal

open Real

/-- No volume or Wigner–Seitz rule of the one density gives `d = 3a` (real, unconditional). -/
theorem ne_three_of_volume_rule_real {a d : ℝ} {num den : ℤ} (hnum : num ≠ 0) (ha : a ≠ 0)
    (hrule : (den : ℝ) * d ^ 3 = (num : ℝ) * √2 * π * a ^ 3) : d ≠ 3 * a :=
  QOU.Nuclear.SpacingVolumeRulesExcluded.ne_three_of_volume_rule
    (Real.sq_sqrt (by norm_num)) hnum pi_sq_ne_ratio (isRegular_of_ne_zero ha) hrule

end QOU.Transcendental.SpacingVolumeRulesReal
