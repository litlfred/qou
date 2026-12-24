import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Periodic
import Mathlib.Analysis.Normed.Group.Basic

/-!
# Summatory functions of periodic functions

For a function on `ℕ` of period `N` with values in a seminormed group, the summatory function is
linear up to a bounded error, as soon as its value at `N` is `N` times some `κ`. No division is
used. Bean qou-pddf.
-/

set_option autoImplicit false

namespace SummatoryContinuation

variable {K : Type*} [SeminormedAddCommGroup K]

/-- The summatory function of a periodic function is linear up to a bounded error. -/
theorem exists_norm_sum_sub_nsmul_le {f : ℕ → K} {N : ℕ} (hN : 0 < N)
    (hf : Function.Periodic f N) {κ : K} (hκ : N • κ = ∑ k ∈ Finset.Icc 1 N, f k) :
    ∃ B : ℝ, ∀ n : ℕ, ‖∑ k ∈ Finset.Icc 1 n, f k - n • κ‖ ≤ B := by
  set S : ℕ → K := fun n => ∑ k ∈ Finset.Icc 1 n, f k
  have hstep : ∀ n, S (n + 1) = S n + f (n + 1) := fun n =>
    Finset.sum_Icc_succ_top (by omega) _
  have hT : ∀ n, S (n + N) = S n + S N := fun n => by
    induction n with
    | zero => simp [S]
    | succ n ih =>
      rw [show n + 1 + N = n + N + 1 by omega, hstep, ih, hstep,
        show n + N + 1 = n + 1 + N by omega, hf (n + 1)]; abel
  set φ : ℕ → K := fun n => S n - n • κ
  have hφ : Function.Periodic φ N := fun n => by
    simp only [φ, hT, add_nsmul, hκ]; abel
  refine ⟨∑ i ∈ Finset.range N, ‖φ i‖, fun n => ?_⟩
  change ‖φ n‖ ≤ _
  rw [← hφ.map_mod_nat n]
  exact Finset.single_le_sum (f := fun i => ‖φ i‖) (fun i _ => norm_nonneg _)
    (Finset.mem_range.2 (Nat.mod_lt _ hN))

end SummatoryContinuation
