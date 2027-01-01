import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.OneSubPos
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.HasDerivAtFlat
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.Dot4V
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.VNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula.ContinuousOnFlat

/-!
# The stereographic images of closed curves in the 3-sphere: `flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula`.

Archimedean step: T3 `flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The stereographic image of a closed curve is a closed curve. -/
lemma ClosedCurve.flat {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) {p : S3} (hp : ∀ s ∈ Icc 0 a, γ s ≠ p) :
    Closed4 a fun s => S3.flat p.v (γ s).v := by
  have h0 : ∀ s ∈ Icc 0 a, 1 - dot4 p.v (γ s).v ≠ 0 := fun s hs => (one_sub_pos (dot4_v p) (dot4_v _) (v_ne (hp s hs))).ne'
  have hc := continuousOn_flat (p := p.v) h.cont h0
  obtain ⟨C, hC, B, hB⟩ := h.ex
  have hw : ContinuousOn (fun s => (1 - dot4 p.v (γ s).v)⁻¹) (Icc 0 a) := (continuousOn_const.sub
    (continuous_dot4.comp_continuousOn (f := fun s => (p.v, (γ s).v)) (continuousOn_const.prodMk h.cont))).inv₀ h0
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  obtain ⟨N, hN⟩ := isCompact_Icc.exists_bound_of_continuousOn (hc.sub (continuousOn_const (c := p.v)))
  refine ⟨h.nonneg, hc, by rw [h.closed], C, hC, M * (B + B * N), fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have ht' := Ioo_subset_Icc_self ht.1
  have h3 := hasDerivAt_flat (p := p.v) h1.hasDerivAt (h0 t ht')
  refine ⟨h3.differentiableAt, ?_⟩
  rw [h3.deriv, dflat, norm_smul]
  have h4 : ‖dot4 p.v (deriv (fun s => (γ s).v) t)‖ ≤ B := by
    rw [dot4_eq]; exact (norm_inner_le_norm _ _).trans (by rw [p.norm_v, one_mul]; exact h2)
  have hB0 : 0 ≤ B := (norm_nonneg _).trans h2
  refine mul_le_mul (hM t ht') ((norm_add_le _ _).trans (add_le_add h2 ?_)) (norm_nonneg _) ((norm_nonneg _).trans (hM t ht'))
  rw [norm_smul]
  exact mul_le_mul h4 (hN t ht') (norm_nonneg _) hB0

end QOU.FluidDynamics.S3
