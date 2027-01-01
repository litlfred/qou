import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo.ContinuousOnZoom

/-!
# Gauss's linking integral under a diffeomorphism: `ClosedCurve.map`

One step towards `gaussInt_diffeo`; see `LinkingDiffeo.lean`.

Archimedean step: T2 ClosedCurve.map
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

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
    (by simp)).hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, by
    have h4 : deriv (fun s => φ (γ s)) t = fderiv ℝ φ (γ t) (deriv γ t) := h3.deriv
    rw [h4]
    exact ContinuousLinearMap.le_of_opNorm_le_of_le _ (hK t ht') h2⟩

end MathlibExt.KhesinClosed
