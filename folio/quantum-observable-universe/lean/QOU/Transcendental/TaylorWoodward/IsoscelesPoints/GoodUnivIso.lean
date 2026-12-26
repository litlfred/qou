/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPoints.GoodIso

set_option autoImplicit false

/-!
# The asymptotics nearLabels isosceles tetrahedra, for all labels: `good_univ_iso`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation IsoSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- **All labels nearLabels an isosceles tetrahedron.** -/
theorem good_univ_iso (H : IsPhase Φ) (hp : IsoPt p) : Good Φ univ p :=
  isosceles_spread H (fun _ h => good_iso H h) p hp

end Lab

end

end QOU.TaylorWoodward
