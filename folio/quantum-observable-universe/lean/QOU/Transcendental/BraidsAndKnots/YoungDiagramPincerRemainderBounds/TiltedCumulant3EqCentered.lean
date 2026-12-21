import QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.HasDerivAtTiltedCov
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# `YoungDiagramPincerRemainderBounds`, step 9 of 22: `tiltedCumulant3_eq_centered`

Split from `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tiltedCumulant3_eq_centered
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds

open QOU.BraidsAndKnots
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge
open QOU.BraidsAndKnots.YoungDiagramKernelPincer
open QOU.BraidsAndKnots.SecondMomentKernelVanishes
open HeckeTemperleyLieb.MixedCumulantTiltBounds

/-- **Exact Centred Mixed-Cumulant Representation of `tiltedCumulant3`:**
`tiltedCumulant3 k θ = E_{2+θ}[(ln f - E_{2+θ}[ln f])² (ω₃ - g_k(θ))]`. -/
theorem tiltedCumulant3_eq_centered (k : ℕ) (hk : 1 ≤ k) (θ : ℝ) :
    tiltedCumulant3 k θ =
      (∑ l ∈ (partsOf k).toFinset,
        tilt θ (sytDim l)
          * (Real.log (sytDim l) - tiltLogMoment k θ 1 / tiltLogMoment k θ 0) ^ 2
          * ((omega3 k l : ℝ) - tiltedMean k θ)) / tiltLogMoment k θ 0 := by
  have hnd : (partsOf k).Nodup := partsFuel_nodup k k k
  have hZ0 : tiltLogMoment k θ 0 ≠ 0 := ne_of_gt (tiltLogMoment_zero_pos k hk θ)
  let s := (partsOf k).toFinset
  let w : List ℕ → ℝ := fun l => tilt θ (sytDim l)
  let L : List ℕ → ℝ := fun l => Real.log (sytDim l)
  let Ω : List ℕ → ℝ := fun l => (omega3 k l : ℝ)
  have hmZ : ∀ m : ℕ, momentZ s w L m = tiltLogMoment k θ m := by
    intro m
    unfold momentZ tiltLogMoment
    exact List.sum_toFinset (fun l => w l * L l ^ m) hnd
  have hmW : ∀ m : ℕ, momentW s w L Ω m = tiltLogOmegaMoment k θ m := by
    intro m
    unfold momentW tiltLogOmegaMoment
    exact List.sum_toFinset (fun l => w l * L l ^ m * Ω l) hnd
  have hZ_fin : momentZ s w L 0 ≠ 0 := by rwa [hmZ 0]
  have hfield := field_centered_cumulant3_eq s w L Ω hZ_fin
  dsimp only at hfield
  rw [hmZ 0, hmZ 1, hmZ 2, hmW 0, hmW 1, hmW 2] at hfield
  have hg : tiltLogOmegaMoment k θ 0 / tiltLogMoment k θ 0 = tiltedMean k θ := by
    rw [tiltLogOmegaMoment_zero_m, tiltLogMoment_zero_m]
    rfl
  rw [hg] at hfield
  unfold tiltedCumulant3
  exact hfield.symm

/-! ## §2. Quadratic Mean-Value Remainder Bounds & Endpoint Cumulant Reduction -/



end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
