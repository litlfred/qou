/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.Rates

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `mass_edge`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-! ### Schläfli's formula -/

theorem mass_edge {l : ℝ} {C : Fin 2 → Fin 2 → ℝ} (h : C = pair (Real.cosh l)) : 2 * Real.sinh l * mass C = l := by
  rw [h, mass_pair]

end EdgeSpace

end

end QOU.TaylorWoodward
