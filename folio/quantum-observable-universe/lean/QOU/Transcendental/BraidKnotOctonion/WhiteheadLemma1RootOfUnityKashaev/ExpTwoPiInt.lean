import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointZpow
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 2 of 12: `exp_two_pi_int`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exp_two_pi_int
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- `e^{i·2πz} = 1` for integer `z`, in the real-argument form used here. -/
theorem exp_two_pi_int (z : ℤ) (r : ℝ) (hr : r = 2 * π * z) :
    Complex.exp ((r : ℂ) * I) = 1 := by
  rw [hr, ← Complex.exp_int_mul_two_pi_mul_I z]; congr 1; push_cast; ring
end QOU.Knot.FigureEightVolume
