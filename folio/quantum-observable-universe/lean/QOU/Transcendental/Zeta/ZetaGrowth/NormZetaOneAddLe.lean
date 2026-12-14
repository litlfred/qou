import QOU.Transcendental.Zeta.ZetaGrowth.NormCosLeExpAbsIm
import QOU.Transcendental.Zeta.ZetaGrowth
import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `ZetaGrowth`, step 4 of 8: `norm_zeta_one_add_le`

Split from `QOU.Transcendental.Zeta.ZetaGrowth` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZetaGrowth.lean`, which holds step 1.

Archimedean step: T1 norm_zeta_one_add_le
-/

open Complex Filter Topology MeasureTheory Set
namespace QOU.Transcendental.Zeta.ZetaGrowth
open QOU.Transcendental.Zeta.CarlsonReduction

/-- `‖ζ(1+s)‖ ≤ 2(1 + ‖s‖)` on `Re s ≥ 0`, `‖s‖ ≥ 1`. -/
theorem norm_zeta_one_add_le {s : ℂ} (hs : 0 ≤ s.re) (h1 : 1 ≤ ‖s‖) :
    ‖riemannZeta (1 + s)‖ ≤ 2 * (1 + ‖s‖) := by
  have hs0 : s ≠ 0 := by rintro rfl; simp at h1; linarith
  have hw : 1 ≤ (1 + s).re := by simp; linarith
  have hb := zeta_sub_bound hw (by simpa using hs0)
  have hsimp : (1 + s) / (1 + s - 1) = (1 + s) / s := by ring_nf
  rw [hsimp] at hb
  have hn : ‖1 + s‖ ≤ 1 + ‖s‖ := by simpa using norm_add_le (1 : ℂ) s
  have hp : 0 < ‖s‖ := norm_pos_iff.mpr hs0
  have hq : ‖(1 + s) / s‖ ≤ 1 + ‖s‖ := by
    rw [norm_div, div_le_iff₀ hp]; nlinarith [norm_nonneg (1 + s)]
  have hr : ‖1 + s‖ / (1 + s).re ≤ 1 + ‖s‖ := by
    rw [div_le_iff₀ (by linarith)]; nlinarith [norm_nonneg (1 + s)]
  calc ‖riemannZeta (1 + s)‖
      = ‖(riemannZeta (1 + s) - (1 + s) / s) + (1 + s) / s‖ := by ring_nf
    _ ≤ ‖riemannZeta (1 + s) - (1 + s) / s‖ + ‖(1 + s) / s‖ := norm_add_le _ _
    _ ≤ 2 * (1 + ‖s‖) := by linarith

end QOU.Transcendental.Zeta.ZetaGrowth
