import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.TurnJLeKer

/-!
# Random curves that are spread out over the manifold: `swingAt_le_line`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section line

variable {M : Type*} [TopologicalSpace M]

/-- The integral of the kernel along a curve. -/
def lineK (k : OpenPartialHomeomorph M R3) (R : ℝ) (a : ℝ → M) (y : M) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, kap k R (a (cut s)) y

/-- **The swing is at most the integral of the kernel along the curve.** -/
theorem swingAt_le_line (κ : OpenPartialHomeomorph M R3) (r : ℝ) {a : ℝ → M} {A : ℝ}
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ κ.source → nrm (κ (a s)) ≤ r + 1 →
      nrm (deriv (fun t => κ (a t)) s) ≤ A) (y : M) :
    swingAt κ r a y ≤ ENNReal.ofReal A * (3 + ENNReal.ofReal (108 * Real.pi) *
      lineK κ (r + 1) a y) := by
  by_cases hy : y ∈ chartCBall κ r
  swap
  · rw [swingAt, indicator_of_notMem hy]; exact bot_le
  have hy' : y ∈ chartCBall κ (r + 1) := ⟨hy.1, le_trans (show nrm (κ y) ≤ r from hy.2) (by
    linarith)⟩
  have hp := Real.pi_pos
  rw [swingAt, indicator_of_mem hy, swing]
  have h1 : ∀ᵐ s ∂volume.restrict (Icc (0 : ℝ) 1), (chartCBall κ (r + 1)).indicator (fun x =>
      turnJ (κ x - κ y) (deriv (fun t => κ (a t)) s)) (a s) ≤ ENNReal.ofReal A *
        (3 + ENNReal.ofReal (108 * Real.pi) * kap κ (r + 1) (a (cut s)) y) := by
    refine (ae_restrict_iff' measurableSet_Icc).2 ?_
    filter_upwards [hA] with s h2 hs
    rw [cut_eq hs]
    by_cases h3 : a s ∈ chartCBall κ (r + 1)
    · rw [indicator_of_mem h3]
      refine (turnJ_le_ker _ _).trans (mul_le_mul' (ENNReal.ofReal_le_ofReal
        ((norm_le_nrm _).trans (h2 hs h3.1 h3.2))) ?_)
      rw [ENNReal.ofReal_add (by norm_num) (mul_nonneg (by positivity) (ker_nonneg _)),
        ENNReal.ofReal_mul (by positivity)]
      refine add_le_add (by simp) (mul_le_mul_right (le_of_eq ?_) _)
      exact (kap_of_mem h3 hy').symm
    · rw [indicator_of_notMem h3]; exact bot_le
  refine (lintegral_mono_ae h1).trans (le_of_eq ?_)
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_left measurable_const,
    lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  simp [lineK]

end line

end

end MathlibExt.KhesinClosed
