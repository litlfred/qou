/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodSwap12

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `serr_swap01`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem serr_swap01 (H : IsPhase Φ) {h : ℝ} {N : Lab} (hz : pos h N ∈ tetDom) :
    serr Φ h (Lab.swap01 N) = serr Φ h N := by
  rw [serr, serr, show pos h (Lab.swap01 N) = EdgeSpace.swap01 (pos h N) from rfl, val_swap01, gram_swap01, H.s01 _ hz]

end Lab

end

end QOU.TaylorWoodward
