/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.DcoshesContinuous

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `dcoshes_sum`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

theorem dcoshes_sum (x : ℝ) (m : Fin 4 → Fin 4 → ℝ) : ∑ i, ∑ j, dcoshes x i j * m i j = Real.sinh x * (m 0 1 + m 1 0) := by
  simp [Fin.sum_univ_four, dcoshes]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
