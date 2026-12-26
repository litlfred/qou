/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.ContDiffAtSne

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `contDiffAt_ang`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem contDiffAt_ang {n : ℕ∞} (hc : ContDiffAt ℝ n c y) (h : c y ^ 2 < 1) : ContDiffAt ℝ n (arcAngle c) y := by
  have q := abs_lt_of_sq_lt_sq' (a := c y) (b := 1) (by linarith) zero_le_one
  exact ContDiffAt.comp (g := Real.arccos) y (Real.contDiffAt_arccos q.1.ne' q.2.ne) hc

end

end MathlibExt.SlowOscillation
