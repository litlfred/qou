import QOU.Core.CutLimit
import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Summable

/-!
# The figure-eight sums are located by a rate

The partial sums of `G⁰_m(s)` and `G¹_m(s; e)` are within `C/(N+1)` of the sums, so the distance to the
sum converges to `0` as a located cut. No completeness enters beyond the existence of the two sums.

Archimedean step: T3 convergesTo_partialSum
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices QOU.Core.CutLimit

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **The partial sums converge as located cuts**, with a rate `C/(N+1)`. -/
theorem convergesTo_partialSum {A : Type*} [NormedCommRing A] [CompleteSpace A] (s : Aˣ)
    (hs : Tendsto (fun n : ℕ => (s : A) ^ n) atTop (𝓝 0)) (e : A) (m : ℤ) :
    ConvergesTo (fun N => ‖∑ n ∈ Finset.range N, term s m n - G0 s m‖) 0 ∧
      ConvergesTo (fun N => ‖∑ n ∈ Finset.range N, term s m n * (2 * (m : A) + e + 2 * harm s n) -
        G1 s e m‖) 0 := by
  have key : ∀ f : ℕ → A, (Summable fun n : ℕ => ((n : ℝ) + 1) * ‖f n‖) →
      ConvergesTo (fun N => ‖∑ n ∈ Finset.range N, f n - ∑' n, f n‖) (0 : ℝ) := by
    intro f hf
    have hf' : Summable fun n => ‖f n‖ := hf.of_nonneg_of_le (fun _ => norm_nonneg _) fun n =>
      le_mul_of_one_le_left (norm_nonneg _) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
    refine convergesTo_of_rate (C := ∑' n : ℕ, ((n : ℝ) + 1) * ‖f n‖) fun N => ?_
    have hN : (0 : ℝ) < (N : ℝ) + 1 := by positivity
    rw [sub_zero, abs_norm, ← hf'.of_norm.sum_add_tsum_nat_add N, sub_add_cancel_left, norm_neg,
      le_div_iff₀ hN]
    have hs1 : Summable fun n => ‖f (n + N)‖ := (summable_nat_add_iff N).2 hf'
    have hs2 : Summable fun n : ℕ => (((n + N : ℕ) : ℝ) + 1) * ‖f (n + N)‖ :=
      (summable_nat_add_iff (f := fun n : ℕ => ((n : ℝ) + 1) * ‖f n‖) N).2 hf
    calc ‖∑' n, f (n + N)‖ * ((N : ℝ) + 1)
        ≤ (∑' n, ‖f (n + N)‖) * ((N : ℝ) + 1) :=
          mul_le_mul_of_nonneg_right (norm_tsum_le_tsum_norm hs1) hN.le
      _ = ∑' n, ‖f (n + N)‖ * ((N : ℝ) + 1) := tsum_mul_right.symm
      _ ≤ ∑' n : ℕ, (((n + N : ℕ) : ℝ) + 1) * ‖f (n + N)‖ :=
          (hs1.mul_right _).tsum_le_tsum (fun n => by
            rw [mul_comm]
            refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
            push_cast
            linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]) hs2
      _ ≤ ∑' n : ℕ, ((n : ℝ) + 1) * ‖f n‖ := by
          rw [← hf.sum_add_tsum_nat_add N]
          exact le_add_of_nonneg_left (Finset.sum_nonneg fun n _ => by positivity)
  obtain ⟨h1, h2⟩ := summable_weighted_term s hs m
  refine ⟨key _ h1, key _ ?_⟩
  refine ((h1.mul_left ‖2 * (m : A) + e‖).add (h2.mul_left ‖(2 : A)‖)).of_nonneg_of_le
    (fun _ => by positivity) fun n => ?_
  rw [show term s m n * (2 * (m : A) + e + 2 * harm s n) =
    (2 * (m : A) + e) * term s m n + 2 * (term s m n * harm s n) by ring]
  refine (mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans
    (add_le_add (norm_mul_le _ _) (norm_mul_le _ _))) (by positivity)).trans (le_of_eq ?_)
  ring

end QOU.QCalculus.GGMFigureEightNumeric
