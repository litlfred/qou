import QOU.Transcendental.HyperbolicVolume.Neumann.Link.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket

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
    refine Subtype.ext ?_
    rw [Matrix.SpecialLinearGroup.coe_mul]
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, u, slMk, hA, hB, mul_comm]
  rw [axisPoint, e, mul_smul, hu.smul_origin, axisPoint]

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
    refine Subtype.ext ?_
    rw [Matrix.SpecialLinearGroup.coe_mul]
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, u, slMk]
  rw [axisPoint, e, mul_smul, hu.smul_origin, axisPoint]

/-- An element of `SL(2, ℂ)` moves the point. -/
theorem smul_axisPoint (γ : SL2C) {A B A' B' : Fin 2 → ℂ} (h : bracket A B = 1) (h' : bracket A' B' = 1)
    (hA : ∀ i, A' i = γ i 0 * A 0 + γ i 1 * A 1) (hB : ∀ i, B' i = γ i 0 * B 0 + γ i 1 * B 1) : γ • axisPoint A B h = axisPoint A' B' h' := by
  have e : colMatrix A' B' h' = γ * colMatrix A B h := by
    refine Subtype.ext ?_
    rw [Matrix.SpecialLinearGroup.coe_mul]
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [colMatrix, slMk, hA, hB]
  rw [axisPoint, axisPoint, e, mul_smul]

end QOU.HyperbolicVolume.Neumann
