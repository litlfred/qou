import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.GaussLLeKap

/-!
# The absolute Gauss integral of two curves in a ball of a chart

`absGauss k R a e` is the integral of `|gauss|` over the curves `a` and `e`, in the coordinates of
the chart `k`, over the part of `a` in the ball of radius `R`. It bounds the winding number of a
loop (`windingNo_le_absGauss`), it adds up over joined curves, it does not change when a curve is
reversed, and it is at most the product of the speeds times the integral of `1/r²`
(`absGauss_le_kap`).

Archimedean step: T2 absGauss_le_kap change of variables on an interval
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- **The absolute Gauss integral is at most the speeds times the integral of `1/r²`.** -/
theorem absGauss_le_kap {R A E : ℝ} {a e : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A)
    (he : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source ∧ nrm (k (e t)) ≤ R)
    (hE : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) :
    absGauss k R a e ≤ ENNReal.ofReal (6 * (A * E)) *
      ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a s) (e t) := by
  rw [absGauss_eq R ha, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine le_trans ?_ (lintegral_mono' (Measure.restrict_mono (fun s hs => hs.1 :
    inBall k R a ⊆ Icc 0 1) le_rfl) le_rfl)
  refine lintegral_mono_ae ((ae_restrict_iff' (measurableSet_inBall k R ha)).2 ?_)
  filter_upwards [hA] with s h1 hs
  exact gaussL_le_kap he hE ⟨hs.2.1, hs.2.2.le⟩ (h1 hs.1 hs.2.1 hs.2.2.le)

end

end MathlibExt.KhesinClosed
