/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.ContDiffAtAng

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `contDiffAt_amp`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

theorem contDiffAt_amp {n : ℕ∞} (hc : ContDiffAt ℝ n c y) (h : c y ^ 2 < 1) : ContDiffAt ℝ n (waveAmp c) y :=
  ((contDiffAt_sne hc h).sqrt (sne_pos h).ne').inv (Real.sqrt_pos.2 (sne_pos h)).ne'

end

end MathlibExt.SlowOscillation
