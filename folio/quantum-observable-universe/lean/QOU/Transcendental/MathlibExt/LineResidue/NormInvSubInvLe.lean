/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import QOU.Transcendental.MathlibExt.LineResidue.NormInvSubLe

/-!
# Residues along horizontal lines

Archimedean step: T3 `norm_inv_sub_inv_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- bound for a difference of simple poles -/
theorem norm_inv_sub_inv_le {a b : ℂ} : ∃ C X : ℝ, ∀ s : ℂ, X ≤ |s.re| → ‖(s - a)⁻¹ - (s - b)⁻¹‖ ≤ C / s.re ^ 2 := by
  refine ⟨4 * ‖a - b‖, 2 * |a.re| + 2 * |b.re| + 1, fun s hs => ?_⟩
  have ha := abs_nonneg a.re; have hb := abs_nonneg b.re
  have h1 := norm_inv_sub_le (a := a) (s := s) (by linarith)
  have h2 := norm_inv_sub_le (a := b) (s := s) (by linarith)
  have hne : ∀ c : ℂ, |c.re| < |s.re| → s - c ≠ 0 := fun c hc h => by
    rw [sub_eq_zero.1 h] at hc; exact lt_irrefl _ hc
  have na := hne a (by linarith)
  have nb := hne b (by linarith)
  have e : (s - a)⁻¹ - (s - b)⁻¹ = (a - b) * ((s - a)⁻¹ * (s - b)⁻¹) := by field_simp; ring
  rw [e, norm_mul, norm_mul]
  calc _ ≤ ‖a - b‖ * (2 / |s.re| * (2 / |s.re|)) := by gcongr
    _ = _ := by rw [← sq_abs]; field_simp; ring

end Complex.LineResidue
