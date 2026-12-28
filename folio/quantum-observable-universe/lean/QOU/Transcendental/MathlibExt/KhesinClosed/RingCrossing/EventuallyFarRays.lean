import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.NormEllipseSub

/-!
# Gauss's linking integral of a small ellipse around a point of a curve: `eventually_far_rays`

One step towards `gaussInt_ellipse`; see `RingCrossing.lean`.

Archimedean step: T2 eventually_far_rays
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- Away from the straight pieces, the curve does not meet the rays from a small ellipse. -/
lemma eventually_far_rays {a δ : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) (x p q N : E3)
    {T : Finset ℝ} (hδ : 0 < δ)
    (hN : ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = x + c • N → t ∈ T) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ s, ∀ t ∈ Icc 0 a, ∀ c : ℝ, η t = ellipse x p q r s + c • N →
      ∃ t₀ ∈ T, |t - t₀| < δ := by
  let I : Set ℝ := Icc 0 a ∩ ⋂ t₀ ∈ T, {t | δ ≤ |t - t₀|}
  have hI : IsCompact I := isCompact_Icc.inter_right
    (isClosed_biInter fun t₀ _ => isClosed_le continuous_const (by fun_prop))
  have hK : IsCompact (η '' I) := hI.image_of_continuousOn (hη.cont.mono inter_subset_left)
  let ℓ : Set E3 := (fun z => z - x) ⁻¹' (Submodule.span ℝ {N} : Set E3)
  have hℓ : IsClosed ℓ :=
    (Submodule.closed_of_finiteDimensional _).preimage (continuous_id.sub continuous_const)
  have hKℓ : η '' I ⊆ ℓᶜ := by
    rintro _ ⟨t, ht, rfl⟩ h
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 h
    have h1 := hN t ht.1 c (by rw [hc]; change η t = x + (η t - x); abel)
    have h2 : δ ≤ |t - t| := mem_iInter₂.1 ht.2 t h1
    rw [sub_self, abs_zero] at h2
    exact absurd hδ (not_lt.2 h2)
  obtain ⟨ε, hε, hεK⟩ := hK.exists_thickening_subset_open hℓ.isOpen_compl hKℓ
  have hpq : 0 < ‖p‖ + ‖q‖ + 1 := by positivity
  filter_upwards [Ioo_mem_nhdsGT (div_pos hε hpq)] with r hr s t ht c hc
  by_contra! h
  have h1 : t ∈ I := ⟨ht, mem_iInter₂.2 h⟩
  refine hεK (Metric.mem_thickening_iff.2 ⟨η t, mem_image_of_mem _ h1, ?_⟩)
    (show x + c • N ∈ ℓ from ?_)
  · rw [hc, dist_eq_norm]
    have h2 : x + c • N - (ellipse x p q r s + c • N) = -(ellipse x p q r s - x) := by abel
    rw [h2, norm_neg]
    refine (norm_ellipse_sub x p q hr.1 s).trans_lt ?_
    have h3 := (lt_div_iff₀ hpq).1 hr.2
    linarith [mul_add r (‖p‖ + ‖q‖) 1, hr.1]
  · change x + c • N - x ∈ Submodule.span ℝ {N}
    rw [add_sub_cancel_left]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self N)

end MathlibExt.KhesinClosed
