import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.HasSumSq

/-!
# `EvenPeriodic.bound`

A step of `CosineTransform`.

Archimedean step: T2 EvenPeriodic.bound
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.bound (h : EvenPeriodic N g) : ∃ C : ℝ, 0 ≤ C ∧ ∀ n, ‖g n‖ ≤ C := by
  refine ⟨∑ m ∈ Finset.range N, ‖g m‖, by positivity, fun n => ?_⟩
  have hN : (0 : ℤ) < N := by exact_mod_cast h.pos
  have h0 := Int.emod_nonneg n hN.ne'
  have h1 := Int.emod_lt_of_pos n hN
  have e : g n = g ((n % N).toNat : ℤ) := by
    rw [Int.toNat_of_nonneg h0]
    conv_lhs => rw [← Int.emod_add_mul_ediv n N]
    exact h.per_mul _ _
  rw [e]
  exact Finset.single_le_sum (f := fun m : ℕ => ‖g m‖) (fun _ _ => norm_nonneg _)
    (Finset.mem_range.2 (by omega))

end MathlibExt.PartialTheta
