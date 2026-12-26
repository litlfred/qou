import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `integral_square`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `integral_square`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The square, as a product of two intervals. -/
lemma integral_square {h : (Fin 2 → ℝ) → ℝ} : ∫ y in Icc (0 : Fin 2 → ℝ) 1, h y = ∫ q in Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1, h ![q.1, q.2] := by
  let e := (MeasurableEquiv.finTwoArrow (α := ℝ)).symm
  have he : MeasurePreserving e := (volume_preserving_finTwoArrow ℝ).symm
  have hs : e ⁻¹' Icc (0 : Fin 2 → ℝ) 1 = Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1 := by
    ext ⟨s, t⟩
    show ![s, t] ∈ Icc (0 : Fin 2 → ℝ) 1 ↔ _
    simp only [mem_Icc, Pi.le_def, Fin.forall_fin_two, mem_prod]
    simp; tauto
  rw [← he.setIntegral_preimage_emb e.measurableEmbedding, hs]
  refine setIntegral_congr_set ?_
  rw [Measure.volume_eq_prod]
  exact (Measure.set_prod_ae_eq Ioc_ae_eq_Icc Ioc_ae_eq_Icc).symm

end QOU.TripleLinking
