import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DeltaB3EqOddAddEven

/-!
# `FormCTwoLoopIndependence`: `evenPart_zero`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 evenPart_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

theorem evenPart_zero : evenPart 0 = 0 := by
  simp [evenPart, evenTerm]

end QOU.Archimedean.FormCTwoLoopIndependence
