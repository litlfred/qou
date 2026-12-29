import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.Nuclear.NetBondSymmetryTerm` — the symmetry term when the bond energies are net

Bean `qou-o16c`, issue #18350.  Two identities behind
`docs/audits/2026-12-24-net-bonds-symmetry-term.md`.  No measured value enters.

* `mixture_energy`: a uniform mixture of `N` and `Z` nucleons with pair strength `a` between like and `p`
  between unlike nucleons.  The energy depends on `N − Z` only through `(p − a)(N − Z)²`.
* `uniform_share`: lowering both strengths by the same amount `m` leaves that part unchanged.
* `unequal_share`: taking `m` out of like and `m + e` out of unlike bonds changes the `N − Z` part by
  `e (N − Z)²`, so a larger share in unlike bonds raises the symmetry energy of the attraction behind them.
* `relaxed_energy`: if the density may relax, the energy changes only at fourth order in the asymmetry
  (second order in `s = x²`), so relaxation adds nothing to the coefficient of `x²`.
-/

namespace QOU.Nuclear.NetBondSymmetryTerm

variable {R : Type*} [CommRing R]

/-- Twice the pair sum of a uniform mixture, split into its size and its `N − Z` part. -/
theorem mixture_energy (a p N Z : R) :
    2 * (a * (N ^ 2 + Z ^ 2) + 2 * p * (N * Z)) =
      (a + p) * (N + Z) ^ 2 - (p - a) * (N - Z) ^ 2 := by
  ring

/-- Taking the same motion energy `m` out of like and unlike bonds changes only the part that depends on
`N + Z`. -/
theorem uniform_share (a p m N Z : R) :
    2 * ((a - m) * (N ^ 2 + Z ^ 2) + 2 * (p - m) * (N * Z)) =
      2 * (a * (N ^ 2 + Z ^ 2) + 2 * p * (N * Z)) - 2 * m * (N + Z) ^ 2 := by
  ring

/-- The attraction behind net bonds `a`, `p` that hold the motion energies `m` (like) and `m + e` (unlike).
Its `N − Z` part has the coefficient `p − a + e` in place of `p − a`. -/
theorem unequal_share (a p m e N Z : R) :
    2 * ((a + m) * (N ^ 2 + Z ^ 2) + 2 * (p + (m + e)) * (N * Z)) =
      (a + p + 2 * m + e) * (N + Z) ^ 2 - (p - a + e) * (N - Z) ^ 2 := by
  ring

/-- Density `y` coupled to `s = x²` by `b`, with stiffness `k`.  At the stationary density the energy differs
from its fixed-density value `c s` by a term in `s²` only. -/
theorem relaxed_energy (k b c s y : R) (h : 2 * k * y + b * s = 0) :
    4 * k * (c * s + k * y ^ 2 + b * s * y) = 4 * k * (c * s) - b ^ 2 * s ^ 2 := by
  linear_combination (2 * k * y + b * s) * h

end QOU.Nuclear.NetBondSymmetryTerm
