import Mathlib.Analysis.Complex.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# The coefficients of an asymptotic series are unique

One step of the chain in `FurtherSingularities.lean`.

By induction: if the coefficients below `n` agree, the difference of the two bounds gives `|cₙ − dₙ| ≤ C t`.

Archimedean step: T3 coeff_unique
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- A function has at most one asymptotic series in `−t` as `t → 0+`. -/
theorem coeff_unique {f : ℝ → ℂ} {r : ℝ} (hr : 0 < r) {c d : ℕ → ℂ}
    (hc : ∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖f t - ∑ n ∈ Finset.range N, c n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N)
    (hd : ∀ N : ℕ, ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖f t - ∑ n ∈ Finset.range N, d n * (-(t : ℂ)) ^ n‖ ≤ C * t ^ N) :
    c = d := by
  refine funext fun n => ?_
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    obtain ⟨C, hC⟩ := hc (n + 1)
    obtain ⟨K, hK⟩ := hd (n + 1)
    have b : ∀ t ∈ Ioc 0 r, ‖c n - d n‖ ≤ (C + K) * t := fun t ht => by
      have t0 : 0 < t ^ n := pow_pos ht.1 n
      have h := (norm_sub_le _ _).trans (add_le_add (hK t ht) (hC t ht))
      have s : ∑ k ∈ Finset.range n, c k * (-(t : ℂ)) ^ k = ∑ k ∈ Finset.range n, d k * (-(t : ℂ)) ^ k :=
        Finset.sum_congr rfl fun k hk => by rw [ih k (Finset.mem_range.1 hk)]
      rw [Finset.sum_range_succ, Finset.sum_range_succ, s] at h
      have e : ∀ s : ℂ, f t - (s + d n * (-(t : ℂ)) ^ n) - (f t - (s + c n * (-(t : ℂ)) ^ n)) =
          (c n - d n) * (-(t : ℂ)) ^ n := fun s => by ring
      rw [e, norm_mul, norm_pow, norm_neg, norm_real, Real.norm_of_nonneg ht.1.le] at h
      refine le_of_mul_le_mul_right (h.trans_eq ?_) t0
      ring
    have lim : Tendsto (fun t : ℝ => (C + K) * t) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => (C + K) * t := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    have ev : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖c n - d n‖ ≤ (C + K) * t := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds hr)] with t h1 h2 using b t ⟨h1, h2⟩
    exact sub_eq_zero.1 (norm_le_zero_iff.1 (ge_of_tendsto lim ev))

end Complex.CauchyHeine
