import QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave.ConvexTetSimplex
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 3 of 9: `isOpen_lineGood`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 isOpen_lineGood
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set
open _root_.IdealTetrahedronConcavity

/-! ## The line restriction and its second derivative -/

/-- The three angle coordinates along the line `s ↦ (x₁ + s v₁, x₂ + s v₂)` all
lie in `(0, π)` — the good set on which `g = V ∘ line` is twice differentiable. -/
def lineGood (x1 x2 v1 v2 : ℝ) (s : ℝ) : Prop :=
  0 < x1 + s * v1 ∧ x1 + s * v1 < Real.pi ∧
  0 < x2 + s * v2 ∧ x2 + s * v2 < Real.pi ∧
  0 < Real.pi - (x1 + s * v1) - (x2 + s * v2) ∧
    Real.pi - (x1 + s * v1) - (x2 + s * v2) < Real.pi

theorem isOpen_lineGood (x1 x2 v1 v2 : ℝ) :
    IsOpen {s : ℝ | lineGood x1 x2 v1 v2 s} := by
  have cA : Continuous fun s : ℝ => x1 + s * v1 := by fun_prop
  have cB : Continuous fun s : ℝ => x2 + s * v2 := by fun_prop
  have cC : Continuous fun s : ℝ => Real.pi - (x1 + s * v1) - (x2 + s * v2) := by
    fun_prop
  have hset : {s : ℝ | lineGood x1 x2 v1 v2 s} =
      (fun s => x1 + s * v1) ⁻¹' Ioo 0 Real.pi ∩
      (fun s => x2 + s * v2) ⁻¹' Ioo 0 Real.pi ∩
      (fun s => Real.pi - (x1 + s * v1) - (x2 + s * v2)) ⁻¹' Ioo 0 Real.pi := by
    ext s
    simp only [lineGood, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_preimage,
      Set.mem_Ioo]
    tauto
  rw [hset]
  exact ((cA.isOpen_preimage _ isOpen_Ioo).inter
    (cB.isOpen_preimage _ isOpen_Ioo)).inter (cC.isOpen_preimage _ isOpen_Ioo)
end QOU.Archimedean
