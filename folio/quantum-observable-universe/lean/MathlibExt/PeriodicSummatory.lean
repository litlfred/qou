import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Nat.Periodic
import Mathlib.Analysis.Normed.Field.Basic

/-!
# Summatory functions of periodic functions

For a periodic function on `ℕ` with values in a normed field of characteristic zero, the summatory
function is linear up to a bounded error. Bean qou-pddf.
-/

set_option autoImplicit false

namespace SummatoryContinuation

variable {K : Type*} [NormedField K] [CharZero K]

/-- The summatory function of a periodic function is linear up to a bounded error. -/
theorem exists_sum_sub_linear_le {f : ℕ → K} {N : ℕ} (hN : 0 < N) (hf : Function.Periodic f N) :
    ∃ (κ : K) (B : ℝ), ∀ n : ℕ, ‖∑ k ∈ Finset.Icc 1 n, f k - κ * n‖ ≤ B := by
  set S : ℕ → K := fun n => ∑ k ∈ Finset.Icc 1 n, f k
  have hstep : ∀ n, S (n + 1) = S n + f (n + 1) := fun n =>
    Finset.sum_Icc_succ_top (by omega) _
  have hT : ∀ n, S (n + N) = S n + S N := fun n => by
    induction n with
    | zero => simp [S]
    | succ n ih =>
      rw [show n + 1 + N = n + N + 1 by ring, hstep, ih, hstep,
        show n + N + 1 = n + 1 + N by ring, hf (n + 1)]; ring
  have hNC : (N : K) ≠ 0 := by exact_mod_cast hN.ne'
  set φ : ℕ → K := fun n => S n - S N / N * n
  have hφ : Function.Periodic φ N := fun n => by
    simp only [φ, hT]; push_cast; field_simp; ring
  refine ⟨S N / N, ∑ i ∈ Finset.range N, ‖φ i‖, fun n => ?_⟩
  change ‖φ n‖ ≤ _
  rw [← hφ.map_mod_nat n]
  exact Finset.single_le_sum (f := fun i => ‖φ i‖) (fun i _ => norm_nonneg _)
    (Finset.mem_range.2 (Nat.mod_lt _ hN))

end SummatoryContinuation
