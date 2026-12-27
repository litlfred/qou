import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
# The change of two smooth charts

The change of two charts that differ from extended charts by smooth maps is of class `C²`
(`contDiffAt_change₂`). So the estimates for the change of charts hold on compact sets
(`exists_change`).

Archimedean step: T2 contDiffAt_change₂
-/

set_option autoImplicit false

open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The extended chart, in a smooth chart. -/
lemma contDiffAt_ext {k : OpenPartialHomeomorph M R3} {x₀ : M} (hx : InChart I k x₀) (x₁ : M)
    {z : R3} (hz : k.symm z ∈ (extChartAt I x₁).source) :
    ContDiffAt ℝ 2 (fun z => extChartAt I x₁ (k.symm z)) z := by
  haveI : IsManifold I 2 M := IsManifold.of_le (n := ∞) two_le_infty
  have h1 : ContMDiffAt 𝓘(ℝ, R3) I 2 (fun z => (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)))
      z := ((contMDiffOn_extChartAt_symm (n := 2) x₀).contMDiffAt (hx.nhds z)).comp z
        hx.smooth.contMDiff.contMDiffAt
  have h2 : ∀ z, (extChartAt I x₀).symm (extChartAt I x₀ (k.symm z)) = k.symm z := fun z =>
    (extChartAt I x₀).left_inv (hx.mem z)
  simp only [h2] at h1
  exact contMDiffAt_iff_contDiffAt.1 ((contMDiffAt_extChartAt' (n := 2)
    (by rwa [extChartAt_source] at hz)).comp z h1)

