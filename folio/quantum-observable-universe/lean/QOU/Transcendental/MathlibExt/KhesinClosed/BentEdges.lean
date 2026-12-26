import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo

/-!
# Edges in general position

An edge from `P` to `Q` in the chart `k` is the segment from `k P` to a point `m`, followed by the
segment from `m` to `k Q` (`bent`). For almost every `m` it crosses a given disc transversally
(`ae_mcross_bent`), if `P` and `Q` do not lie on the disc.

`MReg I a e`: in every chart onto `ℝ³` that contains the curve `e`, it is continuous, and
differentiable off a countable set with bounded derivative.

Archimedean step: T2 critical values of a map of `ℝ³` form a null set
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The segment from `p` to `m`, then the segment from `m` to `q`. -/
noncomputable def bent (p m q : R3) (t : ℝ) : R3 :=
  if t ≤ 1 / 2 then p + (2 * t) • (m - p) else q + (2 - 2 * t) • (m - q)

lemma bent_of_le {p m q : R3} {t : ℝ} (h : t ≤ 1 / 2) : bent p m q t = p + (2 * t) • (m - p) :=
  if_pos h

lemma bent_of_ge {p m q : R3} {t : ℝ} (h : 1 / 2 ≤ t) :
    bent p m q t = q + (2 - 2 * t) • (m - q) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [bent_of_le le_rfl]; norm_num

lemma bent_zero (p m q : R3) : bent p m q 0 = p := by
  rw [bent_of_le (by norm_num)]; simp

lemma bent_one (p m q : R3) : bent p m q 1 = q := by
  rw [bent_of_ge (by norm_num)]; norm_num

lemma bent_half (p m q : R3) : bent p m q (1 / 2) = m := by
  rw [bent_of_le le_rfl]; norm_num

lemma continuous_bent (p m q : R3) : Continuous (bent p m q) :=
  Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const fun t ht => by
    rw [ht]; norm_num

lemma hasDerivAt_bent_left (p m q : R3) {t : ℝ} (h : t < 1 / 2) :
    HasDerivAt (bent p m q) ((2 : ℝ) • (m - p)) t := by
  have h1 : HasDerivAt (fun t : ℝ => p + (2 * t) • (m - p)) ((2 : ℝ) • (m - p)) t := by
    have h2 : HasDerivAt (fun t : ℝ => 2 * t) 2 t := by simpa using (hasDerivAt_id t).const_mul 2
    exact (h2.smul_const (m - p)).const_add p
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [gt_mem_nhds h] with s hs using bent_of_le hs.le

lemma hasDerivAt_bent_right (p m q : R3) {t : ℝ} (h : 1 / 2 < t) :
    HasDerivAt (bent p m q) ((-2 : ℝ) • (m - q)) t := by
  have h1 : HasDerivAt (fun t : ℝ => q + (2 - 2 * t) • (m - q)) ((-2 : ℝ) • (m - q)) t := by
    have h2 : HasDerivAt (fun t : ℝ => 2 - 2 * t) (-2) t := by
      simpa using ((hasDerivAt_id t).const_mul 2).const_sub 2
    exact (h2.smul_const (m - q)).const_add q
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [lt_mem_nhds h] with s hs using bent_of_ge hs.le

lemma reg_bent (p m q : R3) (a : ℝ) : Reg a (bent p m q) := by
  refine ⟨(continuous_bent p m q).continuousOn, {1 / 2}, countable_singleton _,
    max ‖(2 : ℝ) • (m - p)‖ ‖(-2 : ℝ) • (m - q)‖, fun t ht => ?_⟩
  rcases lt_or_gt_of_ne ht.2 with h | h
  · have h1 := hasDerivAt_bent_left p m q h
    exact ⟨h1.differentiableAt, by rw [h1.deriv]; exact le_max_left _ _⟩
  · have h1 := hasDerivAt_bent_right p m q h
    exact ⟨h1.differentiableAt, by rw [h1.deriv]; exact le_max_right _ _⟩

/-- A `C¹` map of an open set preserves the regularity. -/
lemma Reg.map {φ : R3 → R3} {W : Set R3} (hWo : IsOpen W) (hφ : ContDiffOn ℝ 1 φ W) {a : ℝ}
    {γ : ℝ → R3} (h : Reg a γ) (hγ : ∀ s ∈ Icc 0 a, γ s ∈ W) : Reg a fun s => φ (γ s) := by
  obtain ⟨hc, C, hC, B, hB⟩ := h
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    ((continuousOn_fderiv' hWo hφ).comp hc hγ)
  refine ⟨hφ.continuousOn.comp hc hγ, C, hC, K * B, fun t ht => ?_⟩
  obtain ⟨h1, h2⟩ := hB t ht
  have ht' := Ioo_subset_Icc_self ht.1
  have h3 := ((hφ.contDiffAt (hWo.mem_nhds (hγ t ht'))).differentiableAt
    le_rfl).hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, by
    have h4 : deriv (fun s => φ (γ s)) t = fderiv ℝ φ (γ t) (deriv γ t) := h3.deriv
    rw [h4]
    exact ContinuousLinearMap.le_of_opNorm_le_of_le _ (hK t ht') h2⟩

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

variable (I) in
/-- The curve is regular in every chart that contains it. -/
def MReg (a : ℝ) (e : ℝ → M) : Prop :=
  ∀ k : OpenPartialHomeomorph M R3, SmoothChart I k → (∀ t ∈ Icc 0 a, e t ∈ k.source) →
    Reg a fun t => k (e t)

/-- Regularity in one chart is enough. -/
lemma mreg_of_chart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {a : ℝ} {γ : ℝ → R3}
    (h : Reg a γ) : MReg I a fun t => k.symm (γ t) := by
  intro k' hk' hs
  have hWo : IsOpen (k.symm ⁻¹' k'.source) := k'.open_source.preimage hk.smooth_symm.continuous
  refine Reg.map (φ := fun z => k' (k.symm z)) hWo ?_ h hs
  exact contMDiffOn_iff_contDiffOn.1
    (hk'.smooth.comp hk.smooth_symm.contMDiffOn fun z hz => hz)

lemma mreg_const (a : ℝ) (P : M) : MReg I a fun _ : ℝ => P :=
  fun _ _ _ => Reg.of_contDiff a contDiff_const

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
