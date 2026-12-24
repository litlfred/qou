import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.TendstoMMulWpRefT

/-!
# `DilogPartBWP1Refutation`, step 14 of 24: `tendsto_A`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 tendsto_A
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- **(A)** `m·(q_m − 1) → L`.  Squeeze `m·t_m ≤ m·(q_m−1) ≤ m·t_m·q_m` from
    `t ≤ eᵗ − 1 ≤ t·eᵗ` (both from `Real.add_one_le_exp`), both ends `→ L`. -/
theorem tendsto_A (hx0 : 0 < x) (hx1 : x < 1) :
    Tendsto (fun m : ℕ => (m : ℝ) * (qSeq x m - 1)) atTop (𝓝 (wpRefL x)) := by
  have hlow := tendsto_m_mul_wpRefT hx0
  have hupp : Tendsto (fun m : ℕ => (m : ℝ) * wpRefT x m * qSeq x m) atTop (𝓝 (wpRefL x)) := by
    have h := hlow.mul (tendsto_qSeq_one hx0)
    rwa [mul_one] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hupp ?_ ?_
  · refine Filter.Eventually.of_forall (fun m => ?_)
    have hle : wpRefT x m ≤ qSeq x m - 1 := by
      have := Real.add_one_le_exp (wpRefT x m); unfold qSeq; linarith
    exact mul_le_mul_of_nonneg_left hle (Nat.cast_nonneg m)
  · refine Filter.Eventually.of_forall (fun m => ?_)
    have hle : qSeq x m - 1 ≤ wpRefT x m * qSeq x m := by
      have hpos := Real.exp_pos (wpRefT x m)
      have h := Real.add_one_le_exp (-(wpRefT x m))
      have hchain : Real.exp (wpRefT x m) * (1 - wpRefT x m)
          ≤ Real.exp (wpRefT x m) * Real.exp (-(wpRefT x m)) :=
        mul_le_mul_of_nonneg_left (by linarith) hpos.le
      rw [← Real.exp_add, add_neg_cancel, Real.exp_zero] at hchain
      unfold qSeq; nlinarith [hpos]
    calc (m : ℝ) * (qSeq x m - 1) ≤ (m : ℝ) * (wpRefT x m * qSeq x m) :=
          mul_le_mul_of_nonneg_left hle (Nat.cast_nonneg m)
      _ = (m : ℝ) * wpRefT x m * qSeq x m := by ring

end QOU.Archimedean