/-- **The change of two smooth charts is of class `C²`.** -/
theorem contDiffAt_change₂ {k l : OpenPartialHomeomorph M R3} (hl : SmoothChart I l) {x₀ x₁ : M}
    (hk : InChart I k x₀) (hx : InChart I l x₁) {z : R3} (hz : k.symm z ∈ l.source)
    (hkc : Continuous k.symm) : ContDiffAt ℝ 2 (fun z => l (k.symm z)) z := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let φ := extChartAt I x₁
  set w := l (k.symm z) with hw
  have hlw : l.symm w = k.symm z := l.left_inv hz
  let F : R3 → KhesinCorrected.E3 := fun z => φ (l.symm z)
  let G : KhesinCorrected.E3 → R3 := fun u => l (φ.symm u)
  have hF : ContDiff ℝ 2 F := hx.smooth
  have hmem : k.symm z ∈ φ.source := hlw ▸ hx.mem w
  have hsymm : φ.symm (F w) = k.symm z := by
    change φ.symm (φ (l.symm w)) = _
    rw [hlw, φ.left_inv hmem]
  have hG : ContDiffAt ℝ 1 G (F w) := contMDiffAt_iff_contDiffAt.1
    ((hl.smooth.contMDiffAt (l.open_source.mem_nhds (hsymm ▸ hz))).comp (F w)
      ((contMDiffOn_extChartAt_symm (n := 1) x₁).contMDiffAt (hx.nhds w)))
  have hF' := (hF.contDiffAt (x := w)).differentiableAt (by norm_num)
  have hG' := hG.differentiableAt le_rfl
  have e1 : (fderiv ℝ G (F w)).comp (fderiv ℝ F w) = ContinuousLinearMap.id ℝ R3 := by
    rw [← fderiv_comp w hG' hF']
    have : G ∘ F = id := funext fun u => by
      change l (φ.symm (φ (l.symm u))) = u
      rw [φ.left_inv (hx.mem u), hl.right_inv]
    rw [this, fderiv_id]
  have hGw : G (F w) = w := by change l (φ.symm (F w)) = w; rw [hsymm]
  have e2 : (fderiv ℝ F w).comp (fderiv ℝ G (F w)) = ContinuousLinearMap.id ℝ _ := by
    have h1 : HasFDerivAt F (fderiv ℝ F w) (G (F w)) := by rw [hGw]; exact hF'.hasFDerivAt
    have h2 := (h1.comp (F w) hG'.hasFDerivAt)
    refine h2.unique ((hasFDerivAt_id (F w)).congr_of_eventuallyEq ?_)
    have h3 : ContinuousAt φ.symm (F w) := (continuousOn_extChartAt_symm x₁).continuousAt
      (hx.nhds w)
    filter_upwards [hx.nhds w, h3.preimage_mem_nhds (l.open_source.mem_nhds (hsymm ▸ hz))]
      with u hu hu'
    change φ (l.symm (l (φ.symm u))) = u
    rw [l.left_inv hu', φ.right_inv hu]
  let L : R3 ≃L[ℝ] KhesinCorrected.E3 := ContinuousLinearEquiv.equivOfInverse (fderiv ℝ F w)
    (fderiv ℝ G (F w)) (fun v => congrArg (fun A : R3 →L[ℝ] R3 => A v) e1)
      (fun v => congrArg (fun A : KhesinCorrected.E3 →L[ℝ] KhesinCorrected.E3 => A v) e2)
  have hL : HasFDerivAt F (L : R3 →L[ℝ] KhesinCorrected.E3) w := hF'.hasFDerivAt
  have hg := (hF.contDiffAt (x := w)).to_localInverse hL (by norm_num)
  have hz' : F w = φ (k.symm z) := by change φ (l.symm w) = _; rw [hlw]
  rw [hz'] at hg
  refine (hg.comp z (contDiffAt_ext hk x₁ hmem)).congr_of_eventuallyEq ?_
  have hlc : ContinuousAt (fun z => l (k.symm z)) z :=
    ContinuousAt.comp (l.continuousAt hz) hkc.continuousAt
  have h4 := ((hF.contDiffAt (x := w)).hasStrictFDerivAt' hL (by norm_num)).eventually_left_inverse
  filter_upwards [hlc.eventually h4, hkc.continuousAt.preimage_mem_nhds
    (l.open_source.mem_nhds hz)] with u hu hu'
  have h5 : F (l (k.symm u)) = φ (k.symm u) := by
    change φ (l.symm (l (k.symm u))) = _
    rw [l.left_inv hu']
  rw [h5] at hu
  exact hu.symm

/-- **The change of charts on compact sets.** -/
theorem exists_change {k l : OpenPartialHomeomorph M R3} (hks : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hk : InChart I k x₀) (hx : InChart I l x₁) {K : Set R3}
    (hK : IsCompact K) (hKl : ∀ z ∈ K, k.symm z ∈ l.source) :
    ∃ C : ℝ, ∀ x ∈ K, ∀ y ∈ K, Change C x y (l (k.symm x)) (l (k.symm y))
      (fderiv ℝ (fun z => l (k.symm z)) x) (fderiv ℝ (fun z => l (k.symm z)) y) := by
  let f : R3 → R3 := fun z => l (k.symm z)
  let g : R3 → R3 := fun z => k (l.symm z)
  have hf : ∀ x ∈ K, ContDiffAt ℝ 2 f x := fun x h =>
    contDiffAt_change₂ hl hk hx (hKl x h) hks.smooth_symm.continuous
  have hgf : ∀ x ∈ K, g (f x) = x := fun x h => by
    change k (l.symm (l (k.symm x))) = x
    rw [l.left_inv (hKl x h), hks.right_inv]
  have hfK : IsCompact (f '' K) := hK.image_of_continuousOn fun x h =>
    (hf x h).continuousAt.continuousWithinAt
  have hg : ∀ y ∈ f '' K, ContDiffAt ℝ 2 g y := by
    rintro _ ⟨x, h, rfl⟩
    refine contDiffAt_change₂ hks hx hk ?_ hl.smooth_symm.continuous
    change l.symm (l (k.symm x)) ∈ _
    rw [l.left_inv (hKl x h)]; exact hks.symm_mem x
  obtain ⟨C, h0, hC⟩ := exists_pair_estimates hK hf
  obtain ⟨D, h0', hD⟩ := exists_pair_estimates hfK hg
  refine ⟨C + D, fun x h y h' => ?_⟩
  obtain ⟨a1, a2, a3, a4⟩ := (hC x h y h').mono (by linarith : C ≤ C + D)
  have b1 := ((hD _ (mem_image_of_mem f h) _ (mem_image_of_mem f h')).mono
    (by linarith : D ≤ C + D)).1
  rw [hgf x h, hgf y h'] at b1
  exact ⟨by positivity, b1, a2, ((hC y h' y h').mono (by linarith : C ≤ C + D)).2.1, a3, a4⟩

end MathlibExt.KhesinClosed
