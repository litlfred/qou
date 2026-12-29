import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree.ClosedCurveCompRing

/-!
# The linking integral of a small ring on a surface around a point of a curve

Let `F` be a `C¹` surface in `ℝ³` through the point `x = F z₀`, and let the closed curve `η` pass
through `x` at the times `T`, transversally to `F`. Then the image under `F` of a small circle
around `z₀` has with `η` the linking integral `∑ sign det (∂₁F, ∂₂F, η' t)` (`gaussInt_ring`): the
two curves are deformed to an ellipse and to a curve that is straight near the times `T`.

Archimedean step: T2 gaussInt_ring of Gauss's linking integral to the linear case
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- **The linking integral of a small ring on a surface around a point of a transversal curve.** -/
theorem gaussInt_ring {a : ℝ} {η : ℝ → E3} (hη : ClosedCurve a η) {F : ℂ → E3} {z : ℂ} {O : Set ℂ}
    (hO : IsOpen O) (hz : z ∈ O) (hF : ContDiffOn ℝ 1 F O) {T : Finset ℝ} {v : ℝ → E3}
    (hT0 : ∀ t ∈ T, t ∈ Ioo 0 a) (hT : ∀ t ∈ Icc 0 a, η t = F z ↔ t ∈ T)
    (hv : ∀ t ∈ T, HasDerivAt η (v t) t)
    (hD : ∀ t ∈ T, det3 (fderiv ℝ F z 1) (fderiv ℝ F z Complex.I) (v t) ≠ 0) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, (∀ s, ∀ t ∈ Icc 0 a, F (ring z r s) ≠ η t) ∧
      gaussInt 1 a (fun s => F (ring z r s)) η =
        ∑ t ∈ T, (SignType.sign (det3 (fderiv ℝ F z 1) (fderiv ℝ F z Complex.I) (v t)) : ℝ) := by
  let L := fderiv ℝ F z
  -- a common bound for the angles between the surface and the curve
  obtain ⟨c, hc, hcT⟩ : ∃ c > 0, ∀ t ∈ T, ∀ x y τ : ℝ,
      c * (‖(⟨x, y⟩ : ℂ)‖ + |τ|) ≤ ‖x • L 1 + y • L Complex.I - τ • v t‖ := by
    have h1 : ∀ᶠ c : ℝ in 𝓝[>] 0, ∀ t ∈ T, ∀ x y τ : ℝ,
        c * (‖(⟨x, y⟩ : ℂ)‖ + |τ|) ≤ ‖x • L 1 + y • L Complex.I - τ • v t‖ := by
      rw [Finset.eventually_all]
      intro t ht
      obtain ⟨c, hc, h1⟩ := exists_transversal_bound (hD t ht)
      filter_upwards [Ioo_mem_nhdsGT hc] with c' hc' x y τ
      exact (mul_le_mul_of_nonneg_right hc'.2.le (by positivity)).trans (h1 x y τ)
    obtain ⟨c, h2, h3⟩ := (h1.and self_mem_nhdsWithin).exists
    exact ⟨c, h3, h2⟩
  have hε : 0 < c / 2 := half_pos hc
  obtain ⟨η', δ, hδ, m, hm, hη', hline, hnf⟩ := exists_straight hη hε hT0
    (fun t ht => (hT t (Ioo_subset_Icc_self (hT0 t ht))).2 ht) hv fun t ht h => (hT t ht).1 h
  -- the ring is close to the ellipse
  have hd := ((hF.contDiffAt (hO.mem_nhds hz)).differentiableAt (by simp)).hasFDerivAt
  obtain ⟨r₁, hr₁, h1⟩ := Metric.eventually_nhds_iff.1
    (hd.isLittleO.def hε)
  obtain ⟨r₂, hr₂, h2⟩ := Metric.isOpen_iff.1 hO z hz
  have hLm : 0 < m / (‖L‖ + c + 1) := by positivity
  have hell := gaussInt_ellipse hη' (x := F z) (p := L 1) (q := L Complex.I) hδ hline
    (fun t ht h => ?_) hD
  swap
  · rcases hnf t ht with ⟨t₀, h3, -, h4⟩ | ⟨h3, h4⟩
    · have h5 := hcT t₀ h3 0 0 (t - t₀)
      rw [h, sub_add_cancel_left, norm_neg] at h4
      have h6 : ‖(⟨0, 0⟩ : ℂ)‖ = 0 := norm_zero
      rw [h6, zero_add, zero_smul, zero_smul, add_zero, zero_sub, norm_neg] at h5
      have h7 : |t - t₀| = 0 := by nlinarith [abs_nonneg (t - t₀)]
      rw [sub_eq_zero.1 (abs_eq_zero.1 h7)]; exact h3
    · rw [← h3, h, sub_self, norm_zero] at h4
      linarith
  filter_upwards [hell, Ioo_mem_nhdsGT hr₁, Ioo_mem_nhdsGT hr₂, Ioo_mem_nhdsGT hLm]
    with r hr h3 h4 h5
  have hr0 : 0 < r := h3.1
  have hsub : Metric.closedBall z r ⊆ O := (Metric.closedBall_subset_ball h4.2).trans h2
  have hring : ∀ s, ‖F (ring z r s) - ellipse (F z) (L 1) (L Complex.I) r s‖ ≤ c / 2 * r :=
    fun s => by
      have h6 := h1 (y := ring z r s) (by rw [dist_eq_norm, norm_ring_sub hr0.le]; exact h3.2)
      rw [norm_ring_sub hr0.le] at h6
      rwa [ellipse_eq L (F z) z, ← sub_sub]
  have hmr : (‖L‖ + c) * r < m := by
    have h6 := (lt_div_iff₀ (by positivity)).1 h5.2
    nlinarith [norm_nonneg L]
  -- no point of the deformed ring lies on the deformed curve
  have hne : ∀ y y' : E3, ∀ s, ∀ t ∈ Icc 0 a, ∀ τ ∈ Icc (0 : ℝ) 1,
      ‖y - ellipse (F z) (L 1) (L Complex.I) r s‖ ≤ c / 2 * r →
      y' = η t + τ • (η' t - η t) → y ≠ y' := by
    intro y y' s t ht τ hτ hy hy' he
    rcases hnf t ht with ⟨t₀, h6, h7, h8⟩ | ⟨h6, h7⟩
    · have h9 : ‖y' - (F z + (t - t₀) • v t₀)‖ ≤ c / 2 * |t - t₀| := by
        have h10 := (convex_closedBall (F z + (t - t₀) • v t₀) (c / 2 * |t - t₀|))
          (mem_closedBall_iff_norm.2 h7) (mem_closedBall_iff_norm.2 h8) (sub_nonneg.2 hτ.2) hτ.1
          (sub_add_cancel 1 τ)
        rw [hy', ← mem_closedBall_iff_norm]
        convert h10 using 1
        module
      have h10 := hcT t₀ h6 (r * cos (2 * π * s)) (r * sin (2 * π * s)) (t - t₀)
      have h11 : ‖(⟨r * cos (2 * π * s), r * sin (2 * π * s)⟩ : ℂ)‖ = r := by
        have := norm_ring_sub (z := z) hr0.le s
        rwa [ring_eq, add_sub_cancel_left] at this
      have h12 : (r * cos (2 * π * s)) • L 1 + (r * sin (2 * π * s)) • L Complex.I -
          (t - t₀) • v t₀ = (y' - (F z + (t - t₀) • v t₀)) -
            (y - ellipse (F z) (L 1) (L Complex.I) r s) := by
        rw [he, ellipse]; module
      rw [h11, h12] at h10
      have h13 := h10.trans (norm_sub_le _ _)
      nlinarith [abs_nonneg (t - t₀)]
    · rw [h6, sub_self, smul_zero, add_zero] at hy'
      have h8 : η t - F z = (y - ellipse (F z) (L 1) (L Complex.I) r s) +
          (ellipse (F z) (L 1) (L Complex.I) r s - F z) := by rw [he, hy']; abel
      have h9 : ‖ellipse (F z) (L 1) (L Complex.I) r s - F z‖ ≤ ‖L‖ * r := by
        rw [ellipse_eq L (F z) z, add_sub_cancel_left]
        exact (L.le_opNorm _).trans_eq (by rw [norm_ring_sub hr0.le])
      rw [h8] at h7
      have h10 := h7.trans (norm_add_le _ _)
      nlinarith
  have hell0 : ∀ s, ‖ellipse (F z) (L 1) (L Complex.I) r s -
      ellipse (F z) (L 1) (L Complex.I) r s‖ ≤ c / 2 * r := fun s => by
    rw [sub_self, norm_zero]; positivity
  refine ⟨fun s t ht => hne _ _ s t ht 0 ⟨le_rfl, zero_le_one⟩ (hring s) (by simp), ?_⟩
  rw [gaussInt_seg (closedCurve_comp_ring hO hF hr0.le hsub)
    (closedCurve_ellipse (F z) (L 1) (L Complex.I) r) hη hη' fun τ hτ s _ t ht => ?_]
  · exact hr fun s _ t ht => hne _ _ s t ht 1 ⟨zero_le_one, le_rfl⟩ (hell0 s) (by simp)
  · refine hne _ _ s t ht τ hτ ?_ rfl
    have h6 := (convex_closedBall (ellipse (F z) (L 1) (L Complex.I) r s) (c / 2 * r))
      (mem_closedBall_iff_norm.2 (hring s)) (mem_closedBall_iff_norm.2 (hell0 s))
      (sub_nonneg.2 hτ.2) hτ.1 (sub_add_cancel 1 τ)
    rw [← mem_closedBall_iff_norm]
    convert h6 using 1
    unfold seg
    module

end MathlibExt.KhesinClosed
