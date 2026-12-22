import QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal
import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `TransferMatrixNoSurfaceTermReal`, step 2 of 5: `log_spectral_sum_sub_tendsto`

Split from `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_spectral_sum_sub_tendsto
-/


namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset


/-- **`ln Z_A = A·ln λ₀ + ln c₀ + o(1)`.** -/
theorem log_spectral_sum_sub_tendsto {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hc : 0 < c i₀) (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) :
    Tendsto (fun A : ℕ => Real.log (∑ i, c i * lam i ^ A) - A * Real.log (lam i₀)) atTop
      (𝓝 (Real.log (c i₀))) := by
  have hr := spectral_ratio_tendsto c lam i₀ hlam hdom
  have hlog := (Real.continuousAt_log hc.ne').tendsto.comp hr
  have hev : ∀ᶠ A : ℕ in atTop, (∑ i, c i * lam i ^ A) / lam i₀ ^ A ≠ 0 :=
    hr.eventually_ne hc.ne'
  refine hlog.congr' ?_
  filter_upwards [hev] with A hA
  have hp : lam i₀ ^ A ≠ 0 := pow_ne_zero _ hlam.ne'
  have hZ : (∑ i, c i * lam i ^ A) ≠ 0 := by
    intro h; apply hA; rw [h, zero_div]
  simp only [Function.comp]
  rw [Real.log_div hZ hp, Real.log_pow]


end QOU.Nuclear.TransferMatrixNoSurfaceTerm
