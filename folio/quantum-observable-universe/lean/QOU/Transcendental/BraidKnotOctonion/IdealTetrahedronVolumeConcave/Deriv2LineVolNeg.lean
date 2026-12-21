import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.IsOpenLineGood
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.HasDerivAtLineVol
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.HasDerivAtDerivLineVol
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 6 of 9: `deriv2_lineVol_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deriv2_lineVol_neg
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-- `deriv (deriv (lineVol …)) s` equals the Hessian quadratic form at direction
`(v₁, v₂)`, and is `< 0` whenever `(v₁, v₂) ≠ 0`. -/
theorem deriv2_lineVol_neg {x1 x2 v1 v2 : ℝ} {s : ℝ}
    (hs : lineGood x1 x2 v1 v2 s) (hv : v1 ≠ 0 ∨ v2 ≠ 0) :
    deriv (deriv (lineVol x1 x2 v1 v2)) s < 0 := by
  obtain ⟨hA0, hAπ, hB0, hBπ, hC0, hCπ⟩ := hs
  have hsum : (x1 + s * v1) + (x2 + s * v2)
      + (Real.pi - (x1 + s * v1) - (x2 + s * v2)) = Real.pi := by ring
  -- the Hessian form at (v1, v2) is negative (via T3-core)
  have hneg := hessian_neg_definite
    (⟨x1 + s * v1, x2 + s * v2, Real.pi - (x1 + s * v1) - (x2 + s * v2),
      hA0, hB0, hC0, hsum⟩ : AngleTriple) (x := v1) (y := v2) hv
  dsimp only at hneg
  -- the second derivative equals that form (an algebraic identity)
  rw [(hasDerivAt_deriv_lineVol ⟨hA0, hAπ, hB0, hBπ, hC0, hCπ⟩).deriv]
  convert hneg using 1
  ring
end QOU.Archimedean
