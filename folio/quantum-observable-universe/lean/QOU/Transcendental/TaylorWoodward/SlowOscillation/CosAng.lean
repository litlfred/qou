/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.SnePos

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `cos_ang`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem cos_ang (h : c y ^ 2 < 1) : Real.cos (arcAngle c y) = c y :=
  have q := abs_le_of_sq_le_sq' (a := c y) (b := 1) (by linarith) zero_le_one
  Real.cos_arccos q.1 q.2

end

end MathlibExt.SlowOscillation
