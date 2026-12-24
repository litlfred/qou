/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SimplePoles.NotConePunctured

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `punctured_sub`

Simple poles and their residues.

Archimedean step: T3 `punctured_sub`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

theorem punctured_sub (a v : ℂ) (σ : ℂ) (hσ : σ ≠ 0) : Tendsto (fun y : ℂ => v + σ * y) (𝓝[≠] a) (𝓝[≠] (v + σ * a)) := by
  refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
  · have : ContinuousAt (fun y : ℂ => v + σ * y) a := by fun_prop
    exact this.tendsto.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with y hy hy'
    exact hy (by simpa [hσ] using hy')

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
