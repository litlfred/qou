import Mathlib.Analysis.Calculus.MeanValue

/-!
# The first-order Taylor remainder with the best constant

If `|S' x - S' q| ≤ L (x - q)` on `[q, q + δ]`, then `|S (q + δ) - S q - δ S' q| ≤ L δ²/2`, and `S x = L x²/2`
attains it (`QOU.Core.ExactJetRemainders.quadratic_remainder`).

Archimedean step: T3 Real.taylor_remainder_le_half (the mean-value inequality against a moving boundary).
-/

namespace Real

/-- **Sharp first-order remainder**: `L δ²/2`. -/
theorem taylor_remainder_le_half {q δ L : ℝ} {S S' : ℝ → ℝ} (hδ : 0 ≤ δ)
    (hd : ∀ x ∈ Set.Icc q (q + δ), HasDerivAt S (S' x) x)
    (hl : ∀ x ∈ Set.Icc q (q + δ), |S' x - S' q| ≤ L * (x - q)) :
    |S (q + δ) - S q - δ * S' q| ≤ L * δ ^ 2 / 2 := by
  have hf : ∀ x ∈ Set.Icc q (q + δ),
      HasDerivAt (fun x => S x - S q - (x - q) * S' q) (S' x - S' q) x := fun x hx => by
    simpa [Pi.sub_def] using ((hd x hx).sub_const (S q)).sub (((hasDerivAt_id x).sub_const q).mul_const (S' q))
  have hB : ∀ x, HasDerivAt (fun x => L * (x - q) ^ 2 / 2) (L * (x - q)) x := fun x => by
    have h := ((((hasDerivAt_id x).sub_const q).mul ((hasDerivAt_id x).sub_const q)).const_mul L).div_const 2
    convert h using 1
    · funext y; simp [sq]
    · simp; ring
  have key := image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (f := fun x => S x - S q - (x - q) * S' q) (f' := fun x => S' x - S' q)
    (fun x hx => (hf x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hf x (Set.Ico_subset_Icc_self hx)).hasDerivWithinAt)
    (by simp) hB (fun x hx => hl x (Set.Ico_subset_Icc_self hx))
    (Set.right_mem_Icc.2 (by linarith : q ≤ q + δ))
  simpa using key

end Real
