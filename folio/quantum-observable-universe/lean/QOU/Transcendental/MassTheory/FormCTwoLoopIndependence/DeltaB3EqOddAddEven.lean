import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.EvenPartNeg

/-!
# `FormCTwoLoopIndependence`: `deltaB3_eq_odd_add_even`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 deltaB3_eq_odd_add_even
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

/-- **The splitting** of the defect into its odd and bar-invariant parts. -/
theorem deltaB3_eq_odd_add_even {ħ : ℝ} (h0 : 0 < ħ) (hπ : ħ < Real.pi) :
    deltaB3 (Real.exp ħ) = oddPart ħ + evenPart ħ := by
  haveI := blochDefectJetExpansion ħ h0 hπ
  have h := (hasSum_even ħ).tsum_eq
  have hjet : (jetCoeff 3 : ℝ) = -1 / 12 := by
    norm_num [jetCoeff, bernoulli_one, Nat.factorial]
  unfold evenPart
  rw [h, mainPart, hjet, oddPart]
  ring

end QOU.Archimedean.FormCTwoLoopIndependence
