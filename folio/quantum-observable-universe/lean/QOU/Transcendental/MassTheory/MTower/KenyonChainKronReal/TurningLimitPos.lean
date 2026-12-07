import QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal.TurningTendsto

/-!
# `KenyonChainKronReal`, step 6 of 11: `turning_limit_pos`

Split from `QOU.Transcendental.MassTheory.MTower.KenyonChainKronReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KenyonChainKronReal.lean`.

Archimedean step: T3 turning_limit_pos
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open MathlibExt.Electrical.Ladder Filter Topology Real

variable {q : ℝ}
/-- The limiting turning is positive: `4 arctan q − π > 0` for `q > 1`. -/
theorem turning_limit_pos (hq : 1 < q) : 0 < 4 * Real.arctan q - π := by
  have := Real.arctan_strictMono hq
  rw [Real.arctan_one] at this
  linarith

/-! ### Grounded direct-rung class (H4)

Each rail edge `v_k v_{k+1}` (conductance `1`, half-angle `π/4`) bounds a face whose other edges
are the rungs to ground at its ends (conductance `m²`, half-angle `arctan m²`) and ground–ground
edges. Isoradial face closure (`Σ θ = (n − 2)π/2` over the face's `n` edges, each `θ < π/2`)
needs `π/4 + 2 arctan m² ≥ π/2`. This fails whenever `m⁴ + 2m² < 1`
(`direct_rung_closure_fails`), in particular for `1 < q ≤ 3/2`, which contains `q₀`
(`direct_rung_closure_fails_q`). -/

end QOU.MassTheory.MTower.KenyonChainKron
