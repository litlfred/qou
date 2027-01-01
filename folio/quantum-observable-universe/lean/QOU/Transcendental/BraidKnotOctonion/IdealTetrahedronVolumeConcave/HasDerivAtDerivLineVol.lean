import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.IsOpenLineGood
import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.HasDerivAtLineVol
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.HasDerivAtNegLogTwoSin
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative.HasDerivAtNegLogTwoSin
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 5 of 9: `hasDerivAt_deriv_lineVol`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_deriv_lineVol
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-- Second derivative of the line restriction on the good set — the
negative-definite Hessian quadratic form in the direction `(v₁, v₂)`. -/
theorem hasDerivAt_deriv_lineVol {x1 x2 v1 v2 : ℝ} {s : ℝ}
    (hs : lineGood x1 x2 v1 v2 s) :
    HasDerivAt (deriv (lineVol x1 x2 v1 v2))
      ((-(Real.cos (x1 + s * v1) / Real.sin (x1 + s * v1)) * v1) * v1
        + (-(Real.cos (x2 + s * v2) / Real.sin (x2 + s * v2)) * v2) * v2
        + (-(Real.cos (Real.pi - (x1 + s * v1) - (x2 + s * v2))
              / Real.sin (Real.pi - (x1 + s * v1) - (x2 + s * v2))) * (-(v1 + v2)))
            * (-(v1 + v2))) s := by
  have hEq : Set.EqOn (deriv (lineVol x1 x2 v1 v2))
      (fun s => (-Real.log (2 * Real.sin (x1 + s * v1))) * v1
        + (-Real.log (2 * Real.sin (x2 + s * v2))) * v2
        + (-Real.log (2 * Real.sin (Real.pi - (x1 + s * v1) - (x2 + s * v2))))
            * (-(v1 + v2)))
      {s : ℝ | lineGood x1 x2 v1 v2 s} := by
    intro s' hs'
    exact (hasDerivAt_lineVol hs').deriv
  have hsm : s ∈ {s : ℝ | lineGood x1 x2 v1 v2 s} := hs
  obtain ⟨hA0, hAπ, hB0, hBπ, hC0, hCπ⟩ := hs
  have hA : HasDerivAt (fun s : ℝ => x1 + s * v1) v1 s := by
    simpa using ((hasDerivAt_id s).mul_const v1).const_add x1
  have hB : HasDerivAt (fun s : ℝ => x2 + s * v2) v2 s := by
    simpa using ((hasDerivAt_id s).mul_const v2).const_add x2
  have hC : HasDerivAt (fun s : ℝ => Real.pi - (x1 + s * v1) - (x2 + s * v2))
      (-(v1 + v2)) s := by
    have h := ((hasDerivAt_const s Real.pi).sub hA).sub hB
    rw [show -(v1 + v2) = (0 : ℝ) - v1 - v2 by ring]
    exact h
  have DA := ((hasDerivAt_neg_log_two_sin hA0 hAπ).comp s hA).mul_const v1
  have DB := ((hasDerivAt_neg_log_two_sin hB0 hBπ).comp s hB).mul_const v2
  have DC := ((hasDerivAt_neg_log_two_sin hC0 hCπ).comp s hC).mul_const (-(v1 + v2))
  have hsum := (DA.add DB).add DC
  refine hsum.congr_of_eventuallyEq ?_
  exact Filter.eventuallyEq_of_mem
    ((isOpen_lineGood x1 x2 v1 v2).mem_nhds hsm) hEq
end QOU.Archimedean
