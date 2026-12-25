/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAtGg

set_option autoImplicit false

/-!
# EdgeSpace: `contDiffAt_amp`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem contDiffAt_amp {n : ℕ∞} (h : y ∈ edgeDom) : ContDiffAt ℝ n waveAmp y :=
  ((contDiffAt_sn h).sqrt (sn_pos h).ne').inv (Real.sqrt_pos.2 (sn_pos h)).ne'

end EdgeSpace

end

end QOU.TaylorWoodward
