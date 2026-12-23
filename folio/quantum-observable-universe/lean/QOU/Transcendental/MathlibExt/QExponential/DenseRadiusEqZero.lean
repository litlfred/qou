/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfDiophantineAngle

/-!
# The `q`-exponential, step 24 of 28: `dense_radius_eq_zero`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 dense_radius_eq_zero
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

/-- **Liouville angles.** For some irrational `θ` the `q`-exponential at `q = e^{2 π i θ}` has radius
`0`; the set of these `θ` is dense. -/
theorem dense_radius_eq_zero :
    Dense {θ : ℝ | Irrational θ ∧ (FormalMultilinearSeries.ofScalars ℂ (coeff (ee θ))).radius = 0} := by
  let U : ℕ → Set ℝ := fun N => ⋃ n : ℕ, ⋃ _ : N + 1 ≤ n, ⋃ m : ℤ,
    {θ : ℝ | |n * θ - m| < (1 / ((N : ℝ) + 1)) ^ n}
  have hUo : ∀ N, IsOpen (U N) := fun N => isOpen_iUnion fun n => isOpen_iUnion fun _ => isOpen_iUnion fun m =>
    isOpen_Iio.preimage (by fun_prop : Continuous fun θ : ℝ => |(n : ℝ) * θ - m|)
  have hUd : ∀ N, Dense (U N) := fun N => by
    refine Rat.denseRange_cast.mono ?_
    rintro _ ⟨r, rfl⟩
    refine Set.mem_iUnion.mpr ⟨r.den * (N + 1), Set.mem_iUnion.mpr ⟨?_, Set.mem_iUnion.mpr
      ⟨r.num * (N + 1), ?_⟩⟩⟩
    · exact Nat.le_mul_of_pos_left _ r.den_pos
    · have h1 : ((r.den : ℝ)) * (r : ℝ) = r.num := by exact_mod_cast Rat.den_mul_eq_num r
      have h2 : ((r.den * (N + 1) : ℕ) : ℝ) * (r : ℝ) - ((r.num * (N + 1) : ℤ) : ℝ) = 0 := by
        push_cast
        linear_combination ((N : ℝ) + 1) * h1
      change |((r.den * (N + 1) : ℕ) : ℝ) * (r : ℝ) - ((r.num * (N + 1) : ℤ) : ℝ)| < _
      rw [h2, abs_zero]
      positivity
  have hd : Dense ((⋂ N, U N) ∩ {x : ℝ | Irrational x}) :=
    (dense_iInter_of_isOpen_nat hUo hUd).inter_of_Gδ (IsGδ.iInter_of_isOpen hUo) IsGδ.setOf_irrational
      dense_irrational
  refine hd.mono ?_
  rintro θ ⟨hθU, hθ⟩
  refine ⟨hθ, ?_⟩
  have hroot : ∀ n : ℕ, ee θ ^ (n + 1) ≠ 1 := fun n h => by
    have h1 := le_norm_one_sub_ee ((n + 1 : ℕ) * θ)
    rw [← ee_pow, h, sub_self, norm_zero] at h1
    have h2 : ((n + 1 : ℕ) : ℝ) * θ = (round (((n + 1 : ℕ) : ℝ) * θ) : ℤ) :=
      sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm (by linarith) (abs_nonneg _)))
    exact (hθ.natCast_mul n.succ_ne_zero).ne_int _ h2
  rw [radius_of_norm_eq_one (norm_ee θ) hroot, ENNReal.div_eq_zero_iff]
  left
  refine le_antisymm (ENNReal.le_of_forall_pos_le_add fun ε hε _ => ?_) (zero_le _)
  rw [zero_add]
  refine liminf_le_of_frequently_le' (frequently_atTop.mpr fun K => ?_)
  obtain ⟨N0, hN0⟩ := exists_nat_ge (2 * Real.pi / ε)
  obtain ⟨n, hn, m, hm⟩ : ∃ n : ℕ, max K N0 + 1 ≤ n ∧ ∃ m : ℤ,
      |n * θ - m| < (1 / (((max K N0 : ℕ) : ℝ) + 1)) ^ n := by
    simpa [U] using Set.mem_iInter.mp hθU (max K N0)
  have hn0 : n ≠ 0 := by omega
  refine ⟨n, by omega, ENNReal.coe_le_coe.mpr (NNReal.coe_le_coe.mp ?_)⟩
  rw [NNReal.coe_rpow, coe_nnnorm, ee_pow]
  set t : ℝ := 1 / (((max K N0 : ℕ) : ℝ) + 1) with ht
  have ht0 : 0 < t := by positivity
  have hp : (1 : ℝ) ≤ 2 * Real.pi := by linarith [Real.two_le_pi]
  have h1 : ‖1 - ee (n * θ)‖ ≤ (2 * Real.pi * t) ^ n := by
    refine (norm_one_sub_ee_le _ m).trans ?_
    rw [mul_pow]
    exact mul_le_mul (le_self_pow₀ hp hn0) hm.le (abs_nonneg _) (by positivity)
  refine (Real.rpow_le_rpow (norm_nonneg _) h1 (by positivity)).trans ?_
  rw [one_div, Real.pow_rpow_inv_natCast (by positivity) hn0, ht, mul_one_div,
    div_le_iff₀ (by positivity)]
  have hε' : (0 : ℝ) < ε := hε
  have h2 : 2 * Real.pi ≤ N0 * ε := (div_le_iff₀ hε').mp hN0
  have h3 : (N0 : ℝ) ≤ ((max K N0 : ℕ) : ℝ) := by exact_mod_cast le_max_right _ _
  nlinarith

end MathlibExt.QExponential
