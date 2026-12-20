import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointClasp
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 12 of 12: `vdvWhiteheadLinkJones_at_kashaev_point`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 vdvWhiteheadLinkJones_at_kashaev_point
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- **vdV Lemma 1, root-of-unity layer (derived).**  The generic-`t` tangle formula
    for the Whitehead link `W_{0,1,1,0}`, evaluated at `t = e^{2πi/N}`
    (`s = e^{πi/N}`), equals the closed form `whiteheadLinkKashaev N`. -/
theorem vdvWhiteheadLinkJones_at_kashaev_point {N : ℕ} (hN : 1 ≤ N) :
    vdvWhiteheadLinkJones (Complex.exp (((π / N : ℝ) : ℂ) * I)) N = whiteheadLinkKashaev N := by
  unfold vdvWhiteheadLinkJones whiteheadLinkKashaev
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  rw [kpoint_beltFused hN, kpoint_clasp hN (Finset.mem_range.mp hn)]
  have e : ((((N : ℝ) - 1) * π / N : ℝ) : ℂ) = ((((N : ℝ) - 1) * π / N : ℝ) : ℂ) := rfl
  ring

end QOU.Knot.FigureEightVolume
