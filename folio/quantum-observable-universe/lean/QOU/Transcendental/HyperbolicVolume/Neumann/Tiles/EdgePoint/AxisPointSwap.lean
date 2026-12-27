import QOU.Core.VectorAction
import QOU.Core.SlTwoEntries
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgePoint.AxisPointScale

/-!
# The points of a geodesic: `axisPoint_swap`

Archimedean step: T1 axisPoint_swap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.HyperbolicVolume.Angled Complex

attribute [local instance] mobiusAction

/-- **The two vectors change places.** -/
theorem axisPoint_swap {A B : Fin 2 → ℂ} (h : bracket A B = 1) (h' : bracket B (-A) = 1) : axisPoint B (-A) h' = axisPoint A B h := by
  let u : SL2C := slMk 0 (-1) 1 0 (by ring)
  have hu : IsUnitary u := by
    refine ⟨?_, ?_⟩
    · show (1 : ℂ) = -star (-1)
      simp
    · show (0 : ℂ) = star 0
      simp
  have e : colMatrix B (-A) h' = colMatrix A B h * u := by
    refine QOU.Core.SlTwoEntries.sl_ext fun i j => ?_
    rw [QOU.Core.VectorAction.entry_mul]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, u, slMk]
  rw [axisPoint, e, mul_smul, hu.smul_origin, axisPoint]

end QOU.HyperbolicVolume.Neumann
