import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `BoostFactorNZNormalization`, step 1 of 7: `cuspShape_pos`

Split from `QOU.Transcendental.Nuclear.BoostFactorNZNormalization` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cuspShape_pos
-/

namespace QOU.QBeta.BoostFactorNZNormalization

open scoped Real

/-- The figure-eight cusp **shape** imaginary part `κ_shape = √3/2 = sin(π/3) = Im(e^{iπ/3})`.
    The raw quadratic-form coefficient of the cusp, BEFORE the Neumann–Zagier ½ potential
    normalization. -/
noncomputable def cuspShape : ℝ := Real.sqrt 3 / 2

/-- The Neumann–Zagier complex-volume **potential** coefficient `κ_pot = √3/4 = ½·κ_shape`
    (the same constant as `QOU.Knot.FigureEightComplexVolume.cuspModulus`). The `½` is the
    NZ potential normalization. -/
noncomputable def cuspPotential : ℝ := Real.sqrt 3 / 4

theorem cuspShape_pos : 0 < cuspShape := by unfold cuspShape; positivity
end QOU.QBeta.BoostFactorNZNormalization
