/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.PlaneMapEqIff

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `int_near`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `int_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the upper half plane part of the parameter space -/
def UpperPart (ι : Type*) : Set (StateParam ι) := {p | 0 < p.2.im}

theorem int_near (r₀ : ℝ) : ∀ᶠ r : ℝ in 𝓝 r₀, ∀ n : ℤ, r = n → r₀ = n := by
  by_cases h : r₀ = ⌊r₀⌋
  · filter_upwards [Metric.ball_mem_nhds r₀ one_pos] with r hr n hn
    rw [Metric.mem_ball, Real.dist_eq, hn, h] at hr
    have h1 : |n - ⌊r₀⌋| < 1 := by exact_mod_cast hr
    have := Int.abs_lt_one_iff.1 h1
    rw [h]; congr 1; omega
  · have h1 : (⌊r₀⌋ : ℝ) < r₀ := (Int.floor_le r₀).lt_of_ne fun h2 => h h2.symm
    filter_upwards [Ioo_mem_nhds h1 (Int.lt_floor_add_one r₀)] with r hr n hn
    exfalso
    rw [hn] at hr
    have a1 : ⌊r₀⌋ < n := by exact_mod_cast hr.1
    have a2 : n < ⌊r₀⌋ + 1 := by exact_mod_cast hr.2
    omega

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
