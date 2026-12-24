/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Tactic

/-!
# `e^{-η|y|}` is integrable

The majorant of every vertical integral in this folder.

Archimedean step: T3 `integrable_exp_neg_mul_abs`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

theorem integrable_exp_neg_mul_abs {η : ℝ} (hη : 0 < η) :
    Integrable fun y : ℝ => Real.exp (-(η * |y|)) := by
  have h1 : IntegrableOn (fun y : ℝ => Real.exp (-(η * |y|))) (Ioi 0) :=
    (exp_neg_integrableOn_Ioi 0 hη).congr_fun (fun y hy => by
      have hy : 0 < y := hy
      simp only [abs_of_pos hy, neg_mul]) measurableSet_Ioi
  have h2 : IntegrableOn (fun y : ℝ => Real.exp (-(η * |y|))) (Iic 0) := by
    rw [integrableOn_Iic_iff_integrableOn_Iio]
    have h3 := (Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (Homeomorph.neg ℝ).measurableEmbedding (f := fun y : ℝ => Real.exp (-(η * |y|)))
      (s := Ioi 0)
    have h4 := h3.2 h1
    simpa [Function.comp_def] using h4
  rw [← integrableOn_univ, ← Iic_union_Ioi (a := (0 : ℝ))]
  exact h2.union h1

end Complex.RamanujanMaster
