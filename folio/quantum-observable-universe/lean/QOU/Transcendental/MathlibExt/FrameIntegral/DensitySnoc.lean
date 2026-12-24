import QOU.Transcendental.MathlibExt.FrameIntegral.MeasurableDensity

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 17 of 19: `density_snoc`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.density_snoc`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

theorem density_snoc {e n k : ℕ} (r : Fin k → ℝ) (hr : ∀ i, 0 ≤ r i) (s : ℝ) :
    density e n (k + 1) (Fin.snoc r s) = density e n k r * (∏ i, ENNReal.ofReal (r i ^ e)) *
      ENNReal.ofReal (s ^ (e * (n - k) - 1)) := by
  rw [density, Fin.prod_univ_castSucc, density, ← Finset.prod_mul_distrib]
  refine congrArg₂ (· * ·) (Finset.prod_congr rfl fun i _ => ?_) ?_
  · rw [Fin.snoc_castSucc, ← ENNReal.ofReal_mul (pow_nonneg (hr i) _), ← pow_add]
    refine congrArg (fun m => ENNReal.ofReal (r i ^ m)) ?_
    change e * (n - i) - 1 + e * (k + 1 - 1 - i) = _
    have h : k + 1 - 1 - (i : ℕ) = k - 1 - i + 1 := by omega
    rw [h, mul_add, mul_one, add_assoc]
  · rw [Fin.snoc_last, Fin.val_last, Nat.add_sub_cancel, Nat.sub_self, mul_zero, add_zero]

end MathlibExt.FrameIntegral
