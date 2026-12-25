/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `DeTurckGluckR3`, step 5: the Biot–Savart field is measurable

Archimedean step: T3 `aestronglyMeasurable_biotSavart`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

theorem aestronglyMeasurable_biotSavart {ν : Measure E3} [SFinite ν] {V : E3 → E3}
    (hVm : AEStronglyMeasurable V ν) :
    AEStronglyMeasurable (fun y => ∫ x, cross (V x) (gradKernelR3 x y) ∂ν) ν := by
  have hcross : Continuous (Function.uncurry cross) := by
    have h : ∀ (w : E3 × E3 → E3), Continuous w → ∀ i, Continuous fun p => w p i := fun w hw i =>
      (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp hw
    have h1 := h _ continuous_fst
    have h2 := h _ continuous_snd
    have e : Function.uncurry cross = fun p : E3 × E3 => WithLp.toLp 2
        ![p.1 1 * p.2 2 - p.1 2 * p.2 1, p.1 2 * p.2 0 - p.1 0 * p.2 2,
          p.1 0 * p.2 1 - p.1 1 * p.2 0] := by
      funext p
      simp [Function.uncurry, cross, cross_apply]
    rw [e]
    refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
    fin_cases i
    · exact ((h1 1).mul (h2 2)).sub ((h1 2).mul (h2 1))
    · exact ((h1 2).mul (h2 0)).sub ((h1 0).mul (h2 2))
    · exact ((h1 0).mul (h2 1)).sub ((h1 1).mul (h2 0))
  have hG : Measurable fun p : E3 × E3 => gradKernelR3 p.2 p.1 := by
    have hd : Measurable fun p : E3 × E3 => p.1 - p.2 := measurable_fst.sub measurable_snd
    exact (measurable_const.mul (hd.norm.inv.pow_const 3)).smul hd
  have hV2 : AEStronglyMeasurable (fun p : E3 × E3 => V p.2) (ν.prod ν) :=
    hVm.comp_quasiMeasurePreserving Measure.quasiMeasurePreserving_snd
  have hpair : AEStronglyMeasurable (fun p : E3 × E3 => (V p.2, gradKernelR3 p.2 p.1))
      (ν.prod ν) := hV2.prodMk hG.aestronglyMeasurable
  exact (hcross.comp_aestronglyMeasurable hpair).integral_prod_right'

end QOU.FluidDynamics.DeTurckGluck
