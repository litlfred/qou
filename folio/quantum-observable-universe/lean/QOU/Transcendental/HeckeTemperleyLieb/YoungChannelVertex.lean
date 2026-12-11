import QOU.BraidsAndKnots.YoungChannelVertexAlgebraic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Young-Channel Vertex Energy & Tensor-Swap Antisymmetry

The matrix-free `[CommRing R]` `H₂(q)` channel projector and weight identities live in
`QOU.BraidsAndKnots.YoungChannelVertexAlgebraic`. This module defines the real logarithmic
vertex transition energy `vertexEnergy` and proves its antisymmetry under tensor-order swap.

Archimedean step: T3 vertexEnergy_swap
-/

namespace QOU.QBeta.YoungChannelVertex

/-- Real channel Gibbs weight of basis state `s ∈ {0 (ud), 1 (du)}`:
`2 / (q + q⁻¹)` for `ud` and `(q² + q⁻²) / (q + q⁻¹)` for `du`. -/
noncomputable def stateWeight (q : ℝ) (s : Fin 2) : ℝ :=
  if s = 0 then 2 / (q + q⁻¹) else (q ^ 2 + q⁻¹ ^ 2) / (q + q⁻¹)

/-- Vertex energy for a transition from a state of weight `Wi` to one of weight `Wf`. -/
noncomputable def vertexEnergy (E₀ Wi Wf : ℝ) : ℝ :=
  E₀ * Real.log (Wi / Wf)

/-- Swapping the tensor order swaps the two weights, which negates the logarithmic vertex energy. -/
theorem vertexEnergy_swap (E₀ Wi Wf : ℝ) (hi : 0 < Wi) (hf : 0 < Wf) :
    vertexEnergy E₀ Wf Wi = -vertexEnergy E₀ Wi Wf := by
  unfold vertexEnergy
  rw [Real.log_div hf.ne' hi.ne', Real.log_div hi.ne' hf.ne']
  ring

end QOU.QBeta.YoungChannelVertex
