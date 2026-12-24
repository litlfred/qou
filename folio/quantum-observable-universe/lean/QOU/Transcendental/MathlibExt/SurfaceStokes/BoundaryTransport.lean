import QOU.Transcendental.MathlibExt.SurfaceStokes.RowCurvature

/-!
# The boundary holonomy solves the transport equation

Differentiate `P(t) = H(1, 0) V₁(t) H(1, t)⁻¹ V₀(t)⁻¹`. The derivative of `H(1, t)` is the integral
of `H (∂ₜ a) H⁻¹`, and `H(1, t) b(1, t) H(1, t)⁻¹ - b(0, t)` is the integral of
`H (∂ₛ b + a b - b a) H⁻¹`. Their difference is the row integral of the curvature.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 isTransport_boundary
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MeasureTheory

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

section
variable [CompleteSpace A] {a b a' b' : ℝ → ℝ → A} {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}
  (ha : ContinuousOn (fun p : ℝ × ℝ => a p.1 p.2) (I ×ˢ I))
  (hb : ContinuousOn (fun p : ℝ × ℝ => b p.1 p.2) (I ×ˢ I))
  (ha' : ContinuousOn (fun p : ℝ × ℝ => a' p.1 p.2) (I ×ˢ I))
  (hb' : ContinuousOn (fun p : ℝ × ℝ => b' p.1 p.2) (I ×ˢ I))
  (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
  (hdb : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (fun s => b s t) (b' s t) I s)
  (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
  (hV₀ : IsTransport (b 0) V₀)
  (hV₁ : IsTransport (b 1) V₁)
  (hu : ∀ t ∈ I, ∀ s ∈ I, IsUnit (H s t))
  (hu₀ : ∀ t ∈ I, IsUnit (V₀ t))

include ha hb ha' hb' hda hdb hH hV₀ hV₁ hu hu₀ in
/-- **Non-abelian Stokes.** The holonomy around `[0, 1] × [0, t]` is the parallel transport in `t`
of the row integrals of the curvature. -/
theorem isTransport_boundary :
    IsTransport (rowCurv H V₀ (curv a b a' b')) (boundary H V₀ V₁) := by
  have zero : (0 : ℝ) ∈ I := ⟨le_rfl, zero_le_one⟩
  have one : (1 : ℝ) ∈ I := ⟨zero_le_one, le_rfl⟩
  refine ⟨by simp [boundary, hV₀.1, hV₁.1, Ring.mul_inverse_cancel _ (hu 0 zero 1 one)],
    fun t ht => ?_⟩
  obtain ⟨M, hM⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn ha
  obtain ⟨M', hM'⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn ha'
  have hrow : ∀ {f : ℝ → ℝ → A}, ContinuousOn (fun p : ℝ × ℝ => f p.1 p.2) (I ×ˢ I) →
      ∀ t ∈ I, ContinuousOn (fun s => f s t) I := fun hf t ht =>
    hf.comp (f := fun s => (s, t)) (by fun_prop) fun s hs => ⟨hs, ht⟩
  have hΦ := (hasDerivWithinAt_transport (hrow ha) hda (fun s hs t ht => hM (s, t) ⟨hs, ht⟩)
      (fun s hs t ht => hM' (s, t) ⟨hs, ht⟩) hH hu ht).2
  set G : ℝ → A := fun s => Ring.inverse (H s t) with hG
  have hGH : ∀ s ∈ I, G s * H s t = 1 := fun s hs => Ring.inverse_mul_cancel _ (hu t ht s hs)
  have hHG : ∀ s ∈ I, H s t * G s = 1 := fun s hs => Ring.mul_inverse_cancel _ (hu t ht s hs)
  have hGd : ∀ s ∈ I, HasDerivWithinAt G (-(a s t * G s)) I s := fun s hs => by
    have := hasDerivWithinAt_ringInverse ((hH t ht).2 s hs) (hu t ht s hs)
    rwa [← mul_assoc, Ring.inverse_mul_cancel _ (hu t ht s hs), one_mul] at this
  have hGc : ContinuousOn G I := fun s hs => (hGd s hs).continuousWithinAt
  have hHc := (hH t ht).continuousOn
  have hac := hrow ha t ht
  have hbc := hrow hb t ht
  -- the covariant derivative of `b` along the row
  have hcov : ∫ s in (0 : ℝ)..1, H s t * (b' s t + (a s t * b s t - b s t * a s t)) * G s
      = H 1 t * b 1 t * G 1 - b 0 t := by
    have hd : ∀ s ∈ I, HasDerivWithinAt (fun s => H s t * b s t * G s)
        (H s t * (b' s t + (a s t * b s t - b s t * a s t)) * G s) I s := fun s hs => by
      refine ((((hH t ht).2 s hs).mul (hdb s hs t ht)).mul (hGd s hs)).congr_deriv ?_
      simp only [Pi.mul_apply]
      noncomm_ring
    rw [integral_eq_sub hd ((hHc.mul ((hrow hb' t ht).add ((hac.mul hbc).sub (hbc.mul hac)))).mul
      hGc) one]
    simp [hG, show H 0 t = 1 from (hH t ht).1]
  have hi : ∀ {f : ℝ → A}, ContinuousOn f I → IntervalIntegrable f volume 0 1 := fun hf =>
    (hf.mono (by rw [uIcc_of_le zero_le_one])).intervalIntegrable
  have hc1 := (hHc.mul ((hrow hb' t ht).add ((hac.mul hbc).sub (hbc.mul hac)))).mul hGc
  have hc2 := (hHc.mul (hrow ha' t ht)).mul hGc
  have hinv : ∀ s ∈ I, Ring.inverse (V₀ t * H s t)
      = Ring.inverse (H s t) * Ring.inverse (V₀ t) := fun s hs => by
    obtain ⟨u, hu'⟩ := hu₀ t ht
    obtain ⟨v, hv'⟩ := hu t ht s hs
    rw [← hu', ← hv']
    exact (Ring.inverse_unit (u * v)).trans (by simp)
  have hrowc : rowCurv H V₀ (curv a b a' b') t = V₀ t * (H 1 t * b 1 t * G 1 - b 0 t
      - ∫ s in (0 : ℝ)..1, H s t * a' s t * G s) * Ring.inverse (V₀ t) := by
    rw [← hcov, ← intervalIntegral.integral_sub, rowCurv,
      ← ContinuousLinearMap.mulLeftRight_apply (𝕜 := ℝ),
      ← ContinuousLinearMap.intervalIntegral_comp_comm]
    · refine intervalIntegral.integral_congr fun s hs => ?_
      rw [uIcc_of_le zero_le_one] at hs
      simp only [ContinuousLinearMap.mulLeftRight_apply, curv, hG]
      rw [hinv s hs]
      noncomm_ring
    · exact (hi (hc1.sub hc2))
    · exact hi hc1
    · exact hi hc2
  have h0 := hasDerivWithinAt_ringInverse (hV₀.2 t ht) (hu₀ t ht)
  have h1 := hasDerivWithinAt_ringInverse hΦ (hu t ht 1 one)
  refine ((((hV₁.2 t ht).const_mul (H 1 0)).mul h1).mul h0).congr_deriv ?_
  rw [hrowc]
  have e0 : Ring.inverse (V₀ t) * V₀ t = 1 := Ring.inverse_mul_cancel _ (hu₀ t ht)
  have e1 := hGH 1 one
  simp only [boundary, Pi.mul_apply]
  change _ = H 1 0 * V₁ t * G 1 * Ring.inverse (V₀ t) * _
  set J := ∫ s in (0 : ℝ)..1, H s t * a' s t * G s
  set v := Ring.inverse (V₀ t)
  change (H 1 0 * (V₁ t * b 1 t) * G 1 + H 1 0 * V₁ t * -(G 1 * (J * H 1 t) * G 1)) * v
    + H 1 0 * V₁ t * G 1 * -(v * (V₀ t * b 0 t) * v) = _
  have e2 := hHG 1 one
  calc _ = H 1 0 * V₁ t * (b 1 t * G 1 - G 1 * J * (H 1 t * G 1)) * v
        - H 1 0 * V₁ t * G 1 * ((v * V₀ t) * b 0 t * v) := by noncomm_ring
    _ = H 1 0 * V₁ t * ((G 1 * H 1 t) * b 1 t * G 1 - G 1 * J) * v
        - H 1 0 * V₁ t * G 1 * (b 0 t * v) := by rw [e0, e1, e2]; noncomm_ring
    _ = H 1 0 * V₁ t * G 1 * (v * V₀ t) * (H 1 t * b 1 t * G 1 - b 0 t - J) * v := by
        rw [e0]; noncomm_ring
    _ = _ := by noncomm_ring

end

end SurfaceStokes
