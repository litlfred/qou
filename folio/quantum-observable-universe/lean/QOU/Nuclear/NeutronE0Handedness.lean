import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# What handedness the canonical E₀ already carries (pass 13, scope a)

Pure algebra over a commutative ring. No measured value.

* `rewrite_fraction_frame_free`: in the framed lift, with `g` the inverse of `h + w`
  (`w = 1/z`), the rewrite fraction `f = h·g` satisfies `f·(d·a·h + d·a·w) = d·a·h`. The framing
  `a` (and the prefactor `d = [2]`) cancels, so the class unit carries no framing weight.
* `class_unit_monomial`: `(q⁴+1)·qi² = q·qi·(q² + qi²)`, the cleared form of
  `1/f = qi · (q² + qi²)/(q − qi)`. The class unit is `qi` times a bar-odd core, so its bar
  ratio is `−q⁻²`. It carries ONE `q⁻¹`, not the transition `q⁻²`.
* `tower_cleared`: `(1 − (1 − qi)²)·q² = 2q − 1`; the tower factor is `q²/(2q−1)`.

-- Ref: [leitner2026] docs/audits/2026-12-07-neutron-static-reading.md §pass 13
-/

namespace QOU.Nuclear.NeutronE0Handedness

variable {R : Type*} [CommRing R]

theorem rewrite_fraction_frame_free (a h w d g : R) (hg : (h + w) * g = 1) :
    (h * g) * (d * a * h + d * a * w) = d * a * h := by
  linear_combination (d * a * h) * hg

theorem class_unit_monomial (q qi : R) (hqi : q * qi = 1) :
    (q ^ 4 + 1) * qi ^ 2 = q * qi * (q ^ 2 + qi ^ 2) := by
  linear_combination (qi * (q ^ 3 - qi)) * hqi

theorem tower_cleared (q qi : R) (hqi : q * qi = 1) :
    (1 - (1 - qi) ^ 2) * q ^ 2 = 2 * q - 1 := by
  linear_combination (-q * qi + 2 * q - 1) * hqi

end QOU.Nuclear.NeutronE0Handedness
