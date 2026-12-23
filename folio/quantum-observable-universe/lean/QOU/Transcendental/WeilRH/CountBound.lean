import QOU.Transcendental.WeilRH.PowerSums

/-!
# The Riemann hypothesis from two-sided point-count bounds

If `N_r = q ^ r + 1 - Σ αᵢ ^ r` and `|N_{2r} - q ^ {2r} - 1| ≤ C q ^ r` for all large `r`, then
every `|αᵢ| ^ 2 ≤ q`: the power sums of `βᵢ = αᵢ ^ 2 / q` stay bounded.
-/

set_option autoImplicit false

namespace RiemannRoch

theorem normSq_le_of_count_bound {ι : Type*} [Fintype ι] (q : ℕ) (hq : 0 < q) (α : ι → ℂ)
    (Nc : ℕ → ℤ) (hN : ∀ r, 1 ≤ r → (Nc r : ℂ) = (q : ℂ) ^ r + 1 - ∑ i, α i ^ r)
    (C : ℝ) (r₀ : ℕ) (hb : ∀ r, r₀ ≤ r → |(Nc (2 * r) : ℝ) - (q : ℝ) ^ (2 * r) - 1| ≤ C * q ^ r)
    (i : ι) : ‖α i‖ ^ 2 ≤ q := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hqC : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have key := norm_le_one_of_powerSum_bdd (fun i => α i ^ 2 / q) C (max r₀ 1) (fun r hr => by
    have hr1 : 1 ≤ 2 * r := by omega
    have e := hN (2 * r) hr1
    have hsum : ∑ i, (α i ^ 2 / (q : ℂ)) ^ r = ((q : ℂ) ^ (2 * r) + 1 - Nc (2 * r)) / q ^ r := by
      rw [e]; ring_nf
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    rw [hsum, norm_div, norm_pow, Complex.norm_natCast]
    rw [div_le_iff₀ (by positivity)]
    have h2 := hb r (le_of_max_le_left hr)
    have : ‖(q : ℂ) ^ (2 * r) + 1 - (Nc (2 * r) : ℂ)‖ =
        |(Nc (2 * r) : ℝ) - (q : ℝ) ^ (2 * r) - 1| := by
      rw [show (q : ℂ) ^ (2 * r) + 1 - (Nc (2 * r) : ℂ) =
          (((q : ℝ) ^ (2 * r) + 1 - (Nc (2 * r) : ℝ) : ℝ) : ℂ) by push_cast; ring,
        Complex.norm_real, Real.norm_eq_abs, abs_sub_comm]
      congr 1; ring
    rw [this]; exact h2) i
  rw [norm_div, norm_pow, Complex.norm_natCast, div_le_one hq0] at key
  exact key

end RiemannRoch
