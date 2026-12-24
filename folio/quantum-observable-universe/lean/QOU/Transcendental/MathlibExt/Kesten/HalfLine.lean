import QOU.Transcendental.MathlibExt.Kesten.Norm
import MathlibExt.WeightedGraph.HalfLine

/-!
# The norm of the fusion half-line

The fusion graph of the two-dimensional representation of `U_q(sl₂)`, for `q > 0`, is the half-line `0 - 1 - 2 - ⋯`
(`WeightedGraph.halfLine`). Its norm on `ℓ²(ℕ)` is `2`, for every `q`: the matrix does not depend on `q`, and for `q = 1` the graph is
amenable with eigenvalue `2`.

Archimedean step: T3 halfLine_norm

-- Ref: [popa1994]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false

namespace MathlibExt.WeightedGraph

/-- The norm of the half-line on `ℓ²(ℕ)` is `2`. -/
theorem halfLine_norm (𝕜 : Type*) [RCLike 𝕜] {q : ℝˣ} (hq : 0 < (q : ℝ)) : ‖(halfLine q hq).l2op 𝕜‖ = 2 := by
  have h : (halfLine q hq).l2op 𝕜 = (halfLine (1 : ℝˣ) one_pos).l2op 𝕜 := by ext x a; rfl
  rw [h, (halfLine (1 : ℝˣ) one_pos).kesten_norm.2.2 halfLine_amenable_one]
  change ((1 : ℝˣ) : ℝ) + ((1⁻¹ : ℝˣ) : ℝ) = 2
  simp; norm_num

end MathlibExt.WeightedGraph
