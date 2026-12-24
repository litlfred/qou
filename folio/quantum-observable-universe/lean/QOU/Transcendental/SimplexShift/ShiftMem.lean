/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.SimplexShift.Defs
import Mathlib.Algebra.BigOperators.Field

/-!
# Shifts of a simplex: a shift stays in the simplex

The overview is in `QOU.Transcendental.SimplexShift`.

Archimedean step: T3 `shift_mem`
-/

set_option autoImplicit false

namespace QOU.Archimedean.SimplexShift

open Finset

variable {ι : Type*} [Fintype ι]

/-- A shift maps the simplex to itself, and a coordinate is zero exactly when it was zero. -/
theorem shift_mem (S : ι → ι → ℝ) {p : ι → ℝ} (hp : p ∈ stdSimplex ℝ ι) :
    0 < ∑ u, p u * factor S p u ∧ shift S p ∈ stdSimplex ℝ ι ∧ ∀ v, shift S p v = 0 ↔ p v = 0 := by
  have hf : ∀ u, 0 < factor S p u := fun u => Real.exp_pos _
  have h0 : ∀ u, 0 ≤ p u * factor S p u := fun u => mul_nonneg (hp.1 u) (hf u).le
  have hZ : 0 < ∑ u, p u * factor S p u := by
    refine lt_of_le_of_ne (sum_nonneg fun u _ => h0 u) fun h => ?_
    have h1 := (sum_eq_zero_iff_of_nonneg fun u _ => h0 u).1 h.symm
    have h2 : ∑ u, p u = 0 := sum_eq_zero fun u hu => by simpa [(hf u).ne'] using h1 u hu
    rw [hp.2] at h2
    exact one_ne_zero h2
  refine ⟨hZ, ⟨fun v => div_nonneg (h0 v) hZ.le, ?_⟩, fun v => ?_⟩
  · simp only [shift]; rw [← sum_div, div_self hZ.ne']
  · simp [shift, hZ.ne', (hf v).ne']

end QOU.Archimedean.SimplexShift
