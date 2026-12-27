import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.KapSymm

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `gaussL_le_kap`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 gaussL_le_kap
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma gaussL_le_kap {R E : ℝ} {e : ℝ → M}
    (he : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source ∧ nrm (k (e t)) ≤ R)
    (hE : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) {x : M}
    (hx : x ∈ k.source ∧ nrm (k x) ≤ R) {A : ℝ} {v : R3} (hv : nrm v ≤ A) :
    gaussL k e x v ≤ ENNReal.ofReal (6 * (A * E)) * ∫⁻ t in Icc (0 : ℝ) 1, kap k R x (e t) := by
  rw [gaussL, lineL, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hE] with t h1 ht
  have hA0 : 0 ≤ A := (nrm_nonneg _).trans hv
  have h2 := (abs_gauss_le (k x) (k (e t)) v (deriv (fun t => k (e t)) t))
  rw [kap_of_mem hx (he t ht), Real.enorm_eq_ofReal_abs,
    ← ENNReal.ofReal_mul (by have := (nrm_nonneg _).trans (h1 ht); positivity)]
  refine ENNReal.ofReal_le_ofReal (h2.trans ?_)
  have h3 := mul_le_mul ((norm_le_nrm v).trans hv) ((norm_le_nrm _).trans (h1 ht))
    (norm_nonneg _) hA0
  have h4 := mul_le_mul_of_nonneg_left h3 (mul_nonneg (by norm_num : (0 : ℝ) ≤ 6)
    (ker_nonneg (k x - k (e t))))
  linarith

end

end MathlibExt.KhesinClosed
