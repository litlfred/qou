import QOU.Core.QGammaEulerBound
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# The q-Gamma Euler product is a located cut at the real place

Place 1 of the q-Gamma continuation. Everything algebraic is in
`QOU.Core.QGammaEulerBound` (the tail bound) and `QOU.Core.QGammaEulerTower` (the finite places
`(qⁿ)`), stated over any ordered field. The single archimedean statement is that `ℝ` carries
an exponential-like map: `Real.exp` with `exp(x+y) = exp x · exp y` and `1 + x ≤ exp x`.
With it, for `0 < q < 1` the realised Euler-product stages form a located cut.

Archimedean step: T2 realExpLike

No empirical value enters this file.
-/

namespace QOU.Transcendental.QGammaEulerProductRate

open QOU.Core.QGammaEulerBound

/-- `ℝ` carries an exponential-like map. -/
noncomputable def realExpLike : ExpLike ℝ where
  E := Real.exp
  E_zero := Real.exp_zero
  E_add := Real.exp_add
  E_pos := Real.exp_pos
  one_add_le x := by linarith [Real.add_one_le_exp x]

end QOU.Transcendental.QGammaEulerProductRate
