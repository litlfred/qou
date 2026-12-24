/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.QuasiPeriods.FaddeevRecipAddOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `faddeevRecip_add_tau`

The integrand under `y ↦ y + 1` and `y ↦ y + τ`.

Archimedean step: T3 `faddeevRecip_add_tau`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem faddeevRecip_add_tau {τ y : ℂ} (h : τ ∈ slitPlane) (hy : ¬ LatCone τ (y - 1)) : faddeevRecip y τ = (1 - e y) * faddeevRecip (y + τ) τ := by
  have hτ0 := slitPlane_ne_zero h
  have hG : e (-((y - (1 + τ) / 2) ^ 2 / (2 * τ))) = -(e (-((y + τ - (1 + τ) / 2) ^ 2 / (2 * τ))) * e y) := by
    rw [show -((y - (1 + τ) / 2) ^ 2 / (2 * τ)) = -((y + τ - (1 + τ) / 2) ^ 2 / (2 * τ)) + y - 1 / 2 by field_simp; ring,
      e_sub, e_add, e_half, div_neg, div_one]
  have h1 := e_ne_zero y
  unfold faddeevRecip
  rw [show 1 + τ - y = (1 - y) + τ by ring, faddeevPhi_add_tau h (by rwa [neg_sub]), show 1 + τ - (y + τ) = 1 - y by ring,
    e_sub, e_one, hG]
  field_simp; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
