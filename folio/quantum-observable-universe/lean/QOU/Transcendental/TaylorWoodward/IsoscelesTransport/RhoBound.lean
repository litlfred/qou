/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport.Normalised

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on: `rho_bound`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

theorem rho_bound {h C : ℝ} (C0 : 0 ≤ C) (hx : 0 < y.1) (h1 : 0 < y.1 + 2 * h) (hh : |h| ≤ 1) (hC : C * h ^ 2 ≤ 1)
    (o : |iG (shift y h) / √(iG (shift y (2 * h)) * iG y) - 1| ≤ C * h ^ 2) :
    |rho h y - 1| ≤ (200 + C) * (h ^ 2 + h ^ 2 / (y.1 * (y.1 + 2 * h))) := by
  have t := tau_bound hx h1 hh
  have p := div_nonneg (sq_nonneg h) (mul_pos hx h1).le
  rw [rho]
  generalize iG (shift y h) / √(iG (shift y (2 * h)) * iG y) = g at *
  generalize h ^ 2 / (y.1 * (y.1 + 2 * h)) = Q at *
  have g2 : |g| ≤ 2 := by
    have := abs_add_le (g - 1) 1
    rw [sub_add_cancel, abs_one] at this; linarith
  rw [show edgeRatio y.1 h * g - 1 = (edgeRatio y.1 h - 1) * g + (g - 1) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul]
  have q := mul_le_mul t g2 (abs_nonneg _) (by positivity)
  nlinarith [mul_nonneg C0 p]

end IsoSpace

end

end QOU.TaylorWoodward
