import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LintegralAffine

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lineL_congr`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lineL_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma lineL_congr {c c' : ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, c t = c' t) :
    lineL k F c = lineL k F c' := by
  unfold lineL
  rw [restrict_Icc_eq_Ioo]
  refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
  have h1 : (fun t => k (c t)) =ᶠ[𝓝 t] fun t => k (c' t) := by
    filter_upwards [Ioo_mem_nhds ht.1 ht.2] with r hr
    rw [h r (Ioo_subset_Icc_self hr)]
  rw [h1.deriv_eq, h t (Ioo_subset_Icc_self ht)]

end

end MathlibExt.KhesinClosed
