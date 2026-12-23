/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Residues along horizontal lines

Archimedean step: T3 `integrable_of_bound`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- continuous + decays like 1/re² on a line -/
theorem integrable_of_bound {f : ℝ → ℂ} {C X : ℝ} (hf : Continuous f) (hb : ∀ x, X ≤ |x| → ‖f x‖ ≤ C / x ^ 2) :
    Integrable f := by
  obtain ⟨M, hM⟩ := (isCompact_Icc (a := -(|X| + 1)) (b := |X| + 1)).exists_bound_of_continuousOn hf.continuousOn
  refine ((integrable_inv_one_add_sq).const_mul (|M| * (1 + (|X| + 1) ^ 2) + 2 * |C|)).mono'
    hf.aestronglyMeasurable (Eventually.of_forall fun x => ?_)
  have hp : 0 < 1 + x ^ 2 := by positivity
  rw [← div_eq_mul_inv, le_div_iff₀ hp]
  have hX := abs_nonneg X
  rcases le_or_gt |x| (|X| + 1) with h | h
  · have h2 := (hM x (abs_le.1 h)).trans (le_abs_self M)
    have h3 : x ^ 2 ≤ (|X| + 1) ^ 2 := by rw [← sq_abs x]; gcongr
    calc _ ≤ |M| * (1 + (|X| + 1) ^ 2) := by gcongr
      _ ≤ _ := by linarith [abs_nonneg C]
  · have h2 := hb x (by linarith [le_abs_self X])
    have h3 : 1 ≤ x ^ 2 := by rw [← sq_abs]; nlinarith
    have h4 : ‖f x‖ ≤ |C| / x ^ 2 := h2.trans (by gcongr; exact le_abs_self C)
    calc _ ≤ |C| / x ^ 2 * (1 + x ^ 2) := by gcongr
      _ ≤ |C| / x ^ 2 * (2 * x ^ 2) := by gcongr; linarith
      _ = 2 * |C| := by
          have hx0 : x ^ 2 ≠ 0 := by positivity
          rw [mul_left_comm, div_mul_cancel₀ _ hx0]
      _ ≤ _ := by have : 0 ≤ |M| * (1 + (|X| + 1) ^ 2) := by positivity
                  linarith

end Complex.LineResidue
