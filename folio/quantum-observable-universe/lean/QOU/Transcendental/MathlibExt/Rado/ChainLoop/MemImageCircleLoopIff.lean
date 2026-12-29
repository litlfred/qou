/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsLoopCircleLoop

/-!
# The boundary loop of a cycle of arcs: `mem_image_circleLoop_iff`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `mem_image_circleLoop_iff`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

theorem mem_image_circleLoop_iff (z : ℂ) :
    z ∈ sphere (0 : ℂ) 1 ↔ cplx z ∈ circleLoop '' I := by
  constructor
  · intro hz
    have hz1 : ‖z‖ = 1 := by simpa using hz
    have hcz := CellStructure.eq_cis_of_arg hz1 (θ := Complex.arg z) rfl
    have hpi := Real.pi_pos
    by_cases ha : 0 ≤ Complex.arg z
    · refine ⟨Complex.arg z / (2 * Real.pi), ⟨by positivity, ?_⟩, ?_⟩
      · rw [div_le_one (by positivity)]; linarith [Complex.arg_le_pi z]
      · unfold circleLoop
        rw [show 2 * Real.pi * (Complex.arg z / (2 * Real.pi)) = Complex.arg z by field_simp,
          ← hcz]
    · refine ⟨Complex.arg z / (2 * Real.pi) + 1, ⟨?_, ?_⟩, ?_⟩
      · have := Complex.neg_pi_lt_arg z
        have : -(1 : ℝ) ≤ Complex.arg z / (2 * Real.pi) := by
          rw [le_div_iff₀ (by positivity)]; linarith
        linarith
      · have : Complex.arg z / (2 * Real.pi) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith)
          (by positivity)
        linarith
      · unfold circleLoop
        rw [show 2 * Real.pi * (Complex.arg z / (2 * Real.pi) + 1) =
          Complex.arg z + 2 * Real.pi by field_simp, cis_add_two_pi, ← hcz]
  · rintro ⟨t, -, ht⟩
    unfold circleLoop at ht
    rw [← cplx.injective ht]
    simp [CellStructure.norm_cis]

end MathlibExt.Rado
