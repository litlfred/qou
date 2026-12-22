import QOU.Transcendental.BraidsAndKnots.SmallHbar.NormCoeffLeSmall
import QOU.Transcendental.BraidsAndKnots.KZPentagon

/-!
# `SmallHbar`, step 6 of 12: `norm_coeff_succ_le`

Split from `QOU.Transcendental.BraidsAndKnots.SmallHbar` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_coeff_succ_le
-/

namespace QOU.KZ.SmallHbar
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ
section Banach
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem norm_coeff_succ_le [NormOneClass R] (A B : R) (H : ℕ → R) (h0 : H 0 = 1)
    (hH : IsFormalGauge (kzM0 A B) H) {a : ℝ} (hA : ‖A‖ ≤ a) (hB : ‖B‖ ≤ a)
    (ha : 2 * a < 1) (k : ℕ) :
    ‖H (k + 1)‖ ≤ a / (1 - 2 * a) * (1 + a / (1 - 2 * a)) ^ k :=
  (norm_coeff_le_small A B H h0 hH hA hB ha k).2
end Banach
end QOU.KZ.SmallHbar
