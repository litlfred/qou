import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Cnt

/-!
# Milnor's lower bound for smooth closed curves: `lintegral_cnt`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `lintegral_cnt`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Bound

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

lemma lintegral_cnt {v : ℝ → V} (hv0 : ∀ t, v t ≠ 0) (n : ℕ) :
    ∫⁻ u in (ball1 : Set V), (cnt v n u : ENNReal)
      = ENNReal.ofReal ((∑ i ∈ Finset.range n,
          angle (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))) / (2 * Real.pi)
            * (volume (ball1 : Set V)).toReal) := by
  have hmeas : ∀ x y : V, MeasurableSet (lune x y) := fun x y => (isOpen_lune x y).measurableSet
  have h1 : ∀ u, (cnt v n u : ENNReal) = ∑ i ∈ Finset.range n,
      (lune (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))).indicator (1 : V → ENNReal) u := by
    intro u
    simp only [cnt, Set.indicator_apply, Pi.one_apply]
    rw [Finset.sum_boole]
  simp only [h1]
  rw [lintegral_finset_sum _ fun i _ => measurable_one.indicator (hmeas _ _), Finset.sum_div,
    Finset.sum_mul, ENNReal.ofReal_sum_of_nonneg fun i _ => by
      have := angle_nonneg (v ((i : ℝ) / n)) (v (((i + 1 : ℕ) : ℝ) / n))
      have := Real.pi_pos
      positivity]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [lintegral_indicator_one (hmeas _ _), Measure.restrict_apply (hmeas _ _), Set.inter_comm,
    ← luneVol_eq (hv0 _) (hv0 _), luneVol, ENNReal.ofReal_toReal]
  exact ((measure_mono Set.inter_subset_left).trans_lt volume_ball1_lt_top).ne

end Bound

end QOU.Transcendental.Knot.MilnorSmooth
