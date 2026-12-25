import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.BlochDefectCalculusInstance

/-!
# `FormCTwoLoopIndependence`: `oddPart_neg`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 oddPart_neg
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet
open QOU.Archimedean.BlochDefectCalculus (blochDefectJetExpansion)
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.AlphaEmFormCUnconditionalJetAndSunset (deltaB3_jet_cut_unconditional)

/-- The odd polynomial part, in `ħ = log q`. -/
noncomputable def oddPart (ħ : ℝ) : ℝ := Real.pi ^ 2 / 3 * ħ - 2 / 3 * ħ ^ 3

/-- The rest: a logarithmic term and a power series in `ħ²`. -/
noncomputable def evenPart (ħ : ℝ) : ℝ :=
  (2 * ħ) ^ 2 / 2 * (Real.log (2 * ħ) - 3 / 2) + ∑' m : ℕ, evenTerm (2 * ħ) m

theorem oddPart_neg (ħ : ℝ) : oddPart (-ħ) = -oddPart ħ := by unfold oddPart; ring

end QOU.Archimedean.FormCTwoLoopIndependence
