import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs
import QOU.Transcendental.MathlibExt.MobiusEnergy.NormCoeEqMin

/-!
# The Möbius energy of a rectifiable loop: `dist_circle`

Archimedean step: T3 `dist_circle`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

theorem dist_circle {ℓ t s : ℝ} (hs : s ∈ Icc t (t + ℓ)) :
    ‖((s - t : ℝ) : AddCircle ℓ)‖ = min (s - t) (ℓ - (s - t)) :=
  norm_coe_eq_min (by linarith [hs.1]) (by linarith [hs.2])

end MobiusEnergy
