/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.RayIntBump

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `sol_eq`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- both base points can be moved together -/
theorem sol_eq (z s : ℝ) : sol z = rayDir * rayInt rayDir 0 (-(I * s)) z + I * rayInt (-I) 0 (-(I * s)) z := by
  have d : ∀ s : ℝ, HasDerivAt (fun s : ℝ => rayDir * rayInt rayDir 0 (-(I * s)) z - -I * rayInt (-I) 0 (-(I * s)) z) 0 s := fun s =>
    ((hasDerivAt_rayInt_base ray_neg.1 z s).sub (hasDerivAt_rayInt_base ray_neg.2 z s)).congr_deriv (sub_self _)
  have c := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) s 0
  simp only [ofReal_zero, mul_zero, neg_zero, neg_mul, sub_neg_eq_add] at c
  rw [sol]; exact c.symm

end

end QOU.TaylorWoodward.AiryIntegral
