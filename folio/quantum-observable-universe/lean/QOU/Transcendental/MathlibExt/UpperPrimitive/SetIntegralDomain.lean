import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.ArcGe
import QOU.Transcendental.MathlibExt.UpperPrimitive.ContinuousPt
import QOU.Transcendental.MathlibExt.UpperPrimitive.MeasurePreservingPt
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtInjective
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtRe
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Coordinates on the fundamental domain

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 setIntegral_domain
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- **Coordinates on the fundamental domain**: height above the unit circle. -/
theorem setIntegral_domain (F : ℂ → ℂ) :
    ∫ z in {z : ℂ | 0 < z.im ∧ |z.re| ≤ 1 / 2 ∧ 1 ≤ ‖z‖}, F z
      = ∫ p in Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ), F (pt p.1 p.2) := by
  rw [← measurePreserving_pt.setIntegral_preimage_emb
    (continuous_pt.measurableEmbedding pt_injective)]
  have hset : (fun p : ℝ × ℝ => pt p.1 p.2) ⁻¹' {z : ℂ | 0 < z.im ∧ |z.re| ≤ 1 / 2 ∧ 1 ≤ ‖z‖}
      = Icc (-(1 / 2)) (1 / 2) ×ˢ Ici 0 := by
    ext ⟨x, t⟩
    simp only [mem_preimage, mem_setOf_eq, pt_re, pt_im, mem_prod, mem_Ici]
    rw [and_left_comm, abs_le, ← mem_Icc]
    refine and_congr_right fun hx => ?_
    have ha := arc_ge hx
    have hsq : arc x ^ 2 = 1 - x ^ 2 := Real.sq_sqrt (by linarith [one_sub_sq_ge hx])
    have hn : ‖pt x t‖ ^ 2 = x ^ 2 + (arc x + t) ^ 2 := by
      rw [← normSq_eq_norm_sq, normSq_apply, pt_re, pt_im]; ring
    constructor
    · rintro ⟨h0, h1⟩
      by_contra ht
      push_neg at ht
      nlinarith [norm_nonneg (pt x t)]
    · intro ht
      refine ⟨by linarith, ?_⟩
      nlinarith [norm_nonneg (pt x t)]
  rw [hset]
  refine setIntegral_congr_set ?_
  rw [Measure.volume_eq_prod]
  exact Measure.set_prod_ae_eq (ae_eq_refl _) Ioi_ae_eq_Ici.symm

end UpperPrimitive
