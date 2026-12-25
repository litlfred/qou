/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# `lintegral_fin_three`

Part of the proof of Watson's integral for the face-centred cubic lattice. The overview is in
`QOU/Transcendental/MathlibExt/WatsonFCC.lean`.

Archimedean step: T3 `lintegral_fin_three`
-/

set_option autoImplicit false

namespace MathlibExt.WatsonFCC

open MeasureTheory Real Set ENNReal

/-- Integrals over a cube in `Fin 3 → ℝ`, one coordinate at a time. -/
theorem lintegral_fin_three (f : ℝ × ℝ × ℝ → ℝ≥0∞) (hf : Measurable f) :
    ∫⁻ k in Set.pi univ (fun _ : Fin 3 => Icc (-π) π), f (k 0, k 1, k 2)
      = ∫⁻ x in Ioo (-π) π, ∫⁻ y in Ioo (-π) π, ∫⁻ z in Ioo (-π) π, f (x, y, z) := by
  have m1 := volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) 0
  have m2 := (MeasurePreserving.id (volume : Measure ℝ)).prod (volume_preserving_finTwoArrow ℝ)
  have m := m2.comp m1
  have hset : Set.pi univ (fun _ : Fin 3 => Icc (-π) π)
      = (Prod.map id (MeasurableEquiv.finTwoArrow (α := ℝ)) ∘
          (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0)) ⁻¹'
          (Icc (-π) π ×ˢ (Icc (-π) π ×ˢ Icc (-π) π)) := by
    ext k
    simp only [mem_pi, mem_univ, true_imp_iff, Fin.forall_fin_succ, mem_preimage, mem_prod]
    simp [Fin.tail]
  have hfun : (fun k : Fin 3 → ℝ => f (k 0, k 1, k 2))
      = fun k => f ((Prod.map id (MeasurableEquiv.finTwoArrow (α := ℝ)) ∘
          (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 0)) k) := by
    funext k
    simp [Fin.tail]
  have hI : (Ioo (-π) π : Set ℝ) =ᵐ[volume] Icc (-π) π := Ioo_ae_eq_Icc
  rw [hset, hfun, m.setLIntegral_comp_preimage (by measurability) hf]
  change ∫⁻ p in _, f p ∂(volume.prod (volume.prod volume)) = _
  rw [setLIntegral_prod _ hf.aemeasurable, ← setLIntegral_congr hI]
  refine lintegral_congr fun x => ?_
  rw [setLIntegral_prod _ (Measurable.aemeasurable (by fun_prop)), ← setLIntegral_congr hI]
  refine lintegral_congr fun y => ?_
  rw [← setLIntegral_congr hI]

end MathlibExt.WatsonFCC
