import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.InfiniteSum.NatInt

/-!
# A power series with vanishing odd coefficients

Archimedean step: an absolutely convergent series without odd terms is summed over the even ones.
-/

namespace LatticeGreen

/-- A power series without odd terms is a power series in `z²`. -/
theorem tsum_even {m w : ℕ → ℂ} {z : ℂ} (h : Summable fun n => ‖m n * z ^ n‖) (h0 : ∀ n, m (2 * n) = w n)
    (h1 : ∀ n, m (2 * n + 1) = 0) :
    Summable (fun n => ‖w n * (z ^ 2) ^ n‖) ∧ ∑' n, m n * z ^ n = ∑' n, w n * (z ^ 2) ^ n := by
  have e (n : ℕ) : m (2 * n) * z ^ (2 * n) = w n * (z ^ 2) ^ n := by rw [h0, pow_mul]
  have o (n : ℕ) : m (2 * n + 1) * z ^ (2 * n + 1) = 0 := by rw [h1, zero_mul]
  have hi := h.comp_injective (i := fun n => 2 * n) fun a b hab => by simpa using hab
  simp only [Function.comp_def, e] at hi
  refine ⟨hi, ?_⟩
  have s := tsum_even_add_odd (f := fun n => m n * z ^ n) (by simpa only [e] using hi.of_norm)
    (by simp only [o]; exact summable_zero)
  simp only [e, o, tsum_zero, add_zero] at s
  exact s.symm

end LatticeGreen
