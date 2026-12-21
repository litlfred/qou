import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.ExpTwoPiInt
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 3 of 12: `kpoint_beltFused`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_beltFused
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

theorem kpoint_beltFused {N : ℕ} (hN : 1 ≤ N) (n : ℕ) :
    vdvBeltFused (Complex.exp (((π / N : ℝ) : ℂ) * I)) N n = ((2 * n + 1 : ℕ) : ℂ) := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  unfold vdvBeltFused
  rw [Finset.sum_congr rfl (g := fun _ => (1 : ℂ))]
  · simp
  intro j _
  rw [kpoint_zpow]
  apply exp_two_pi_int ((n : ℤ) - j)
  push_cast; field_simp
end QOU.Knot.FigureEightVolume
