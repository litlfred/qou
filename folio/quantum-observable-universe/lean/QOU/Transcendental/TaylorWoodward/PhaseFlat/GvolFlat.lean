/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseFlat.ThBdd

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `gvol_flat`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem gvol_flat {l : Filter ℝ} {z : ℝ → EdgeSpace} (g : Tendsto (fun x => gram (z x)) l (𝓝 0)) :
    Tendsto (fun x => gvol (z x)) l (𝓝 0) := by
  set M := mass (fun i j : Fin 4 => if i = j then (1 : ℝ) else 0)
  have u : Tendsto (fun x => 2 * √(gram (z x)) * M) l (𝓝 0) := by
    simpa using ((Real.continuous_sqrt.tendsto _).comp g |>.const_mul 2).mul_const M
  refine squeeze_zero (fun x => ?_) (fun x => ?_) u
  · unfold gvol; have := mass_nonneg (coshes (z x)); positivity
  · unfold gvol; have := mass_le (coshes_unital (z x)); gcongr

end EdgeSpace

end

end QOU.TaylorWoodward
