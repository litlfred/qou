/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.ContDiffAtAmp

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `continuousAt_dx`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem continuousAt_dx {f : ℝ × P → ℝ} (hf : ContDiffAt ℝ 3 f y) : ContinuousAt (dx f) y :=
  ((hf.fderiv_right (m := 2) (by norm_num)).clm_apply contDiffAt_const).continuousAt

end

end MathlibExt.SlowOscillation
