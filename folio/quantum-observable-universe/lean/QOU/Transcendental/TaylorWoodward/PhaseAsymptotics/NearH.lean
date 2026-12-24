/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.TendstoNear

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `near_h`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem near_h (S : Set Lab) (p : EdgeSpace) : Tendsto (fun z : ℝ × Lab => z.1) (nearLabels S p) (𝓝[>] 0) :=
  tendsto_comap.mono_left (inf_le_left.trans inf_le_left)

end Lab

end

end QOU.TaylorWoodward
