/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.SolEq

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `solDeriv_eq`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem solDeriv_eq (z s : ℝ) : solDeriv z = I * (rayDir * rayInt rayDir 1 (-(I * s)) z + I * rayInt (-I) 1 (-(I * s)) z) := by
  have h := ((hasDerivAt_rayInt ray_neg.1 zero_le_one (-(I * s)) z).const_mul rayDir).add ((hasDerivAt_rayInt ray_neg.2 zero_le_one (-(I * s)) z).const_mul I)
  have e : sol = fun z => rayDir * rayInt rayDir 0 (-(I * s)) z + I * rayInt (-I) 0 (-(I * s)) z := funext fun z => sol_eq z s
  have q := hasDerivAt_sol z
  rw [e] at q
  rw [q.unique h]; ring

end

end QOU.TaylorWoodward.AiryIntegral
