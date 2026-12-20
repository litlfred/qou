import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.IEqExpHalfPi
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# `WhiteheadLemma1RootOfUnityKashaev`, step 7 of 12: `kpoint_prefactor`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 kpoint_prefactor
-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

/-- The framing prefactor `s^{(N²−1)+N(N−1)}` is vdV's `φ_N = e^{(N−1)πi/N}`. -/
theorem kpoint_prefactor {N : ℕ} (hN : 1 ≤ N) :
    Complex.exp (((π / N : ℝ) : ℂ) * I) ^ (((N : ℤ) ^ 2 - 1) + (N : ℤ) * ((N : ℤ) - 1))
      = Complex.exp ((((((N : ℝ) - 1) * π / N) : ℝ) : ℂ) * I) := by
  have hN0 : (N : ℝ) ≠ 0 := by positivity
  rw [kpoint_zpow]
  have hsplit : (((((((N : ℤ) ^ 2 - 1) + (N : ℤ) * ((N : ℤ) - 1) : ℤ) : ℝ) * (π / N) : ℝ) : ℂ) * I)
      = (((((N : ℝ) - 1) * π / N) : ℝ) : ℂ) * I
        + (((2 * π * (((N : ℤ) - 1 : ℤ) : ℝ)) : ℝ) : ℂ) * I := by
    push_cast
    have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0
    field_simp
    ring
  rw [hsplit, Complex.exp_add, exp_two_pi_int ((N : ℤ) - 1) _ rfl, mul_one]
end QOU.Knot.FigureEightVolume
