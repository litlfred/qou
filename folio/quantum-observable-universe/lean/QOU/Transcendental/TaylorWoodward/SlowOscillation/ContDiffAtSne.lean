/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.SinAng

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `contDiffAt_sne`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem contDiffAt_sne {n : ℕ∞} (hc : ContDiffAt ℝ n c y) (h : c y ^ 2 < 1) : ContDiffAt ℝ n (sinCoef c) y :=
  (contDiffAt_const.sub (hc.pow 2)).sqrt (by linarith [h] : (0 : ℝ) < 1 - c y ^ 2).ne'

end

end MathlibExt.SlowOscillation
