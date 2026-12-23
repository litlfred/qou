import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.NormUnitT
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.NormUnitTSubLe
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.AngleLeOfUnit
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.AngleUnitT

/-!
# Milnor's lower bound for smooth closed curves: `angle_sum_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `angle_sum_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Sums

variable [FiniteDimensional ℝ V] {v : ℝ → V} (hv : ContDiff ℝ 1 v) (hv0 : ∀ t, v t ≠ 0)

include hv hv0 in
/-- **The turning angles of the sampled tangents** add up to at most the total curvature, up to an
error of order `1/n²`. -/
lemma angle_sum_le : ∃ L : ℝ, ∀ n : ℕ, 0 < n →
    ∑ i ∈ Finset.range n, angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      ≤ curv v * (1 + (L / n) ^ 2) := by
  have hT := contDiff_unitT hv hv0
  have hTc : Continuous fun t => ‖deriv (unitT v) t‖ := (hT.continuous_deriv le_rfl).norm
  obtain ⟨L, hL⟩ := isCompact_Icc.bddAbove_image (hTc.continuousOn (s := Icc (0 : ℝ) 1))
  refine ⟨L, fun n hn => ?_⟩
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hL0 : 0 ≤ L := (norm_nonneg _).trans (hL ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩)
  let I : ℕ → ℝ := fun i => ∫ t in ((i : ℝ) / n)..(((i + 1 : ℕ) : ℝ) / n), ‖deriv (unitT v) t‖
  have hle : ∀ i : ℕ, (i : ℝ) / n ≤ ((i + 1 : ℕ) : ℝ) / n := fun i => by
    rw [div_le_div_iff_of_pos_right hn0]; push_cast; linarith
  have hI0 : ∀ i, 0 ≤ I i := fun i =>
    intervalIntegral.integral_nonneg (hle i) fun _ _ => norm_nonneg _
  have hIL : ∀ i ∈ Finset.range n, I i ≤ L / n := by
    intro i hi
    have hi' : ((i + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast Finset.mem_range.1 hi
    have h1 : I i ≤ ∫ _ in ((i : ℝ) / n)..(((i + 1 : ℕ) : ℝ) / n), L :=
      intervalIntegral.integral_mono_on (hle i) (hTc.intervalIntegrable _ _)
        (continuous_const.intervalIntegrable _ _) fun t ht => hL ⟨t, ⟨le_trans (by positivity) ht.1,
          ht.2.trans (by rw [div_le_one hn0]; exact hi')⟩, rfl⟩
    rw [intervalIntegral.integral_const, smul_eq_mul] at h1
    refine h1.trans (le_of_eq ?_)
    push_cast; field_simp; ring
  have hsum : ∑ i ∈ Finset.range n, I i = curv v := by
    have := intervalIntegral.sum_integral_adjacent_intervals (μ := volume) (n := n)
      (f := fun t => ‖deriv (unitT v) t‖) (a := fun i : ℕ => (i : ℝ) / n)
      (fun i _ => hTc.intervalIntegrable _ _)
    simp only [I]
    refine this.trans ?_
    simp only [curv, div_self hn0.ne', Nat.cast_zero, zero_div]
  calc ∑ i ∈ Finset.range n, angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      ≤ ∑ i ∈ Finset.range n, I i * (1 + (L / n) ^ 2) := by
        refine Finset.sum_le_sum fun i hi => ?_
        rw [angle_unitT hv0]
        refine (angle_le_of_unit (norm_unitT hv0 _) (norm_unitT hv0 _)).trans ?_
        have h1 : ‖unitT v ((i : ℝ) / n) - unitT v (((i + 1 : ℕ) : ℝ) / n)‖ ≤ I i := by
          rw [norm_sub_rev]; exact norm_unitT_sub_le hv hv0 (hle i)
        have h2 := hIL i hi
        have h3 : (I i) ^ 2 ≤ (L / n) ^ 2 := pow_le_pow_left₀ (hI0 i) h2 2
        calc _ ≤ I i + I i ^ 3 := add_le_add h1 (pow_le_pow_left₀ (norm_nonneg _) h1 3)
          _ = I i * (1 + I i ^ 2) := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) (hI0 i)
    _ = _ := by rw [← Finset.sum_mul, hsum]

end Sums

end QOU.Transcendental.Knot.MilnorSmooth
