import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Loop-value reading of the strand release (pass 6, scope a)

Pure algebra, no measured value. `qi` is the inverse of `q`; `[2] = q + qi`, `[4] = q³ + q + qi + qi³`.

* `two_cube_eq_irreps`: `[2]³ = [4] + 2·[2]`, the quantum dimension of the 3-strand identity
  splits over the irreducibles `V₃/₂ ⊕ 2·V₁/₂`.
* `two_eq_two_add_pressure`: `[2] = 2 + P` with `P = q + qi − 2`, so each loop exceeds its
  classical value 2 by exactly the pressure.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 6
-/

namespace QOU.Nuclear.NeutronLoopRelease

variable {R : Type*} [CommRing R]

theorem two_cube_eq_irreps (q qi : R) (hqi : q * qi = 1) :
    (q + qi) ^ 3 = (q ^ 3 + q + qi + qi ^ 3) + 2 * (q + qi) := by
  linear_combination (3 * q + 3 * qi) * hqi

theorem two_eq_two_add_pressure (q qi : R) : q + qi = 2 + (q + qi - 2) := by ring

end QOU.Nuclear.NeutronLoopRelease
