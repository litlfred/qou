import QOU.Transcendental.MathlibExt.GrossKoblitz.CoeffBoundLeOne

/-!
# Gross–Koblitz formula: `norm_dworkSeries_le_sq`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_dworkSeries_le_sq
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

theorem norm_dworkSeries_le_sq (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {n : ℕ}
    (hn : 2 ≤ n) : ‖dworkSeries p ϖ n‖ ≤ ‖ϖ‖ ^ 2 := by
  have h1 := (norm_uniformizer_lt_one hϖ).le
  have h3 : 3 ≤ p := by have := hp.out.two_le; omega
  refine (norm_dworkSeries_le hp2 hϖ n).trans ?_
  rcases lt_or_ge n p with h | h
  · rw [Nat.mod_eq_of_lt h]
    exact (mul_le_of_le_one_right (by positivity) (coeffBound_le_one hp2 n)).trans
      (pow_le_pow_of_le_one (norm_nonneg _) h1 hn)
  · refine (mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) h1)).trans ?_
    refine (norm_gammaDiff_le hp2 _ (Nat.div_pos h hp.out.pos).ne').trans ?_
    rw [← norm_uniformizer_pow hϖ]
    exact pow_le_pow_of_le_one (norm_nonneg _) h1 (by omega)

end MoritaGamma
