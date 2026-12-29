import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.HasDerivAtTpow
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SeriesKzM0
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 13 of 13: `kz_hasDerivAt`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 kz_hasDerivAt
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]
section KZ

/-- **The KZ solution normalised at `0`.** For any residues `A, B` and the normalised formal
solution `H` (unique under non-resonance, `QOU.KZ.FuchsianFormal.kz_formal_solutions`),
`G(t) = H(t) t^A` solves `G' = (A/t + B/(t−1)) G` on `(0, 1)`. -/
theorem kz_hasDerivAt (A B : R) (H : ℕ → R) (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 A B) H)
    {t : ℝ} (ht0 : 0 < t) (ht1 : t < 1) :
    HasDerivAt (fun u => series H u * tpow A u)
      ((t⁻¹ • A + (t - 1)⁻¹ • B) * (series H t * tpow A t)) t := by
  have h := hasDerivAt_solution (boundedOn_kzM0 A B) (boundedOn_kz_solution A B H h0 hH) hH
    ht0 ht1
  convert h using 1
  · rfl
  rw [series_kzM0 A B (by rw [abs_of_pos ht0]; exact ht1), ← smul_mul_assoc]
  congr 1
  have h1 : (1 - t) ≠ 0 := by linarith
  have h2 : (t - 1) ≠ 0 := by linarith
  rw [smul_sub, smul_smul, sub_eq_add_neg (t⁻¹ • A), ← neg_smul]
  congr 2
  field_simp
  ring

end KZ

end QOU.KZ.FuchsianAnalytic
