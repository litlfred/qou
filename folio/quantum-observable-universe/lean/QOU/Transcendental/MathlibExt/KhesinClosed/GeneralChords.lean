import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.ExistsRing

/-!
# Almost every chord from a point crosses a disc transversally

Let `G` be a disc in `M` and `p` a point in a chart that does not lie on `G`. For almost every `m`
the segment from `p` to `m` misses the boundary of `G` and crosses the inside transversally, and
`m` does not lie on `G` (`ae_chord`). The bad points `m` are the critical values of the map
`(w, l) ↦ p + l (G w - p)`, and the cone over the boundary.

Archimedean step: T2 ae_chord values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **Almost every chord from a point crosses a disc transversally.** -/
theorem ae_chord {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {G : ℂ → M}
    (hG : IsDisc I G) {p : R3} (hp : k.symm p ∉ G '' Metric.closedBall 0 1) :
    ∀ᵐ m : R3, k.symm m ∉ G '' Metric.closedBall 0 1 ∧
      ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t : ℝ, G w = k.symm (p + t • (m - p)) →
        w ∈ Metric.ball (0 : ℂ) 1 ∧
          det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I)
            (m - p) ≠ 0 := by
  obtain ⟨C, hC, hCd⟩ := hG.bdry
  let g : ℂ → R3 := fun z => k (G z)
  let O : Set ℂ := Metric.ball 0 1 ∩ G ⁻¹' k.source
  have hO : IsOpen O := (hG.cont.mono Metric.ball_subset_closedBall).isOpen_inter_preimage
    Metric.isOpen_ball k.open_source
  have hgd : ∀ w ∈ O, DifferentiableAt ℝ g w := fun w hw =>
    mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hw.2).comp w (hG.mdiff hw.1))
  -- the boundary
  let S : Set ℝ := {s | s ∈ Icc (0 : ℝ) 1 ∧ G (ring 0 1 s) ∈ k.source}
  have h1 : volume {m | ∃ s ∈ S, ∃ l : ℝ, m = p + l • (g (ring 0 1 s) - p)} = 0 :=
    volume_cone p (γ := fun s => g (ring 0 1 s)) hC fun s hs =>
      mdifferentiableAt_iff_differentiableAt.1
        ((hk.mdiff hs.1.2).comp s (hCd s ⟨hs.1.1, hs.2⟩))
  -- the inner points
  have h2 : volume (g '' O) = 0 :=
    volume_plane fun w hw => (hgd w hw).differentiableWithinAt
  -- the critical values
  let S' : Set (ℂ × ℝ) := {x | x.1 ∈ O ∧
    det3 (fderiv ℝ g x.1 1) (fderiv ℝ g x.1 Complex.I) (g x.1 - p) = 0}
  have h3 : volume ((fun x : ℂ × ℝ => p + x.2 • (g x.1 - p)) '' S') = 0 := by
    have hd : ∀ x ∈ S', HasFDerivAt (fun x : ℂ × ℝ => p + x.2 • (g x.1 - p))
        (x.2 • (fderiv ℝ g x.1).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) +
          (ContinuousLinearMap.snd ℝ ℂ ℝ).smulRight (g x.1 - p)) x := fun x hx => by
      have h4 : HasFDerivAt (fun x : ℂ × ℝ => g x.1) _ x :=
        HasFDerivAt.comp (g := g) (f := Prod.fst) x (hgd x.1 hx.1).hasFDerivAt hasFDerivAt_fst
      exact (hasFDerivAt_snd.smul (h4.sub_const p)).const_add p
    refine volume_critical (fun x hx => (hd x hx).hasFDerivWithinAt) fun x hx => ?_
    have h5 := hx.2
    rw [det3_expand] at h5 ⊢
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_fst',
      ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.coe_snd', zero_smul, add_zero,
          map_zero, smul_zero, zero_add, one_smul,
      Pi.smul_apply, smul_eq_mul]
    linear_combination x.2 ^ 2 * h5
  have hmt : ∀ z, k.symm z ∈ k.source := hk.symm_mem
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h1, measure_eq_zero_iff_ae_notMem.1 h2,
    measure_eq_zero_iff_ae_notMem.1 h3] with m n1 n2 n3
  have key : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t : ℝ, t ≠ 0 → G w = k.symm (p + t • (m - p)) →
      w ∈ O ∧ g w = p + t • (m - p) ∧ m = p + t⁻¹ • (g w - p) := fun w hw t ht h => by
    have h4 : G w ∈ k.source := by rw [h]; exact hmt _
    have h5 : g w = p + t • (m - p) := by change k (G w) = _; rw [h, hk.right_inv]
    have h6 : m = p + t⁻¹ • (g w - p) := by
      rw [h5, add_sub_cancel_left, inv_smul_smul₀ ht, add_sub_cancel]
    refine ⟨⟨?_, h4⟩, h5, h6⟩
    rw [mem_ball_zero_iff]
    refine lt_of_le_of_ne (mem_closedBall_zero_iff.1 hw) fun h7 => ?_
    obtain ⟨s, hs, rfl⟩ := exists_ring h7
    exact n1 ⟨s, ⟨hs, h4⟩, t⁻¹, h6⟩
  refine ⟨?_, fun w hw t h => ?_⟩
  · rintro ⟨w, hw, h⟩
    obtain ⟨h4, h5, -⟩ := key w hw 1 one_ne_zero (by rw [h, one_smul, add_sub_cancel])
    rw [one_smul, add_sub_cancel] at h5
    exact n2 ⟨w, h4, h5⟩
  · have ht : t ≠ 0 := by
      rintro rfl
      exact hp ⟨w, hw, by rw [h, zero_smul, add_zero]⟩
    obtain ⟨h4, h5, h6⟩ := key w hw t ht h
    refine ⟨h4.1, fun h7 => n3 ⟨(w, t⁻¹), ⟨h4, ?_⟩, h6.symm⟩⟩
    have h8 : g w - p = t • (m - p) := by rw [h5, add_sub_cancel_left]
    change det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (g w - p) = 0
    rw [h8]
    have h9 : det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (t • (m - p)) =
        t * det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (m - p) := by
      simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [h9, h7, mul_zero]

end MathlibExt.KhesinClosed
