/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.HasEdgesOf

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `gramDet_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem gramDet_eq {l : Fin 4 → Fin 4 → ℝ} (s : ∀ a b, l a b = l b a) (z : ∀ a, l a a = 0) : gramDet l = -(toSpace l).gram := by
  rw [← det_coshes, gramDet, MathlibExt.LightCone.det_comb_neg, show (fun a b => Real.cosh (l a b)) = (toSpace l).coshes from ?_]
  ext a b
  fin_cases a <;> fin_cases b <;> simp [EdgeSpace.coshes, toSpace, z] <;> rw [s]

end

end QOU.TaylorWoodward
