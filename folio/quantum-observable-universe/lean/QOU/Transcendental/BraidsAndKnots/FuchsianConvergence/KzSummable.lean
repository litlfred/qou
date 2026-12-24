import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.SummableNormMulPow
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence

/-!
# `FuchsianConvergence`, step 6 of 6: `kz_summable`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_summable
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

/-- **KZ**: the normalised formal solution at `z = 0` of the three-point KZ system converges on
`|z| < 1`, for any residues `A, B` (non-resonance is only needed for existence). -/
theorem kz_summable (A B : R) (H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 A B) H)
    (s : ℝ) (hs0 : 0 ≤ s) (hs : s < 1) :
    Summable fun k => ‖H k‖ * s ^ k := by
  refine summable_norm_mul_pow (kzM0 A B) H h0 hH ‖B‖ 1 ((1 + s) / 2) (norm_nonneg _)
    zero_le_one (by linarith) (by linarith) (fun m hm => ?_) s hs0 (by linarith)
  obtain ⟨m, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  simp [kzM0]

end QOU.KZ.FuchsianConvergence
