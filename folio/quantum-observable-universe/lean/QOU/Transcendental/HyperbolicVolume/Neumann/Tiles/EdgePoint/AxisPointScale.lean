import QOU.Core.VectorAction
import QOU.Core.SlTwoEntries
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket

/-!
# The points of a geodesic: `axisPoint_scale`

Archimedean step: T1 axisPoint_scale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.HyperbolicVolume.Angled Complex

attribute [local instance] mobiusAction

/-- The matrix with the columns `A, B`. -/
def colMatrix (A B : Fin 2 → ℂ) (h : bracket A B = 1) : SL2C := slMk (A 0) (B 0) (A 1) (B 1) (by
  rw [← h, bracket]
  ring)

/-- The point given by two vectors of determinant `1`. -/
noncomputable def axisPoint (A B : Fin 2 → ℂ) (h : bracket A B = 1) : Fin 3 → ℝ := colMatrix A B h • origin

/-- **The point depends on the lengths only.** -/
theorem axisPoint_scale {A B A' B' : Fin 2 → ℂ} (h : bracket A B = 1) (h' : bracket A' B' = 1) {a b : ℂ} (hA : A' = a • A) (hB : B' = b • B) (ha : ‖a‖ = 1) :
    axisPoint A' B' h' = axisPoint A B h := by
  have hab : a * b = 1 := by
    rw [← h', hA, hB, ← mul_one (a * b), ← h]
    simp only [bracket, Pi.smul_apply, smul_eq_mul]
    ring
  have h1 : a * star a = 1 := by
    rw [star_def, mul_conj, normSq_eq_norm_sq, ha]
    simp
  have hb : b = star a := by linear_combination star a * hab - b * h1
  let u : SL2C := slMk a 0 0 b (by rw [hab]; ring)
  have hu : IsUnitary u := by
    refine ⟨?_, ?_⟩
    · show (0 : ℂ) = -star 0
      simp
    · exact hb
  have e : colMatrix A' B' h' = colMatrix A B h * u := by
    refine QOU.Core.SlTwoEntries.sl_ext fun i j => ?_
    rw [QOU.Core.VectorAction.entry_mul]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, u, slMk, hA, hB, mul_comm]
  rw [axisPoint, e, mul_smul, hu.smul_origin, axisPoint]

end QOU.HyperbolicVolume.Neumann
