import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# The strand release keeps the classical value of the β cell (pass 7, scope a)

Pure algebra, no measured value. With `t = [2]/2`:

* `per_state_split`: `[2]³/3 = (8/3)·t³`. The ruled per-state factor already holds one
  quantum/classical ratio `t³`.
* `corrected_classical_value`: at `q = 1` (`[2] = 2`), per-state × release × the share's
  classical value `3/4` is `2`, the ruled classical value
  (`QBetaGapClassicalLocalization.classical_value_sector_normalised`). The release does not
  change the normalisation constant.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 7
-/

namespace QOU.Nuclear.NeutronReleaseClassical

theorem per_state_split (d : ℚ) : d ^ 3 / 3 = (8 / 3) * (d / 2) ^ 3 := by ring

theorem corrected_classical_value :
    ((2 : ℚ) ^ 3 / 3) * ((2 : ℚ) / 2) ^ 3 * (3 / 4) = 2 := by norm_num

end QOU.Nuclear.NeutronReleaseClassical
