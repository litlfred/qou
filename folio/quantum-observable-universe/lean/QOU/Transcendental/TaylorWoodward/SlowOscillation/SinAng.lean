/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.CosAng

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `sin_ang`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem sin_ang : Real.sin (arcAngle c y) = sinCoef c y := Real.sin_arccos _

end

end MathlibExt.SlowOscillation
