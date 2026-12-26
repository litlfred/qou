import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings

/-!
# Transversal crossings are finite in number

If a curve on a compact interval crosses a disc only transversally, and not at the boundary, then
there are finitely many crossings (`exists_mcross`): each crossing is isolated, because the
difference of the two maps has an invertible derivative there, and the set of crossings is compact.

Archimedean step: T2 a compact set of isolated points is finite
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- A crossing with independent derivatives is isolated, in coordinates. -/
lemma isolated_of_det {g : ℂ → R3} {γ : ℝ → R3} {w : ℂ} {t : ℝ} (hg : DifferentiableAt ℝ g w)
    (hγ : DifferentiableAt ℝ γ t) (h0 : g w = γ t)
    (hD : det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (deriv γ t) ≠ 0) :
    ∀ᶠ p : ℂ × ℝ in 𝓝 (w, t), g p.1 = γ p.2 → p = (w, t) := by
  obtain ⟨c, hc, hb⟩ := exists_transversal_bound hD
  have h1 : HasFDerivAt (fun p : ℂ × ℝ => g p.1 - γ p.2)
      ((fderiv ℝ g w).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) -
        ((ContinuousLinearMap.id ℝ ℝ).smulRight (deriv γ t)).comp
          (ContinuousLinearMap.snd ℝ ℂ ℝ)) (w, t) := by
    have h2 : HasFDerivAt (fun p : ℂ × ℝ => g p.1) _ (w, t) :=
      HasFDerivAt.comp (w, t) hg.hasFDerivAt hasFDerivAt_fst
    have h3 : HasFDerivAt (fun p : ℂ × ℝ => γ p.2) _ (w, t) :=
      HasFDerivAt.comp (w, t) (hasDerivAt_iff_hasFDerivAt.1 hγ.hasDerivAt) hasFDerivAt_snd
    refine (h2.sub h3).congr_fderiv ?_
    ext p <;> simp
  filter_upwards [h1.isLittleO.def (half_pos hc)] with p hp h2
  beta_reduce at hp
  rw [h2, sub_self, h0, sub_self, sub_zero, zero_sub, norm_neg] at hp
  have h3 := hb (p.1 - w).re (p.1 - w).im (p.2 - t)
  have h4 : (p.1 - w).re • fderiv ℝ g w 1 + (p.1 - w).im • fderiv ℝ g w Complex.I =
      fderiv ℝ g w (p.1 - w) := by
    rw [← map_smul, ← map_smul, ← map_add]
    congr 1
    refine Complex.ext ?_ ?_ <;> simp
  rw [h4, Complex.eta] at h3
  have h5 : ‖p - (w, t)‖ ≤ ‖p.1 - w‖ + |p.2 - t| := by
    rw [Prod.norm_def]
    exact max_le (le_add_of_nonneg_right (abs_nonneg _)) (le_add_of_nonneg_left (norm_nonneg _))
  have h6 : ‖fderiv ℝ g w (p.1 - w) - (p.2 - t) • deriv γ t‖ ≤ c / 2 * ‖p - (w, t)‖ := by
    simpa using hp
  have h7 : ‖p - (w, t)‖ ≤ 0 := by
    have h8 := h3.trans (h6.trans (mul_le_mul_of_nonneg_left h5 (half_pos hc).le))
    nlinarith [norm_nonneg (p.1 - w), abs_nonneg (p.2 - t)]
  exact sub_eq_zero.1 (norm_le_zero_iff.1 h7)

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]

/-- **Transversal crossings are finite in number.** -/
theorem exists_mcross (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {G : ℂ → M} (hG : ContinuousOn G (Metric.closedBall 0 1))
    (hG1 : ∀ w ∈ Metric.ball (0 : ℂ) 1, MDifferentiableAt 𝓘(ℝ, ℂ) I G w) {e : ℝ → M} {L : ℝ}
    (he : ContinuousOn e (Icc 0 L))
    (hc : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc 0 L, G w = e t →
      w ∈ Metric.ball (0 : ℂ) 1 ∧ t ∈ Ioo 0 L ∧ MDifferentiableAt 𝓘(ℝ, ℝ) I e t ∧
        edgeSign μ G e w t ≠ 0) :
    ∃ X, MCross μ G e L X := by
  let K : Set (ℂ × ℝ) := {p ∈ Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L | G p.1 = e p.2}
  have hK : IsCompact K := by
    have h1 : IsCompact (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L) :=
      (isCompact_closedBall 0 1).prod isCompact_Icc
    refine h1.of_isClosed_subset ?_ (sep_subset _ _)
    have h2 : ContinuousOn (fun p : ℂ × ℝ => (G p.1, e p.2))
        (Metric.closedBall (0 : ℂ) 1 ×ˢ Icc 0 L) :=
      (hG.comp continuousOn_fst fun p hp => hp.1).prodMk
        (he.comp continuousOn_snd fun p hp => hp.2)
    exact h2.preimage_isClosed_of_isClosed h1.isClosed isClosed_diagonal
  have hiso : ∀ p ∈ K, ∀ᶠ q in 𝓝 p, q ∈ K → q = p := by
    rintro ⟨w, t⟩ ⟨⟨hw, ht⟩, h⟩
    obtain ⟨h1, h2, h3, h4⟩ := hc w hw t ht h
    obtain ⟨k, hk, hx, -⟩ := exists_smoothChart (hI (G w)) univ_mem
    obtain ⟨σ, -, hσ⟩ := exists_chart_sign hk hμ
    rw [edgeSign_eq hk hσ (hG1 w h1) h3 h hx] at h4
    have hx' : e t ∈ k.source := (show G w = e t from h) ▸ hx
    have h5 : DifferentiableAt ℝ (fun z => k (G z)) w :=
      mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hx).comp w (hG1 w h1))
    have h6 : DifferentiableAt ℝ (fun s => k (e s)) t :=
      mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hx').comp t h3)
    filter_upwards [isolated_of_det h5 h6 (congrArg k h) fun h7 => h4 (by
      rw [chartSign, h7, sign_zero, zero_mul])] with q hq hqK
    exact hq (congrArg k hqK.2)
  have hfin : K.Finite := by
    refine hK.finite ?_
    refine discreteTopology_subtype_iff.2 fun p hp => ?_
    rw [← disjoint_iff, disjoint_principal_right, mem_nhdsWithin_iff_eventually]
    filter_upwards [hiso p hp] with q hq hne hqK using hne (hq hqK)
  refine ⟨hfin.toFinset, ⟨fun w hw t ht => ?_, fun p hp => ?_, fun p hp => ?_, fun p hp => ?_⟩⟩
  · rw [hfin.mem_toFinset]
    exact ⟨fun h => ⟨⟨hw, ht⟩, h⟩, fun h => h.2⟩
  all_goals
    rw [hfin.mem_toFinset] at hp
    obtain ⟨h1, h2, h3, h4⟩ := hc p.1 hp.1.1 p.2 hp.1.2 hp.2
  · exact ⟨h1, h2⟩
  · exact h3
  · exact h4

end MathlibExt.KhesinClosed
