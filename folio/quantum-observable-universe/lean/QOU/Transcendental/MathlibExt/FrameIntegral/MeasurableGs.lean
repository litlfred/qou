import QOU.Transcendental.MathlibExt.FrameIntegral.MeasurableExtend

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 2 of 19: `measurable_gs`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.measurable_gs`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

theorem measurable_gs (j : ℕ) :
    Measurable fun v : Fin k → EuclideanSpace 𝕜 (Fin n) => gs (extend v) j := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have h : (fun v : Fin k → EuclideanSpace 𝕜 (Fin n) => gs (extend v) j) = fun v =>
        extend v j - ∑ i : Fin j, coef (gs (extend v) i) (extend v j) • gs (extend v) i := by
      funext v
      rw [gs]
    rw [h]
    exact (measurable_extend j).sub (Finset.measurable_sum _ fun i _ =>
      (measurable_coef RCLike.continuous_conj.measurable
        (by simpa only [Ring.inverse_eq_inv'] using measurable_inv) (ih i i.2)
        (measurable_extend j)).smul
          (ih i i.2))

end MathlibExt.FrameIntegral
