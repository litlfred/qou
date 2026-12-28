import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.Polynomial

/-!
# A polynomial that is smaller than its degree allows

One step of the chain in `CauchyHeine.lean`.

If `‖∑_{j<K} c_j tʲ‖ ≤ C tᴷ` for small `t > 0`, then every `c_j` is `0`.

Archimedean step: T1 coeff_eq_zero
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open Set Filter Topology

/-- **A polynomial of degree `< K` that is `O(tᴷ)` at `0⁺` is zero.** -/
theorem coeff_eq_zero {δ C : ℝ} (hδ : 0 < δ) (K : ℕ) : ∀ c : ℕ → ℂ,
    (∀ t ∈ Ioc 0 δ, ‖∑ j ∈ Finset.range K, c j * (t : ℂ) ^ j‖ ≤ C * t ^ K) →
      ∀ j < K, c j = 0 := by
  induction K with
  | zero => intro c _ j hj; exact absurd hj (Nat.not_lt_zero j)
  | succ K ih =>
    intro c hc
    have hc0 : c 0 = 0 := by
      have t1 : Tendsto (fun t : ℝ => ‖∑ j ∈ Finset.range (K + 1), c j * (t : ℂ) ^ j‖) (𝓝[>] 0)
          (𝓝 ‖∑ j ∈ Finset.range (K + 1), c j * ((0 : ℝ) : ℂ) ^ j‖) :=
        ((by fun_prop : Continuous fun t : ℝ => ‖∑ j ∈ Finset.range (K + 1), c j * (t : ℂ) ^ j‖).tendsto
          0).mono_left nhdsWithin_le_nhds
      have t2 : Tendsto (fun t : ℝ => C * t ^ (K + 1)) (𝓝[>] 0) (𝓝 (C * 0 ^ (K + 1))) :=
        ((by fun_prop : Continuous fun t : ℝ => C * t ^ (K + 1)).tendsto 0).mono_left
          nhdsWithin_le_nhds
      have h := le_of_tendsto_of_tendsto t1 t2 (by
        filter_upwards [Ioc_mem_nhdsGT hδ] with t ht using hc t ht)
      rw [zero_pow (Nat.succ_ne_zero K), mul_zero, Finset.sum_range_succ'] at h
      simpa using h
    have h1 := ih (fun j => c (j + 1)) (fun t ht => by
      have h := hc t ht
      rw [Finset.sum_range_succ', hc0, zero_mul, add_zero] at h
      have e : ∑ j ∈ Finset.range K, c (j + 1) * (t : ℂ) ^ (j + 1) =
          t * ∑ j ∈ Finset.range K, c (j + 1) * (t : ℂ) ^ j := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
      rw [e, norm_mul, norm_real, Real.norm_of_nonneg ht.1.le, pow_succ'] at h
      refine le_of_mul_le_mul_left (h.trans_eq ?_) ht.1
      ring)
    intro j hj
    rcases j with _ | j
    · exact hc0
    · exact h1 j (Nat.lt_of_succ_lt_succ hj)

end Complex.CauchyHeine
