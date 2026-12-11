import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence
import QOU.Core.FiveTwoGronwallDiscrete
import QOU.Core.GeometricPochhammerSucc

/-!
# `FiveTwoInnerGronwall`, step 1 of 11: `pN_pow`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T1 pN_pow
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-! ## The half-angle unit `p = e^{−iπ/N}` and the level-2N horn product -/

noncomputable def pN (N : ℕ) : ℂ := Complex.exp (((-(π / N)) : ℝ) * Complex.I)

theorem pN_pow (N k : ℕ) :
    pN N ^ k = Complex.exp (((-((k : ℝ) * π / N)) : ℝ) * Complex.I) := by
  rw [pN, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

end QOU.Knot.FiveTwoHorn
