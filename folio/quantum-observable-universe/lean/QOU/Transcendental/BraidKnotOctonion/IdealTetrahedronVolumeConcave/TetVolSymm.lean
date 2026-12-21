import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.DetEqOneAtOctahedron
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronVolumeConcave`, step 1 of 9: `tetVol_symm₁₂`

Split from `QOU.Transcendental.BraidKnotOctonion.IdealTetrahedronVolumeConcave` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tetVol_symm₁₂
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

open Real Set
open _root_.IdealTetrahedronConcavity

/-- The Lobachevsky volume of the ideal tetrahedron with angle coordinates
`(p.1, p.2)` (third angle `π - p.1 - p.2`): `V(α,β) = Λ(α) + Λ(β) + Λ(π-α-β)`. -/
noncomputable def tetVol (p : ℝ × ℝ) : ℝ :=
  Lob p.1 + Lob p.2 + Lob (Real.pi - p.1 - p.2)

/-- The open angle simplex `{α > 0, β > 0, α + β < π}` — the interior of the
Casson–Rivin angle-structure polytope for the single ideal tetrahedron. -/
def tetSimplex : Set (ℝ × ℝ) :=
  {p | 0 < p.1 ∧ 0 < p.2 ∧ p.1 + p.2 < Real.pi}

/-- `V` is symmetric under the `α ↔ β` swap.  With the third angle
`γ = π - α - β` also symmetric, this is one generator of the `S₃` symmetry of the
volume; the volume is invariant under every angle permutation. -/
theorem tetVol_symm₁₂ (p : ℝ × ℝ) : tetVol (p.2, p.1) = tetVol p := by
  simp only [tetVol]
  ring_nf
end QOU.Archimedean
