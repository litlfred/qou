import QOU.Core.QTetrahedronShape
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

set_option autoImplicit false

/-!
# The shape of the q-tetrahedron as a complex number: `qShapePair`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `qShapePair`
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron
open QOU.Core.QTetrahedronShape

/-- The shape `(1 + i s) / (1 + q)`, `s = √(q + 1 + q⁻¹)`, of the q-tetrahedron. -/
noncomputable def qShape (q : ℝ) : ℂ := ⟨1 / (1 + q), √(q + 1 + q⁻¹) / (1 + q)⟩

/-- The shape and its complex conjugate are the two shapes of `QShapePair`. -/
theorem qShapePair {q : ℝ} (hq : 0 < q) :
    QShapePair (algebraMap ℝ ℂ q) (algebraMap ℝ ℂ q⁻¹) (qShape q)
      ((starRingEnd ℂ) (qShape q)) := by
  have hqi := inv_pos.mpr hq
  have h1 : (1 + q) ≠ 0 := by positivity
  have hs : √(q + 1 + q⁻¹) ^ 2 = q + 1 + q⁻¹ := Real.sq_sqrt (by positivity)
  refine ⟨?_, ?_, ?_⟩
  · rw [← map_mul, mul_inv_cancel₀ hq.ne', map_one]
  · rw [mul_conj, normSq_apply]
    simp only [qShape, coe_algebraMap]
    congr 1
    calc _ = (1 + √(q + 1 + q⁻¹) ^ 2) / (1 + q) ^ 2 := by field_simp
      _ = q⁻¹ := by rw [hs]; field_simp; ring
  · rw [add_conj]
    simp only [qShape, coe_algebraMap]
    rw [← ofReal_one, ← ofReal_add, ← ofReal_mul]
    rw [show (1 + q) * (2 * (1 / (1 + q))) = 2 by field_simp]
    norm_num

end QOU.HyperbolicVolume.QTetrahedron
