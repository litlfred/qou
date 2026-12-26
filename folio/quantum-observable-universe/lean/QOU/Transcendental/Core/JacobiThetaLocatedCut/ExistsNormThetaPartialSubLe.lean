import QOU.Transcendental.Core.JacobiThetaLocatedCut.ExistsNegSideLe
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.QPochhammerTheta

/-!
# `JacobiThetaLocatedCut`, step 4 of 7: `exists_norm_thetaPartial_sub_le`

Split from `QOU.Transcendental.Core.JacobiThetaLocatedCut` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_norm_thetaPartial_sub_le
-/

namespace QOU.Transcendental.JacobiThetaLocatedCut
open QOU.Core.LawvereCut QOU.Core.CutLimit MathlibExt.QPochhammerTheta
variable {t q : ℂ}

/-- The symmetric partial sum `S_n = ∑_{k<n} (term k + term (−k−1))`. -/
noncomputable def thetaPartial (t q : ℂ) (n : ℕ) : ℂ :=
  ∑ k ∈ Finset.range n,
    (jacobiThetaTerm t q (k : ℤ) + jacobiThetaTerm t q (-(k : ℤ) - 1))

/-- **The rate.** Past an explicit index `K`,
`‖S_n − θ(t; q)‖ ≤ 2 ‖q‖^{n−K} / (1 − ‖q‖)`. -/
theorem exists_norm_thetaPartial_sub_le (ht : t ≠ 0) (hq0 : q ≠ 0) (hq : ‖q‖ < 1) :
    ∃ K : ℕ, ∀ n : ℕ, K ≤ n →
      ‖thetaPartial t q n - jacobiTheta t q‖ ≤ 2 * (‖q‖ ^ (n - K) / (1 - ‖q‖)) := by
  obtain ⟨K₁, h₁⟩ := exists_pos_side_le ht hq0 hq
  obtain ⟨K₂, h₂⟩ := exists_neg_side_le ht hq0 hq
  have hr0 : 0 ≤ ‖q‖ := norm_nonneg _
  set a : ℕ → ℂ := fun k => jacobiThetaTerm t q (k : ℤ)
  set b : ℕ → ℂ := fun k => jacobiThetaTerm t q (-(k : ℤ) - 1)
  have ha : ∀ m, ‖a (m + (K₁ + K₂))‖ ≤ ‖q‖ ^ m := fun m => by
    have := h₁ (m + K₂)
    rw [show m + K₂ + K₁ = m + (K₁ + K₂) by omega] at this
    exact this.trans (pow_le_pow_of_le_one hr0 hq.le (by omega))
  have hb : ∀ m, ‖b (m + (K₁ + K₂))‖ ≤ ‖q‖ ^ m := fun m => by
    have := h₂ (m + K₁)
    rw [show m + K₁ + K₂ = m + (K₁ + K₂) by omega] at this
    exact this.trans (pow_le_pow_of_le_one hr0 hq.le (by omega))
  have hsum : Summable (jacobiThetaTerm t q) := jacobiThetaTerm_summable ht hq0 hq
  have hsplit : jacobiTheta t q = (∑' k, a k) + ∑' k, b k := by
    rw [jacobiTheta, tsum_of_nat_of_neg_add_one
      (hsum.comp_injective Nat.cast_injective)
      (hsum.comp_injective fun x y h => by simpa using h)]
    congr 1
    refine tsum_congr fun k => ?_
    simp only [b]
    congr 1
    ring
  refine ⟨K₁ + K₂, fun n hn => ?_⟩
  have hpart : thetaPartial t q n
      = (∑ k ∈ Finset.range n, a k) + ∑ k ∈ Finset.range n, b k := Finset.sum_add_distrib
  rw [hpart, hsplit, add_sub_add_comm, two_mul]
  exact (norm_add_le _ _).trans (add_le_add
    (norm_partial_sub_tsum_le hr0 hq ha hn) (norm_partial_sub_tsum_le hr0 hq hb hn))
end QOU.Transcendental.JacobiThetaLocatedCut
