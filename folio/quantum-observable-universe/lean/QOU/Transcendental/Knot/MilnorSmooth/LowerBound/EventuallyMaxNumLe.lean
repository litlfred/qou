import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.FiniteMaxSet
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.SignNearMax
import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.Cnt

/-!
# Milnor's lower bound for smooth closed curves: `eventually_maxNum_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `eventually_maxNum_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Count

variable {v : ℝ → V} {u : V}

/-- **A fine sample sees every maximum.** -/
lemma eventually_maxNum_le (hv : ContDiff ℝ 1 v) (hu : Morse v u)
    (hq : ∀ q : ℚ, ⟪u, v q⟫ ≠ 0) : ∀ᶠ n : ℕ in atTop, maxNum v u ≤ cnt v n u := by
  have hfin := finite_maxSet hv hu
  have hsmall : ∀ δ > (0 : ℝ), ∀ᶠ n : ℕ in atTop, 0 < (n : ℝ) ∧ 1 / (n : ℝ) < δ := by
    intro δ hδ
    filter_upwards [eventually_gt_atTop 0, tendsto_one_div_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hδ)] with n h1 h2
    exact ⟨by exact_mod_cast h1, h2⟩
  have h1 : ∀ᶠ n : ℕ in atTop, ∀ t ∈ maxSet v u, 0 < (n : ℝ) ∧ ⌊t * n⌋₊ < n ∧
      u ∈ lune (v ((⌊t * n⌋₊ : ℝ) / n)) (v (((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n)) := by
    rw [eventually_all_finite hfin]
    intro t ht
    obtain ⟨δ, hδ, hb, ha⟩ := sign_near_max hv ht.2.1 ht.2.2
    filter_upwards [hsmall δ hδ] with n hn
    obtain ⟨hn0, hn1⟩ := hn
    have a1 := Nat.floor_le (mul_nonneg ht.1.1 hn0.le)
    have a2 := Nat.lt_floor_add_one (t * n)
    have e1 : (⌊t * n⌋₊ : ℝ) / n ≤ t := by rw [div_le_iff₀ hn0]; exact a1
    have e2 : t < ((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n := by rw [lt_div_iff₀ hn0]; push_cast; exact a2
    have e3 : ((⌊t * n⌋₊ + 1 : ℕ) : ℝ) / n = (⌊t * n⌋₊ : ℝ) / n + 1 / n := by push_cast; ring
    have e4 : (⌊t * n⌋₊ : ℝ) / n ≠ t := fun h => by
      refine hq ((⌊t * n⌋₊ : ℚ) / n) ?_
      push_cast; rw [h]; exact ht.2.1
    refine ⟨hn0, ?_, hb _ (by linarith) (lt_of_le_of_ne e1 e4), ha _ e2 (by linarith)⟩
    rw [Nat.floor_lt (mul_nonneg ht.1.1 hn0.le)]
    nlinarith [ht.1.2]
  have h2 : ∀ᶠ n : ℕ in atTop, ∀ t ∈ maxSet v u, ∀ t' ∈ maxSet v u, t < t' →
      ⌊t * n⌋₊ ≠ ⌊t' * n⌋₊ := by
    rw [eventually_all_finite hfin]
    intro t ht
    rw [eventually_all_finite hfin]
    intro t' ht'
    by_cases htt : t < t'
    · filter_upwards [hsmall (t' - t) (by linarith)] with n hn _ he
      obtain ⟨hn0, hn1⟩ := hn
      rw [div_lt_iff₀ hn0] at hn1
      have a1 := Nat.floor_le (mul_nonneg ht.1.1 hn0.le)
      have a2 := Nat.lt_floor_add_one (t' * n)
      rw [← he] at a2
      nlinarith
    · exact Eventually.of_forall fun _ h => absurd h htt
  filter_upwards [h1, h2] with n h1 h2
  rw [maxNum, cnt, ← Set.ncard_coe_finset]
  refine Set.ncard_le_ncard_of_injOn (fun t => ⌊t * n⌋₊) (fun t ht => ?_) (fun t ht t' ht' h => ?_)
    (Finset.finite_toSet _)
  · have := h1 t ht
    exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_range.2 this.2.1, this.2.2⟩)
  · rcases lt_trichotomy t t' with h3 | h3 | h3
    · exact absurd h (h2 t ht t' ht' h3)
    · exact h3
    · exact absurd h.symm (h2 t' ht' t ht h3)

end Count

end QOU.Transcendental.Knot.MilnorSmooth
