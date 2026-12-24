/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.CoshesDeriv

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `dcoshes_continuous`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

theorem dcoshes_continuous (x : ℝ) (i j : Fin 4) : Continuous fun t => dcoshes (x + t) i j := by
  have edgeCos : Continuous fun t => Real.sinh (x + t) := by fun_prop
  fin_cases i <;> fin_cases j <;> simp [dcoshes, edgeCos, continuous_const]

end EdgeSpace

end

end QOU.TaylorWoodward
