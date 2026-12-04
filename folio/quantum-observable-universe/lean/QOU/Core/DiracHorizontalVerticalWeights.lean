import Mathlib.Algebra.Module.Basic
import Mathlib.Tactic.Module

/-!
# The categorical Dirac operator fixes the horizontal and vertical weights

Bean `qou-l4t2`. Carl (2026-12-04 2:55 PM): "Dirac / Lagrangian give horiz/vert". The
corpus Dirac operator (`def:categorical-dirac-operator`, `reeb-coefficient-is-hbar-q`) is

  `D_∇ = q⁻¹ ∇ + ħ_q ι_ξ∇`,  `ħ_q = 1 − q⁻¹`.

Split `∇ = ∇_H + ∇_V` into its horizontal part and its vertical (Reeb, `ι_ξ`) part. Then
`D_∇ = q⁻¹ ∇_H + 1·∇_V` (`dirac_split`): the Reeb direction has weight exactly `1`, because
`q⁻¹ + ħ_q = 1` (`convex_pair`), and every other direction has weight `q⁻¹`. In the
Lagrangian / Laplacian (`D²`, no cross terms between the split parts) the weights square
to `q⁻²` (horizontal) and `1` (vertical) (`squared_weights`). These are exactly the corpus
Peter–Weyl weights: the spatial part contributes `q⁻²|k|²`, and the Reeb part has weight `1`.

So the Dirac operator **derives** the weights. It does not say which axis of the per-loop
plane is horizontal. Any direction other than `ξ` gets `q⁻¹`, including the radial direction
`r∂_r` of the cone, even though the complex structure pairs `r∂_r` with `ξ`
(`J(r∂_r) = ξ`). `D_∇` treats `ξ` and `Jξ` differently, so it is not `J`-invariant on the
fibre line, and the gap is exactly `ħ_q` (`dirac_breaks_J`). No `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.DiracHorizontalVerticalWeights

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- `ħ_q = 1 − q⁻¹`, written with `qi` standing for `q⁻¹`. -/
def hbarQ (qi : R) : R := 1 - qi

/-- **Convex pair.** `q⁻¹ + ħ_q = 1`. -/
theorem convex_pair (qi : R) : qi + hbarQ qi = 1 := by unfold hbarQ; ring

/-- **The Dirac split.** `q⁻¹(∇_H + ∇_V) + ħ_q ∇_V = q⁻¹ ∇_H + ∇_V`. -/
theorem dirac_split (qi : R) (gH gV : M) :
    qi • (gH + gV) + hbarQ qi • gV = qi • gH + gV := by
  unfold hbarQ; module

/-- **Squared weights.** Horizontal `(q⁻¹)²`, vertical `(q⁻¹ + ħ_q)² = 1`. -/
theorem squared_weights (qi : R) : (qi + hbarQ qi) ^ 2 = 1 := by
  rw [convex_pair]; ring

/-- **`D` breaks `J` on the fibre line by exactly `ħ_q`.** The weight of `ξ` minus the weight
of its `J`-partner `r∂_r` (a non-Reeb direction, so weight `q⁻¹`) is `ħ_q`. -/
theorem dirac_breaks_J (qi : R) : (qi + hbarQ qi) - qi = hbarQ qi := by ring

end QOU.Core.DiracHorizontalVerticalWeights
