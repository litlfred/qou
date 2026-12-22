import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.BoundedWeighted
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence

/-!
# `FuchsianConvergence`, step 5 of 6: `summable_norm_mul_pow`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_norm_mul_pow
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

/-- **Convergence**: under the hypotheses of `bounded_weighted`, `∑ ‖H_k‖ s^k` converges for
every `0 ≤ s < r`. -/
theorem summable_norm_mul_pow (M H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge M H)
    (C ρ r : ℝ) (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hM : ∀ m, 0 < m → ‖M m‖ ≤ C * ρ ^ m) (s : ℝ) (hs0 : 0 ≤ s) (hs : s < r) :
    Summable fun k => ‖H k‖ * s ^ k := by
  obtain ⟨D, hD⟩ := bounded_weighted M H h0 hH C ρ r hC hρ hr hθ hM
  have hq0 : 0 ≤ s / r := div_nonneg hs0 hr.le
  have hq1 : s / r < 1 := (div_lt_one hr).2 hs
  refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_)
    ((summable_geometric_of_lt_one hq0 hq1).mul_left D)
  have hrk : 0 < r ^ k := pow_pos hr k
  calc ‖H k‖ * s ^ k = (‖H k‖ * r ^ k) * (s / r) ^ k := by
        rw [div_pow]; field_simp
    _ ≤ D * (s / r) ^ k := by gcongr; exact hD k

end QOU.KZ.FuchsianConvergence
