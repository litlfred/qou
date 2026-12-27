import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings

/-!
# Transversal crossings are finite in number: `isolated_of_det`

One step towards `exists_mcross`; see `FiniteCrossings.lean`.

Archimedean step: T2 isolated_of_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- A crossing with independent derivatives is isolated, in coordinates. -/
lemma isolated_of_det {g : ℂ → R3} {γ : ℝ → R3} {w : ℂ} {t : ℝ} (hg : DifferentiableAt ℝ g w)
    (hγ : DifferentiableAt ℝ γ t) (h0 : g w = γ t)
    (hD : det3 (fderiv ℝ g w 1) (fderiv ℝ g w Complex.I) (deriv γ t) ≠ 0) :
    ∀ᶠ p : ℂ × ℝ in 𝓝 (w, t), g p.1 = γ p.2 → p = (w, t) := by
  obtain ⟨c, hc, hb⟩ := exists_transversal_bound hD
  have h1 : HasFDerivAt (fun p : ℂ × ℝ => g p.1 - γ p.2)
      ((fderiv ℝ g w).comp (ContinuousLinearMap.fst ℝ ℂ ℝ) -
        ((ContinuousLinearMap.id ℝ ℝ).smulRight (deriv γ t)).comp
          (ContinuousLinearMap.snd ℝ ℂ ℝ)) (w, t) := by
    have h2 : HasFDerivAt (fun p : ℂ × ℝ => g p.1) _ (w, t) :=
      HasFDerivAt.comp (w, t) hg.hasFDerivAt hasFDerivAt_fst
    have h3 : HasFDerivAt (fun p : ℂ × ℝ => γ p.2) _ (w, t) :=
      HasFDerivAt.comp (w, t) (hasDerivAt_iff_hasFDerivAt.1 hγ.hasDerivAt) hasFDerivAt_snd
    refine (h2.sub h3).congr_fderiv ?_
    ext p <;> simp
  filter_upwards [h1.isLittleO.def (half_pos hc)] with p hp h2
  beta_reduce at hp
  rw [h2, sub_self, h0, sub_self, sub_zero, zero_sub, norm_neg] at hp
  have h3 := hb (p.1 - w).re (p.1 - w).im (p.2 - t)
  have h4 : (p.1 - w).re • fderiv ℝ g w 1 + (p.1 - w).im • fderiv ℝ g w Complex.I =
      fderiv ℝ g w (p.1 - w) := by
    rw [← map_smul, ← map_smul, ← map_add]
    congr 1
    refine Complex.ext ?_ ?_ <;> simp
  rw [h4, Complex.eta] at h3
  have h5 : ‖p - (w, t)‖ ≤ ‖p.1 - w‖ + |p.2 - t| := by
    rw [Prod.norm_def]
    exact max_le (le_add_of_nonneg_right (abs_nonneg _)) (le_add_of_nonneg_left (norm_nonneg _))
  have h6 : ‖fderiv ℝ g w (p.1 - w) - (p.2 - t) • deriv γ t‖ ≤ c / 2 * ‖p - (w, t)‖ := by
    simpa using hp
  have h7 : ‖p - (w, t)‖ ≤ 0 := by
    have h8 := h3.trans (h6.trans (mul_le_mul_of_nonneg_left h5 (half_pos hc).le))
    nlinarith [norm_nonneg (p.1 - w), abs_nonneg (p.2 - t)]
  exact sub_eq_zero.1 (norm_le_zero_iff.1 h7)

end MathlibExt.KhesinClosed
