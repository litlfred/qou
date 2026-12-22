import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.IsOpenLineGood
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 4 of 9: `hasDerivAt_lineVol`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_lineVol
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-- The restriction `g(s) = Λ(A s) + Λ(B s) + Λ(C s)` along the line. -/
noncomputable def lineVol (x1 x2 v1 v2 : ℝ) (s : ℝ) : ℝ :=
  Lob (x1 + s * v1) + Lob (x2 + s * v2)
    + Lob (Real.pi - (x1 + s * v1) - (x2 + s * v2))

/-- First derivative of the line restriction on the good set. -/
theorem hasDerivAt_lineVol {x1 x2 v1 v2 : ℝ} {s : ℝ}
    (hs : lineGood x1 x2 v1 v2 s) :
    HasDerivAt (lineVol x1 x2 v1 v2)
      ((-Real.log (2 * Real.sin (x1 + s * v1))) * v1
        + (-Real.log (2 * Real.sin (x2 + s * v2))) * v2
        + (-Real.log (2 * Real.sin (Real.pi - (x1 + s * v1) - (x2 + s * v2))))
            * (-(v1 + v2))) s := by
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
  have LA := (hasDerivAt_Lob hA0 hAπ).comp s hA
  have LB := (hasDerivAt_Lob hB0 hBπ).comp s hB
  have LC := (hasDerivAt_Lob hC0 hCπ).comp s hC
  exact (LA.add LB).add LC
end QOU.Archimedean
