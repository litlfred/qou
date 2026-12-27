import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.FlatTurnJn

/-!
# The turn of the flat angle along a path

`flatTurn k η a` is the change of the flat angle of the circle map of `η` along a path `a` that need
not be closed. It adds up over joined paths (`flatTurn_jn`), it is `2π` times the winding number for
loops (`flatTurn_loop`), and it is bounded by the absolute Gauss integral (`flatTurn_le`).

Archimedean step: T1 flatTurn_le angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]

/-- **The flat turn is bounded by the absolute Gauss integral.** -/
theorem flatTurn_le {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {e : ℝ → M}
    (he : ClosedCurve 1 fun t => k (e t)) (hek : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {a : ℝ → M}
    (ha : PiecewiseC1 I a 1) (hd : Apart a e) {ρ B R : ℝ}
    (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (k (e t)) ≤ ρ) (hB0 : 0 ≤ B)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv (fun t => k (e t)) t) ≤ B)
    (hR : ρ + B < R) :
    ENNReal.ofReal |flatTurn k (fun t => k (e t)) a| ≤
      ENNReal.ofReal (8 * Real.pi) * absGauss k R a e := by
  have hac := continuousOn_of_piecewise ha
  have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (k (e t)) :=
    fun s hs t ht => by rw [k.left_inv (hek t ht)]; exact hd s hs t ht
  obtain ⟨θ, t1, t2⟩ := exists_lift hk.target he hac hd'
  have h1 := flat_lift_bound hk he ha hd' hρ hB0 hB hR t1 t2
  have h2 := integrableOn_inBall hk he ha hd' R
  rw [flatTurn_eq t1 t2]
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  rw [ENNReal.ofReal_mul (by positivity), absGauss_eq R hac,
    ofReal_integral_eq_lintegral_ofReal h2.abs (Eventually.of_forall fun s => abs_nonneg _)]
  refine mul_le_mul_left' (lintegral_mono fun s => ?_) _
  rw [← Real.enorm_eq_ofReal_abs]
  refine (enorm_integral_le_lintegral_enorm _).trans ?_
  exact lintegral_mono' (Measure.restrict_mono Ioc_subset_Icc_self le_rfl) le_rfl

end

end MathlibExt.KhesinClosed
