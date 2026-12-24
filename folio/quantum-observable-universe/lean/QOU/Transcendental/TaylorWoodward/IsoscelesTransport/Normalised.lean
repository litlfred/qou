/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport.RhoEq

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on: `normalised`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

theorem normalised {h U₁ U₀ U₂ r : ℝ} (hx : 0 < y.1) (h1 : 0 < y.1 + 2 * h) (h2 : 0 < y.1 + 2 * -h) (g0 : 0 < iG y)
    (g1 : 0 < iG (shift y (2 * h))) (g2 : 0 < iG (shift y (2 * -h))) (e : IRec h y U₁ U₀ U₂)
    (o1 : |rho h y - 1| ≤ r) (o2 : |rho (-h) y - 1| ≤ r) (o3 : |2 * (iN h y / iG y) - 2 * ic y| ≤ r) :
    |√(wt (shift y (2 * h))) * U₁ + √(wt (shift y (2 * -h))) * U₂ - 2 * ic y * (√(wt y) * U₀)| ≤
      r * (|√(wt (shift y (2 * h))) * U₁| + |√(wt (shift y (2 * -h))) * U₂| + |√(wt y) * U₀|) := by
  have e1 := rho_eq (U := U₁) hx h1 g0 g1
  have e2 := rho_eq (U := U₂) hx h2 g0 g2
  have s := Real.sinh_pos_iff.2 hx
  have q0 := Real.sqrt_pos.2 g0
  have e3 : 2 * (iN h y / iG y) * (√(wt y) * U₀) =
      2 * Real.sinh y.1 * iN h y * U₀ * √(halfTanh y.1) / (Real.sinh y.1 * √(iG y)) := by
    rw [wt, Real.sqrt_mul (halfTanh_pos hx).le]
    have : iG y = √(iG y) * √(iG y) := (Real.mul_self_sqrt g0.le).symm
    generalize √(iG y) = Q at *
    rw [this]; field_simp
  have e4 : rho h y * (√(wt (shift y (2 * h))) * U₁) + rho (-h) y * (√(wt (shift y (2 * -h))) * U₂) =
      2 * (iN h y / iG y) * (√(wt y) * U₀) := by
    rw [e1, e2, e3, ← e, Real.sinh_neg]; ring
  generalize √(wt (shift y (2 * h))) * U₁ = V₁ at *
  generalize √(wt (shift y (2 * -h))) * U₂ = V₂ at *
  generalize √(wt y) * U₀ = V₀ at *
  rw [show V₁ + V₂ - 2 * ic y * V₀ = -((rho h y - 1) * V₁) + -((rho (-h) y - 1) * V₂) +
    (2 * (iN h y / iG y) - 2 * ic y) * V₀ by linear_combination e4]
  refine (abs_add_three _ _ _).trans ?_
  rw [abs_neg, abs_neg, abs_mul, abs_mul, abs_mul, mul_add, mul_add]
  gcongr

end IsoSpace

end

end QOU.TaylorWoodward
