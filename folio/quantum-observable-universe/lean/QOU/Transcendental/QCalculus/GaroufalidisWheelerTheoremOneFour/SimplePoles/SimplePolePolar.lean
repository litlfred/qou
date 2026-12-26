/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.SimplePoleStep

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole.polar`

Simple poles and their residues.

Archimedean step: T3 `SimplePole.polar`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem SimplePole.polar {f : ℂ → ℂ} {a r : ℂ} (h : SimplePole f a r) : LineResidue.HasPolarPart f a (Polynomial.C r * Polynomial.X) := by
  obtain ⟨U, hU, rfl, hu⟩ := h
  refine ⟨dslope U a, ?_, ?_⟩
  · obtain ⟨s, hs, hd⟩ := hU.exists_mem_nhds_analyticOnNhd
    refine (DifferentiableOn.analyticAt (s := s) ?_ hs)
    exact (differentiableOn_dslope hs).2 fun x hx => (hd x hx).differentiableAt.differentiableWithinAt
  · filter_upwards [hu, self_mem_nhdsWithin] with y h1 hy
    have hy' : y - a ≠ 0 := sub_ne_zero.2 hy
    rw [h1, dslope_of_ne _ hy, slope_def_field]
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X]
    field_simp; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
