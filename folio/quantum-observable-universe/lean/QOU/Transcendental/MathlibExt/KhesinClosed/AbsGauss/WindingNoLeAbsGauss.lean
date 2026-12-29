import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.AbsGaussBdry

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `windingNo_le_absGauss`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 windingNo_le_absGauss
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]
variable [T2Space M]

/-- **The winding number of a loop is at most four times the absolute Gauss integral.** -/
theorem windingNo_le_absGauss (hk : SmoothChart I k) {e : ℝ → M}
    (he : ClosedCurve 1 fun t => k (e t)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {a : ℝ → M}
    (ha : IsLoop I a) (hd : Apart a e) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (k (e t)) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv (fun t => k (e t)) t) ≤ B)
    (hR : ρ + B < R) :
    ENNReal.ofReal |windingNo k 1 (fun t => k (e t)) a 1| ≤ 4 * absGauss k R a e := by
  have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (k (e t)) :=
    fun s hs t ht => by rw [k.left_inv (hek t ht)]; exact hd s hs t ht
  have h1 := windingNo_bound hk he ha.piecewise hd' hρ hB0 hB hR ha.closed
  have h2 := integrableOn_inBall hk he ha.piecewise hd' R
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  rw [ENNReal.ofReal_mul (by norm_num), absGauss_eq R (continuousOn_of_piecewise ha.piecewise),
    ofReal_integral_eq_lintegral_ofReal h2.abs (Eventually.of_forall fun s => abs_nonneg _)]
  have h4 : ENNReal.ofReal 4 = 4 := by norm_num
  rw [h4]
  refine mul_le_mul_right (lintegral_mono fun s => ?_) 4
  rw [← Real.enorm_eq_ofReal_abs]
  refine (enorm_integral_le_lintegral_enorm _).trans ?_
  exact lintegral_mono' (Measure.restrict_mono Ioc_subset_Icc_self le_rfl) le_rfl

end

end

end MathlibExt.KhesinClosed
