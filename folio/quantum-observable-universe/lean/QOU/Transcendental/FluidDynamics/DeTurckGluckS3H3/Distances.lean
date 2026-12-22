/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic

/-!
# DeTurck–Gluck on `S³` and `H³`: the radii below the radius of a ball

Archimedean step: T3 `mem_distances_of_lt`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- The radii `0 < r ≤ R` are radii of balls of the geometry when `R` is. -/
theorem mem_distances_of_lt {g : Geometry} {r R : ℝ} (h0 : 0 < r) (hr : r < R)
    (hR : g = .sphere → R ≤ π) : r ∈ distances g := by
  cases g with
  | sphere => exact ⟨h0, hr.trans_le (hR rfl)⟩
  | hyperbolic => exact h0

end QOU.FluidDynamics.DeTurckGluck
