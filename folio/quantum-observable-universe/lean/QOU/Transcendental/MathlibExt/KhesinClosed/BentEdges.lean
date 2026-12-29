import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.MregConst

/-!
# Edges in general position

An edge from `P` to `Q` in the chart `k` is the segment from `k P` to a point `m`, followed by the
segment from `m` to `k Q` (`bent`). For almost every `m` it crosses a given disc transversally
(`ae_mcross_bent`), if `P` and `Q` do not lie on the disc.

`MReg I a e`: in every chart onto `ℝ³` that contains the curve `e`, it is continuous, and
differentiable off a countable set with bounded derivative.

Archimedean step: T2 ae_mcross_bent values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] [T2Space M]

/-- **Almost every edge from `P` to `Q` crosses a disc transversally.** -/
theorem ae_mcross_bent (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {G : ℂ → M}
    (hG : IsDisc I G) {p q : R3} (hp : k.symm p ∉ G '' Metric.closedBall 0 1)
    (hq : k.symm q ∉ G '' Metric.closedBall 0 1) :
    ∀ᵐ m : R3, ∃ X, MCross μ G (fun t => k.symm (bent p m q t)) 1 X := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  filter_upwards [ae_chord hk hG hp, ae_chord hk hG hq] with m hm hm'
  refine exists_mcross hI hμ hG.cont (fun w hw => hG.mdiff hw)
    (hk.smooth_symm.continuous.comp (continuous_bent p m q)).continuousOn fun w hw t ht h => ?_
  have hsign : ∀ v : R3, HasDerivAt (bent p m q) v t →
      w ∈ Metric.ball (0 : ℂ) 1 → det3 (fderiv ℝ (fun z => k (G z)) w 1)
        (fderiv ℝ (fun z => k (G z)) w Complex.I) v ≠ 0 →
      MDifferentiableAt 𝓘(ℝ, ℝ) I (fun t => k.symm (bent p m q t)) t ∧
        edgeSign μ G (fun t => k.symm (bent p m q t)) w t ≠ 0 := fun v hv hwb hD => by
    have h1 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun t => k.symm (bent p m q t)) t :=
      (hk.mdiff_symm _).comp t (mdifferentiableAt_iff_differentiableAt.2 hv.differentiableAt)
    refine ⟨h1, ?_⟩
    rw [edgeSign_eq hk hσ (hG.mdiff hwb) h1 h (by rw [h]; exact hk.symm_mem _), chartSign]
    have h2 : (fun s => k (k.symm (bent p m q s))) = bent p m q := funext fun s => hk.right_inv _
    rw [h2, hv.deriv]
    exact mul_ne_zero (sign_ne_zero.2 hD) hσ0
  have h01 : t ≠ 0 := by
    rintro rfl
    rw [bent_zero] at h
    exact hp ⟨w, hw, h⟩
  have h11 : t ≠ 1 := by
    rintro rfl
    rw [bent_one] at h
    exact hq ⟨w, hw, h⟩
  have hI1 : t ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne ht.1 h01.symm, lt_of_le_of_ne ht.2 h11⟩
  have hdet : ∀ (c : ℝ) (u : R3), c ≠ 0 → det3 (fderiv ℝ (fun z => k (G z)) w 1)
      (fderiv ℝ (fun z => k (G z)) w Complex.I) u ≠ 0 →
      det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I)
        (c • u) ≠ 0 := fun c u hc hu => by
    have h9 : det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I)
        (c • u) = c * det3 (fderiv ℝ (fun z => k (G z)) w 1)
          (fderiv ℝ (fun z => k (G z)) w Complex.I) u := by
      simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
    rw [h9]; exact mul_ne_zero hc hu
  rcases lt_trichotomy t (1 / 2) with h2 | rfl | h2
  · rw [bent_of_le h2.le] at h
    obtain ⟨h3, h4⟩ := hm.2 w hw _ h
    rw [← bent_of_le (q := q) h2.le] at h
    exact ⟨h3, hI1, hsign _ (hasDerivAt_bent_left p m q h2) h3 (hdet 2 _ two_ne_zero h4)⟩
  · rw [bent_half] at h
    exact absurd ⟨w, hw, h⟩ hm.1
  · rw [bent_of_ge h2.le] at h
    obtain ⟨h3, h4⟩ := hm'.2 w hw _ h
    rw [← bent_of_ge (p := p) h2.le] at h
    exact ⟨h3, hI1, hsign _ (hasDerivAt_bent_right p m q h2) h3 (hdet (-2) _ (by norm_num) h4)⟩

end MathlibExt.KhesinClosed
