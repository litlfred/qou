import QOU.Transcendental.MathlibExt.KhesinClosed.ChartChange.ContDiffAtExt

/-!
# The change of two smooth charts: `contDiffAt_change₂`

One step towards `exists_change`; see `ChartChange.lean`.

Archimedean step: T2 contDiffAt_change₂
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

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
  have hG' := hG.differentiableAt one_ne_zero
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

end MathlibExt.KhesinClosed
