/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodSwap01

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `serr_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem serr_swap23 (H : IsPhase Φ) {h : ℝ} {N : Lab} (hz : pos h N ∈ tetDom) :
    serr Φ h (Lab.swap23 N) = serr Φ h N := by
  rw [serr, serr, show pos h (Lab.swap23 N) = EdgeSpace.swap23 (pos h N) from rfl, val_swap23, gram_swap23, H.s23 _ hz]

end Lab

end

end QOU.TaylorWoodward
