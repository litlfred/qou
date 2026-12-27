/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.SummableOfBounded

/-!
# Recentring a power series on the closed unit disc

Archimedean step: T3 `exists_recenter`

The double series `∑ c_k binom(k, j) v^j s^{k-j}` has terms that tend to zero, so it can be summed
in both orders.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

include p in
/-- Recentring a convergent power series on the closed unit disc. -/
theorem exists_recenter {c : ℕ → R} (hc : Tendsto c atTop (𝓝 0)) {s : R} (hs : ‖s‖ ≤ 1) :
    ∃ e : ℕ → R, Tendsto e atTop (𝓝 0) ∧ ∀ v x : R, ‖v‖ ≤ 1 →
      (HasSum (fun k => c k * (v + s) ^ k) x ↔ HasSum (fun j => e j * v ^ j) x) := by
  have hch (k j : ℕ) : ‖s ^ (k - j) * (k.choose j : R)‖ ≤ 1 :=
    norm_mul_le_one (norm_pow_le_one hs _) (norm_natCast_le (p := p) _)
  refine ⟨fun j => ∑' k, c k * (s ^ (k - j) * (k.choose j : R)), ?_, fun v x hv => ?_⟩
  · rw [Metric.tendsto_atTop] at hc ⊢
    intro ε hε
    obtain ⟨N, hN⟩ := hc (ε / 2) (half_pos hε)
    refine ⟨N, fun j hj => ?_⟩
    rw [dist_zero_right]
    refine lt_of_le_of_lt ?_ (half_lt_self hε)
    refine IsUltrametricDist.norm_tsum_le_of_forall_le_of_nonneg (half_pos hε).le fun k => ?_
    by_cases hkj : k < j
    · simp [Nat.choose_eq_zero_of_lt hkj, (half_pos hε).le]
    · have := hN k (hj.le.trans (not_lt.1 hkj))
      rw [dist_zero_right] at this
      exact (norm_mul_le_left (hch k j)).trans this.le
  · have hF : Summable fun q : ℕ × ℕ =>
        c q.1 * (s ^ (q.1 - q.2) * (q.1.choose q.2 : R)) * v ^ q.2 := by
      refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
      rw [Metric.tendsto_nhds]
      intro ε hε
      obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hc ε hε
      rw [eventually_cofinite]
      refine ((range N ×ˢ range N).finite_toSet).subset fun q hq => ?_
      rw [Set.mem_setOf_eq, dist_zero_right, not_lt] at hq
      have h1 : q.1 < N := by
        by_contra h
        have := hN q.1 (not_lt.1 h)
        rw [dist_zero_right] at this
        rw [mul_assoc] at hq
        exact absurd (hq.trans (norm_mul_le_left
          (norm_mul_le_one (hch _ _) (norm_pow_le_one hv _))))
          (not_le.2 this)
      have h2 : q.2 ≤ q.1 := by
        by_contra h
        rw [Nat.choose_eq_zero_of_lt (not_le.1 h)] at hq
        simp at hq
        exact absurd hq (not_le.2 hε)
      simp only [coe_product, coe_range, Set.mem_prod, Set.mem_Iio]
      exact ⟨h1, lt_of_le_of_lt h2 h1⟩
    have h1 : HasSum (fun k => c k * (v + s) ^ k)
        (∑' q : ℕ × ℕ, c q.1 * (s ^ (q.1 - q.2) * (q.1.choose q.2 : R)) * v ^ q.2) := by
      refine hF.hasSum.prod_fiberwise fun k => ?_
      have : c k * (v + s) ^ k =
          ∑ j ∈ range (k + 1), c k * (s ^ (k - j) * (k.choose j : R)) * v ^ j := by
        rw [add_pow, mul_sum]
        exact sum_congr rfl fun j _ => by ring
      rw [this]
      refine hasSum_sum_of_ne_finset_zero fun j hj => ?_
      rw [mem_range, not_lt] at hj
      rw [Nat.choose_eq_zero_of_lt (by omega)]; simp
    have h2 : HasSum (fun j => (∑' k, c k * (s ^ (k - j) * (k.choose j : R))) * v ^ j)
        (∑' q : ℕ × ℕ, c q.1 * (s ^ (q.1 - q.2) * (q.1.choose q.2 : R)) * v ^ q.2) := by
      have hsw := (Equiv.prodComm ℕ ℕ).hasSum_iff.2 hF.hasSum
      refine hsw.prod_fiberwise fun j => ?_
      exact (summable_of_bounded hc fun k => hch k j).hasSum.mul_right _
    exact ⟨fun h => h.unique h1 ▸ h2, fun h => h.unique h2 ▸ h1⟩

end MathlibExt.PadicPolylog
