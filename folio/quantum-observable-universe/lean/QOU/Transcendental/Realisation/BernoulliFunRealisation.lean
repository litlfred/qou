import Mathlib.NumberTheory.ZetaValues
import QOU.Core.BernoulliFunLowDegree

/-!
# Realisation of `QOU.Core.BernoulliFunLowDegree` at Mathlib's real `bernoulliFun`

Realises the `[CommRing R] [Algebra ℚ R]` identities `eval_bernoulli_two` and
`eval_bernoulli_three` of `QOU.Core.BernoulliFunLowDegree` at `R := ℝ` (`bernoulliFun 2` and
`bernoulliFun 3` of `Mathlib.NumberTheory.ZetaValues`), split from
`QOU.Transcendental.MathlibExt.Polylog.Clausen` (per-theorem strangler, bean `qou-tnz0`).
-/

set_option autoImplicit false

namespace Polylog.Clausen

/-- The second Bernoulli polynomial: `B₂(x) = x² − x + 1/6`. -/
theorem bernoulliFun_two (x : ℝ) : bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
  have := QOU.Core.BernoulliFunLowDegree.eval_bernoulli_two (R := ℝ) x
  simpa [bernoulliFun] using this

/-- The third Bernoulli polynomial: `B₃(x) = x³ − (3/2)x² + (1/2)x`. -/
theorem bernoulliFun_three (x : ℝ) : bernoulliFun 3 x = x ^ 3 - 3 / 2 * x ^ 2 + 1 / 2 * x := by
  have := QOU.Core.BernoulliFunLowDegree.eval_bernoulli_three (R := ℝ) x
  simpa [bernoulliFun] using this

end Polylog.Clausen
