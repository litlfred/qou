import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.GaussIntSubConst

/-!
# Gauss's linking integral under a diffeomorphism

Let `φ` be an injective `C¹` map on an open convex set of `ℝ³` with an invertible derivative at one
point `p`. Then `φ` multiplies Gauss's linking integral of two disjoint closed curves in the set by
the sign of the determinant of that derivative (`gaussInt_diffeo`): `φ` is deformed to its
derivative through `x ↦ (φ (p + τ(x - p)) - φ p) / τ`, and the derivative is a linear map.

Archimedean step: T2 gaussInt_diffeo linking integral under a change of coordinates
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- **A diffeomorphism multiplies Gauss's linking integral by the sign of its Jacobian
determinant.** -/
theorem gaussInt_diffeo {φ : E3 → E3} {W : Set E3} {p : E3} (hW : Convex ℝ W) (hWo : IsOpen W)
    (hφ : ContDiffOn ℝ 1 φ W) (hi : InjOn φ W) (hp : p ∈ W)
    (hdet : LinearMap.det (fderiv ℝ φ p : E3 →ₗ[ℝ] E3) ≠ 0) {a b : ℝ} {γ η : ℝ → E3}
    (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) (hγW : ∀ s ∈ Icc 0 a, γ s ∈ W)
    (hηW : ∀ t ∈ Icc 0 b, η t ∈ W) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) :
    gaussInt a b (fun s => φ (γ s)) (fun t => φ (η t)) =
      SignType.sign (LinearMap.det (fderiv ℝ φ p : E3 →ₗ[ℝ] E3)) * gaussInt a b γ η := by
  let A := LinearMap.toMatrix' (fderiv ℝ φ p : E3 →ₗ[ℝ] E3)
  have hAdet : A.det = LinearMap.det (fderiv ℝ φ p : E3 →ₗ[ℝ] E3) := LinearMap.det_toMatrix' _
  have hA : ∀ x, A.mulVec x = fderiv ℝ φ p x := fun x => LinearMap.toMatrix'_mulVec _ _
  have hA0 : A.det ≠ 0 := hAdet ▸ hdet
  have hpos : ∀ τ ∈ Icc (0 : ℝ) 1, τ ≠ 0 → ∀ x ∈ W,
      zoom φ p τ x = τ⁻¹ • (φ (p + τ • (x - p)) - φ p) := fun τ hτ h0 x hx => by
    rw [← zoom_mul hW hWo hφ hp hτ hx, inv_smul_smul₀ h0]
  have hcl : ∀ {a : ℝ} {γ : ℝ → E3}, ClosedCurve a γ → (∀ s ∈ Icc 0 a, γ s ∈ W) →
      ∀ τ ∈ Icc (0 : ℝ) 1, ClosedCurve a fun s => zoom φ p τ (γ s) := by
    intro a γ hγ hγW τ hτ
    rcases eq_or_ne τ 0 with rfl | h0
    · simp only [zoom_zero, ← hA]
      refine closedCurve_mulVec (γ := fun s => γ s - p) ?_ A
      exact ClosedCurve.map (φ := fun x => x - p) isOpen_univ (by fun_prop) hγ
        fun _ _ => mem_univ _
    · have h1 : ClosedCurve a fun s => τ⁻¹ • (φ (p + τ • (γ s - p)) - φ p) := by
        have h2 : ContDiffOn ℝ 1 (fun x => τ⁻¹ • (φ (p + τ • (x - p)) - φ p)) W :=
          ((hφ.comp (f := fun x => p + τ • (x - p)) (by fun_prop)
            fun x hx => ray_mem hW hp hx hτ).sub contDiffOn_const).const_smul τ⁻¹
        exact ClosedCurve.map hWo h2 hγ hγW
      have h3 : ∀ s ∈ Icc 0 a, zoom φ p τ (γ s) = τ⁻¹ • (φ (p + τ • (γ s - p)) - φ p) :=
        fun s hs => hpos τ hτ h0 _ (hγW s hs)
      obtain ⟨C, hC, B, hB⟩ := h1.ex
      refine ⟨hγ.nonneg, h1.cont.congr h3, congrArg _ hγ.closed, C, hC, B, fun t ht => ?_⟩
      have h4 : (fun s => zoom φ p τ (γ s)) =ᶠ[𝓝 t]
          fun s => τ⁻¹ • (φ (p + τ • (γ s - p)) - φ p) := by
        filter_upwards [Icc_mem_nhds ht.1.1 ht.1.2] with s hs using h3 s hs
      rw [h4.differentiableAt_iff, h4.deriv_eq]
      exact hB t ht
  have hK : ∀ {a : ℝ} {γ : ℝ → E3}, ClosedCurve a γ → (∀ s ∈ Icc 0 a, γ s ∈ W) →
      ContinuousOn (fun q : ℝ × ℝ => zoom φ p q.1 (γ q.2)) (Icc 0 1 ×ˢ Icc 0 a) := by
    intro a γ hγ hγW
    exact (continuousOn_zoom hW hWo hφ hp (isCompact_Icc.image_of_continuousOn hγ.cont)
      (image_subset_iff.2 hγW)).comp (f := fun q : ℝ × ℝ => (q.1, γ q.2))
      (continuousOn_fst.prodMk (hγ.cont.comp continuousOn_snd fun q hq => hq.2))
      fun q hq => ⟨hq.1, mem_image_of_mem _ hq.2⟩
  have hne : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ x ∈ W, ∀ y ∈ W, x ≠ y → zoom φ p τ x ≠ zoom φ p τ y := by
    intro τ hτ x hx y hy hxy
    rcases eq_or_ne τ 0 with rfl | h0
    · rw [zoom_zero, zoom_zero, ← hA, ← hA]
      exact mulVec_ne hA0 fun h => hxy (sub_left_injective h)
    · intro h
      have h1 := congrArg (τ • ·) h
      simp only [zoom_mul hW hWo hφ hp hτ hx, zoom_mul hW hWo hφ hp hτ hy] at h1
      have h2 := hi (ray_mem hW hp hx hτ) (ray_mem hW hp hy hτ) (sub_left_injective h1)
      exact hxy (sub_left_injective (smul_right_injective _ h0 (add_left_cancel h2)))
  have h1 := gaussInt_deform (Γ := fun τ s => zoom φ p τ (γ s))
    (H := fun τ t => zoom φ p τ (η t)) (hK hγ hγW) (hK hη hηW) (hcl hγ hγW) (hcl hη hηW)
    fun τ hτ s hs t ht => hne τ hτ _ (hγW s hs) _ (hηW t ht) (hd s hs t ht)
  have hs : ∀ {a : ℝ} {γ : ℝ → E3}, ClosedCurve a γ → ClosedCurve a fun s => γ s - p :=
    fun h => ClosedCurve.map (φ := fun x => x - p) isOpen_univ (by fun_prop) h
      fun _ _ => mem_univ _
  have h2 := gaussInt_linear A hA0 (hs hγ) (hs hη) fun s hs t ht h =>
    hd s hs t ht (sub_left_injective h)
  simp only [hA, gaussInt_sub_const, hAdet] at h2
  simp only [zoom_zero] at h1
  rw [← h2, h1, ← gaussInt_sub_const a b (fun s => φ (γ s)) (fun t => φ (η t)) (φ p)]
  -- the two pairs of curves agree on the intervals
  have h3 : ∀ x ∈ W, zoom φ p 1 x = φ x - φ p := fun x hx => by
    have := zoom_mul hW hWo hφ hp ⟨zero_le_one, le_rfl⟩ hx
    simpa using this
  rw [gaussInt, gaussInt]
  refine setIntegral_congr_ae (measurableSet_Ioc.prod measurableSet_Ioc) ?_
  have e1 : ∀ᵐ q : ℝ × ℝ, q.1 ≠ a :=
    Measure.quasiMeasurePreserving_fst.ae (compl_mem_ae_iff.2 (measure_singleton a))
  have e2 : ∀ᵐ q : ℝ × ℝ, q.2 ≠ b :=
    Measure.quasiMeasurePreserving_snd.ae (compl_mem_ae_iff.2 (measure_singleton b))
  filter_upwards [e1, e2] with q h4 h5 hq
  have h6 : (fun s => φ (γ s) - φ p) =ᶠ[𝓝 q.1] fun s => zoom φ p 1 (γ s) := by
    filter_upwards [Icc_mem_nhds hq.1.1 (lt_of_le_of_ne hq.1.2 h4)] with s hs
      using (h3 _ (hγW s hs)).symm
  have h7 : (fun s => φ (η s) - φ p) =ᶠ[𝓝 q.2] fun s => zoom φ p 1 (η s) := by
    filter_upwards [Icc_mem_nhds hq.2.1 (lt_of_le_of_ne hq.2.2 h5)] with s hs
      using (h3 _ (hηW s hs)).symm
  rw [h6.deriv_eq, h7.deriv_eq, h6.eq_of_nhds, h7.eq_of_nhds]

end MathlibExt.KhesinClosed
