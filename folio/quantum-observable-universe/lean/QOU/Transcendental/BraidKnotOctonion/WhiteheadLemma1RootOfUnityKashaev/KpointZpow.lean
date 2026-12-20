import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 1 of 12: `kpoint_zpow`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_zpow
-/

namespace QOU.Knot.FigureEightVolume

open Real Complex

/-! ### Evaluation at `s = e^{πi/N}` -/

/-- Powers of `s = e^{πi/N}`. -/
theorem kpoint_zpow (N : ℕ) (m : ℤ) :
    Complex.exp (((π / N : ℝ) : ℂ) * I) ^ m = Complex.exp (((m * (π / N) : ℝ) : ℂ) * I) := by
  rw [← Complex.exp_int_mul]; congr 1; push_cast; ring
end QOU.Knot.FigureEightVolume
