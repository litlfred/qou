import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Gauss's linking integral under a diffeomorphism

Let `φ` be an injective `C¹` map on an open convex set of `ℝ³` with an invertible derivative at one
point `p`. Then `φ` multiplies Gauss's linking integral of two disjoint closed curves in the set by
the sign of the determinant of that derivative (`gaussInt_diffeo`): `φ` is deformed to its
derivative through `x ↦ (φ (p + τ(x - p)) - φ p) / τ`, and the derivative is a linear map.

Archimedean step: T2 Gauss's linking integral under a change of coordinates
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The mean derivative `∫₀¹ φ'(p + uτ(x - p))(x - p) du`. -/
noncomputable def zoom (φ : E3 → E3) (p : E3) (τ : ℝ) (x : E3) : E3 :=
  ∫ u in (0 : ℝ)..1, fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p)

section

variable {φ : E3 → E3} {W : Set E3} {p : E3}

lemma ray_mem (hW : Convex ℝ W) (hp : p ∈ W) {x : E3} (hx : x ∈ W) {σ : ℝ}
    (hσ : σ ∈ Icc (0 : ℝ) 1) : p + σ • (x - p) ∈ W := by
  have := hW hp hx (sub_nonneg.2 hσ.2) hσ.1 (sub_add_cancel 1 σ)
  convert this using 1
  module

lemma mul_mem_unit {u τ : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hτ : τ ∈ Icc (0 : ℝ) 1) :
    u * τ ∈ Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg hu.1 hτ.1, mul_le_one₀ hu.2 hτ.1 hτ.2⟩

variable (hW : Convex ℝ W) (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) (hp : p ∈ W)

include hWo hφ in
lemma continuousOn_fderiv' : ContinuousOn (fderiv ℝ φ) W :=
  hφ.continuousOn_fderiv_of_isOpen hWo le_rfl

include hW hWo hφ hp

lemma zoom_integrand : ContinuousOn
    (fun q : (ℝ × E3) × ℝ => fderiv ℝ φ (p + (q.2 * q.1.1) • (q.1.2 - p)) (q.1.2 - p))
    ((Icc 0 1 ×ˢ W) ×ˢ Icc 0 1) := by
  refine ContinuousOn.clm_apply ((continuousOn_fderiv' hWo hφ).comp (by fun_prop) ?_)
    (by fun_prop)
  exact fun q hq => ray_mem hW hp hq.1.2 (mul_mem_unit hq.2 hq.1.1)

lemma zoom_mul {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) {x : E3} (hx : x ∈ W) :
    τ • zoom φ p τ x = φ (p + τ • (x - p)) - φ p := by
  have h1 : ∀ u ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun u : ℝ => φ (p + (u * τ) • (x - p)))
      (τ • fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p)) u := fun u hu => by
    rw [uIcc_of_le zero_le_one] at hu
    have h2 : HasDerivAt (fun u : ℝ => p + (u * τ) • (x - p)) (τ • (x - p)) u := by
      simpa using (((hasDerivAt_id u).mul_const τ).smul_const (x - p)).const_add p
    have h3 := ((hφ.contDiffAt (hWo.mem_nhds (ray_mem hW hp hx (mul_mem_unit hu hτ)))
      ).differentiableAt le_rfl).hasFDerivAt.comp_hasDerivAt u h2
    simpa using h3
  have h4 : ContinuousOn (fun u : ℝ => τ • fderiv ℝ φ (p + (u * τ) • (x - p)) (x - p))
      (uIcc 0 1) := by
    rw [uIcc_of_le zero_le_one]
    exact continuousOn_const.smul ((zoom_integrand hW hWo hφ hp).comp
      (f := fun u : ℝ => ((τ, x), u)) (by fun_prop) fun u hu => ⟨⟨hτ, hx⟩, hu⟩)
  have h5 := intervalIntegral.integral_eq_sub_of_hasDerivAt h1 h4.intervalIntegrable
  rw [intervalIntegral.integral_smul] at h5
  simpa [zoom] using h5

omit hW hWo hφ hp in
lemma zoom_zero (x : E3) : zoom φ p 0 x = fderiv ℝ φ p (x - p) := by
  simp [zoom]

lemma continuousOn_zoom {K : Set E3} (hK : IsCompact K) (hKW : K ⊆ W) :
    ContinuousOn (fun q : ℝ × E3 => zoom φ p q.1 q.2) (Icc 0 1 ×ˢ K) := by
  have hc := (zoom_integrand hW hWo hφ hp).mono
    (prod_mono (prod_mono (le_refl (Icc (0 : ℝ) 1)) hKW) (le_refl (Icc (0 : ℝ) 1)))
  obtain ⟨B, hB⟩ := ((isCompact_Icc.prod hK).prod isCompact_Icc).exists_bound_of_continuousOn hc
  intro q hq
  refine intervalIntegral.continuousWithinAt_of_dominated_interval (bound := fun _ => B) ?_ ?_
    intervalIntegrable_const ?_
  · filter_upwards [self_mem_nhdsWithin] with r hr
    rw [uIoc_of_le zero_le_one]
    exact ((hc.comp (f := fun u : ℝ => (r, u)) (by fun_prop) fun u hu => ⟨hr, hu⟩).mono
      Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
  · filter_upwards [self_mem_nhdsWithin] with r hr
    refine Eventually.of_forall fun u hu => ?_
    rw [uIoc_of_le zero_le_one] at hu
    exact hB (r, u) ⟨hr, Ioc_subset_Icc_self hu⟩
  · refine Eventually.of_forall fun u hu => ?_
    rw [uIoc_of_le zero_le_one] at hu
    exact (hc.comp (f := fun r : ℝ × E3 => (r, u)) (by fun_prop)
      fun r hr => ⟨hr, Ioc_subset_Icc_self hu⟩) q hq

end

/-- A `C¹` map of an open set takes closed curves to closed curves. -/
lemma ClosedCurve.map {φ : E3 → E3} {W : Set E3} (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W)
    {a : ℝ} {γ : ℝ → E3} (h : ClosedCurve a γ) (hγ : ∀ s ∈ Icc 0 a, γ s ∈ W) :
    ClosedCurve a (fun s => φ (γ s)) := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    ((continuousOn_fderiv' hWo hφ).comp h.cont hγ)
  refine ⟨h.nonneg, hφ.continuousOn.comp h.cont hγ, congrArg φ h.closed, C, hC, K * B,
    fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have ht' := Ioo_subset_Icc_self ht.1
  have h3 := ((hφ.contDiffAt (hWo.mem_nhds (hγ t ht'))).differentiableAt
    le_rfl).hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, by
    have h4 : deriv (fun s => φ (γ s)) t = fderiv ℝ φ (γ t) (deriv γ t) := h3.deriv
    rw [h4]
    exact ContinuousLinearMap.le_of_opNorm_le_of_le _ (hK t ht') h2⟩

/-- Gauss's linking integral does not change under a translation. -/
lemma gaussInt_sub_const (a b : ℝ) (γ η : ℝ → E3) (c : E3) :
    gaussInt a b (fun s => γ s - c) (fun s => η s - c) = gaussInt a b γ η := by
  simp only [gaussInt, deriv_sub_const, gauss, sub_sub_sub_cancel_right]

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
