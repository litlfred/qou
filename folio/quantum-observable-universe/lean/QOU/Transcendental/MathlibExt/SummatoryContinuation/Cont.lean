import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.Analysis.MellinTransform

/-!
# Continuing a Dirichlet series by its summatory function

If `∑_{k ≤ n} f(k) = O(n^r)`, then `s ∫ (∑_{k ≤ t} f(k)) t^{-s-1} dt` is holomorphic on
`Re s > r`.

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 differentiableAt_cont
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- The continuation of a Dirichlet series given by its summatory function. -/
noncomputable def cont (f : ℕ → ℂ) (s : ℂ) : ℂ :=
  s * mellin (fun t : ℝ => ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k) (-s)

/-- The continuation is holomorphic on `Re s > r` when the summatory function is `O(n^r)`. -/
theorem differentiableAt_cont {f : ℕ → ℂ} {r : ℝ}
    (hO : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, f k) =O[atTop] fun n : ℕ => (n : ℝ) ^ r)
    (hr : 0 ≤ r) {s : ℂ} (hs : r < s.re) : DifferentiableAt ℂ (cont f) s := by
  suffices h : DifferentiableAt ℂ
      (mellin fun t : ℝ => ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k) (-s) from
    differentiableAt_id.mul (h.comp s (differentiable_neg s))
  refine mellin_differentiableAt_of_isBigO_rpow (a := -r) (b := -s.re - 1) ?_ ?_ (by simpa) ?_
    (by simp)
  · have := locallyIntegrableOn_mul_sum_Icc f (m := 1) (a := 0) le_rfl (g := fun _ => (1 : ℂ))
      (locallyIntegrableOn_const _)
    simpa using this.mono_set Ioi_subset_Ici_self
  · simp only [neg_neg]
    refine (hO.comp_tendsto (tendsto_nat_floor_atTop (α := ℝ))).trans ?_
    refine IsBigO.of_bound 1 ?_
    filter_upwards [eventually_ge_atTop 0] with t ht
    simp only [Function.comp, one_mul]
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity)]
    exact Real.rpow_le_rpow (by positivity) (Nat.floor_le ht) hr
  · refine IsBigO.of_bound 0 ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds one_pos)] with t ht
    simp [Nat.floor_eq_zero.2 (show t < 1 from ht)]

end SummatoryContinuation
