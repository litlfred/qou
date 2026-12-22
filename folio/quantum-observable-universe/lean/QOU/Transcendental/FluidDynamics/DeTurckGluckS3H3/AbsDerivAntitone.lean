/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.AbsDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Distances
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelAtDiameter
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelDerivAntitone

/-!
# DeTurck–Gluck on `S³` and `H³`: the length of the kernel decreases up to the diameter

Archimedean step: T3 `absDeriv_le_of_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

variable {g : Geometry} (X : ConstCurvature3Space g)

/-- `|φ'|` at a distance at least `R` is at most `|φ'(R)|`, and the reverse below `R`. -/
theorem absDeriv_le_of_le {r s : ℝ} (hr : 0 < r) (hrs : r ≤ s) (hs : g = .sphere → s ≤ π) :
    |deriv (kernel g) s| ≤ |deriv (kernel g) r| := by
  have key : s ∈ distances g → |deriv (kernel g) s| ≤ |deriv (kernel g) r| := fun hms => by
    have hmr : r ∈ distances g := by
      rcases hrs.eq_or_lt with rfl | h
      · exact hms
      · exact mem_distances_of_lt hr h hs
    rw [absDeriv_eq g hms, absDeriv_eq g hmr]
    exact kernelDeriv_antitoneOn g hmr hms hrs
  cases g with
  | hyperbolic => exact key (hr.trans_le hrs)
  | sphere =>
    rcases (hs rfl).eq_or_lt with h | h
    · rw [h, deriv_kernel_sphere_pi, abs_zero]; exact abs_nonneg _
    · exact key ⟨hr.trans_le hrs, h⟩

end QOU.FluidDynamics.DeTurckGluck
