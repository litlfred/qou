/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ResidueSeries.StepOneTendsto

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleSet_tendsto`

The state integral equals the series of its residues.

Archimedean step: T3 `poleSet_tendsto`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem poleSet_tendsto (n : ℤ) : Tendsto (fun M : ℕ => (Finset.range M ×ˢ Finset.range M).filter
    (fun p : ℕ × ℕ => (2 + p.1 + p.2 : ℤ) ≤ M + n)) atTop atTop := by
  refine tendsto_atTop_finset_of_monotone (fun a b hab p hp => ?_) fun p => ⟨2 + p.1 + p.2 + n.natAbs + 1, ?_⟩
  · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range] at hp ⊢; omega
  · simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range]; omega

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
