import QOU.Core.VectorAction
import QOU.Core.SlTwoEntries
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgePoint.AxisPointSwap

/-!
# The points of a geodesic

Two vectors `A, B ∈ ℂ²` of determinant `1` give a point on the geodesic from `[A]` to `[B]`. It depends on the lengths only: it does not change when `A` and
`B` are multiplied by numbers of absolute value `1`, or change places.

Archimedean step: T1 axisPoint_scale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.HyperbolicVolume.Angled Complex

attribute [local instance] mobiusAction

/-- An element of `SL(2, ℂ)` moves the point. -/
theorem smul_axisPoint (γ : SL2C) {A B A' B' : Fin 2 → ℂ} (h : bracket A B = 1) (h' : bracket A' B' = 1)
    (hA : ∀ i, A' i = γ i 0 * A 0 + γ i 1 * A 1) (hB : ∀ i, B' i = γ i 0 * B 0 + γ i 1 * B 1) : γ • axisPoint A B h = axisPoint A' B' h' := by
  have e : colMatrix A' B' h' = γ * colMatrix A B h := by
    refine QOU.Core.SlTwoEntries.sl_ext fun i j => ?_
    rw [QOU.Core.VectorAction.entry_mul]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, slMk, hA, hB]
  rw [axisPoint, axisPoint, e, mul_smul]

end QOU.HyperbolicVolume.Neumann
