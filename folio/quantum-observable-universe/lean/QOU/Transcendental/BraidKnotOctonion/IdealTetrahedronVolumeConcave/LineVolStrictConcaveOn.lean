import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.IsOpenLineGood
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.HasDerivAtLineVol
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.Deriv2LineVolNeg
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 7 of 9: `lineVol_strictConcaveOn`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 lineVol_strictConcaveOn
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-- The line restriction is strictly concave on `[0,1]`, provided the whole
segment `s ↦ (x₁+s v₁, x₂+s v₂)` for `s ∈ [0,1]` stays in the good set and the
direction is nonzero. -/
theorem lineVol_strictConcaveOn {x1 x2 v1 v2 : ℝ}
    (hgood : ∀ s ∈ Icc (0 : ℝ) 1, lineGood x1 x2 v1 v2 s)
    (hv : v1 ≠ 0 ∨ v2 ≠ 0) :
    StrictConcaveOn ℝ (Icc (0 : ℝ) 1) (lineVol x1 x2 v1 v2) := by
  refine strictConcaveOn_of_deriv2_neg (convex_Icc 0 1) ?_ ?_
  · -- continuity on [0,1]: differentiable there
    intro s hs
    exact (hasDerivAt_lineVol (hgood s hs)).continuousAt.continuousWithinAt
  · -- second derivative negative on the interior (0,1)
    intro s hs
    rw [interior_Icc] at hs
    have hsg : lineGood x1 x2 v1 v2 s := hgood s (Ioo_subset_Icc_self hs)
    simpa using deriv2_lineVol_neg hsg hv
end QOU.Archimedean
