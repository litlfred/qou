/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodTransfer

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `serr_swap12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem serr_swap12 (H : IsPhase Φ) {h : ℝ} {N : Lab} (hz : pos h N ∈ tetDom) :
    serr Φ h (Lab.swap12 N) = serr Φ h N := by
  rw [serr, serr, show pos h (Lab.swap12 N) = EdgeSpace.swap12 (pos h N) from rfl, val_swap12, gram_swap12, H.s12 _ hz]

end Lab

end

end QOU.TaylorWoodward
