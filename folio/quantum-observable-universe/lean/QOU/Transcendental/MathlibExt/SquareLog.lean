import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Topology.UnitInterval

/-!
# Continuous logarithms on a square

A continuous function without zeros on the unit square is the exponential of a continuous function.

Proof. Join a point `p` to the corner `0` by the points `(k / N) p`. By uniform continuity and
compactness the quotients of the values at consecutive points are at distance less than `1` from `1`,
for `N` large, so the sum of their principal logarithms is continuous in `p`.

Archimedean step: T3 `MathlibExt.SquareLog.exists_exp_eq`.
-/

namespace MathlibExt.SquareLog

open unitInterval

/-- **Continuous logarithms on the square.** -/
theorem exists_exp_eq {F : I × I → ℂ} (hF : Continuous F) (h0 : ∀ p, F p ≠ 0) :
    ∃ G : I × I → ℂ, Continuous G ∧ ∀ p, Complex.exp (G p) = F p := by
  obtain ⟨p₀, -, hp₀⟩ := isCompact_univ.exists_isMinOn (Set.univ_nonempty (α := I × I))
    hF.norm.continuousOn
  have hm : 0 < ‖F p₀‖ := norm_pos_iff.mpr (h0 p₀)
  let H : I × (I × I) → ℂ := fun q => F (q.1 * q.2.1, q.1 * q.2.2)
  have hmul : Continuous fun q : I × I => q.1 * q.2 := Continuous.subtype_mk
    ((continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)) _
  have hH : Continuous H := hF.comp
    ((hmul.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).prodMk
      (hmul.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))))
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hH) _ hm
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  let r : ℕ → I := fun k => Set.projIcc 0 1 zero_le_one ((k : ℝ) / (N + 1))
  have hr : ∀ k, dist (r (k + 1)) (r k) < δ := fun k => by
    refine lt_of_le_of_lt ?_ hN
    have h1 : dist (r (k + 1)) (r k) ≤ |((k + 1 : ℕ) : ℝ) / (N + 1) - (k : ℝ) / (N + 1)| :=
      Set.abs_projIcc_sub_projIcc zero_le_one
    refine h1.trans (le_of_eq ?_)
    rw [Nat.cast_add, Nat.cast_one, ← sub_div, add_sub_cancel_left, abs_of_pos (by positivity)]
  have hr0 : r 0 = 0 := by simp [r]
  have hr1 : r (N + 1) = 1 := by
    simp only [r, Nat.cast_add, Nat.cast_one]
    rw [div_self (by positivity)]; simp
  have hslit : ∀ k p, H (r (k + 1), p) / H (r k, p) ∈ Complex.slitPlane := fun k p => by
    have h1 : dist (H (r (k + 1), p)) (H (r k, p)) < ‖F p₀‖ := hd (by
      rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]; exact hr k)
    have h2 : ‖F p₀‖ ≤ ‖H (r k, p)‖ := hp₀ (Set.mem_univ _)
    have h3 : H (r (k + 1), p) / H (r k, p)
        = 1 + (H (r (k + 1), p) - H (r k, p)) / H (r k, p) := by
      rw [sub_div, div_self (h0 _)]; ring
    rw [h3]
    refine Complex.mem_slitPlane_of_norm_lt_one ?_
    rw [norm_div, div_lt_one (hm.trans_le h2), ← dist_eq_norm]
    exact h1.trans_le h2
  refine ⟨fun p => Complex.log (F (0, 0)) + ∑ k ∈ Finset.range (N + 1),
    Complex.log (H (r (k + 1), p) / H (r k, p)), ?_, fun p => ?_⟩
  · refine continuous_const.add (continuous_finset_sum _ fun k _ => ?_)
    refine Continuous.clog ?_ (hslit k)
    exact (hH.comp (continuous_const.prodMk continuous_id)).div
      (hH.comp (continuous_const.prodMk continuous_id)) fun p => h0 _
  · have key : ∀ n, Complex.exp (Complex.log (F (0, 0)) + ∑ k ∈ Finset.range n,
        Complex.log (H (r (k + 1), p) / H (r k, p))) = H (r n, p) := by
      intro n
      induction n with
      | zero =>
        rw [Finset.sum_range_zero, add_zero, Complex.exp_log (h0 _), hr0]
        simp [H]
      | succ n ih =>
        rw [Finset.sum_range_succ, ← add_assoc, Complex.exp_add, ih,
          Complex.exp_log (div_ne_zero (h0 _) (h0 _)), mul_div_cancel₀ _ (h0 _)]
    rw [key, hr1]
    simp [H]

end MathlibExt.SquareLog
