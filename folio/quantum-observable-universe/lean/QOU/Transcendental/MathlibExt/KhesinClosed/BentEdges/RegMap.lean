import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.RegBent

/-!
# Edges in general position: `Reg.map`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 Reg.map
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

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
    one_ne_zero).hasFDerivAt.comp_hasDerivAt t h1.hasDerivAt
  exact ⟨h3.differentiableAt, by
    have h4 : deriv (fun s => φ (γ s)) t = fderiv ℝ φ (γ t) (deriv γ t) := h3.deriv
    rw [h4]
    exact ContinuousLinearMap.le_of_opNorm_le_of_le _ (hK t ht') h2⟩

end MathlibExt.KhesinClosed
