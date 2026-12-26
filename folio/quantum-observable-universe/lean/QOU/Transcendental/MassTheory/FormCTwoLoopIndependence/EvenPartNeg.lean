import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.OddPartNeg

/-!
# `FormCTwoLoopIndependence`: `evenPart_neg`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 evenPart_neg
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

/-- **`E` is bar-invariant.** -/
theorem evenPart_neg (ħ : ℝ) : evenPart (-ħ) = evenPart ħ := by
  unfold evenPart
  rw [mul_neg, Real.log_neg_eq_log, neg_sq]
  congr 2; funext m
  unfold evenTerm
  rw [Even.neg_pow ⟨m + 2, by ring⟩]

end QOU.Archimedean.FormCTwoLoopIndependence
