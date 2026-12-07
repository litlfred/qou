import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.SurfaceMinusNaiveG4

/-!
# `PhotonIRZeroModeReal`, step 5 of 7: `selfEnergyDenominator_at_g4`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 selfEnergyDenominator_at_g4
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- The **n=2 self-energy denominator** is `π · b₁(M_g)` — the *same* harmonic
    1-form count `b₁ = 2g` as the n=1 zero-mode, now in the denominator. This
    grounds the empirical n=2 form `α·[2]_q/(8π)·(1−h²α)` of the α/(4π) thread
    (PR #1495 RT-plan Identity 1: `[2]_q/(8π) = [2]_q/(π·dim H¹(M_Bring))`).

    Boundary discipline: `b₁` is topological (`ℕ`), `π` is archimedean (`ℝ`);
    the `[2]_q` numerator is the substrate Hecke integer, `τ_arch`-evaluated
    separately (it is *not* an object of this archimedean computation). -/
noncomputable def selfEnergyDenominator (g : ℕ) : ℝ := Real.pi * (betti1 g : ℝ)

/-- At `g = 4` the self-energy denominator is `8π` (since `b₁ = 2g = 8`),
    thus the n=2 term's `8π` is `π·dim H¹(M_Bring)` — the same Betti number that
    gives the n=1 zero-mode `2/(3π) = b₁/Area`. -/
theorem selfEnergyDenominator_at_g4 : selfEnergyDenominator 4 = 8 * Real.pi := by
  unfold selfEnergyDenominator betti1
  push_cast
  ring

end QOU.Archimedean.PhotonIRZeroMode
