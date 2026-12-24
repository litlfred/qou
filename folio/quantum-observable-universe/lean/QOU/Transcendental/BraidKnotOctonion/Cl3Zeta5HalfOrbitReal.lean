import QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
import QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.Cl3OrbitSumReal

/-!
# Cl₃(2π/5) + Cl₃(4π/5) = −(12/25)·ζ(3) for the real series

`prop:cl3-zeta5-orbit-sum-identity`, with `Cl₃(θ) = ∑_{m ≥ 1} cos(mθ)/m³` and
`ζ(3) = ∑_{m ≥ 1} 1/m³` as real series. The full orbit `k = 1, …, 4` sums to `−(24/25)·ζ(3)`
(`cl3_orbit_sum_real` at `N = 5`); the reflection `cos(2π(5 − k)m/5) = cos(2πkm/5)` pairs
`k = 4` with `k = 1` and `k = 3` with `k = 2`, so the half orbit is half of it.  The statement is
written without a fraction.

Archimedean step: T2 cl3_zeta5_half_orbit   integer-index tower summed at a point
-/

namespace QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal

open QOU.BraidKnot.CyclotomicCl3OrbitSum

/-- **The `N = 5` half orbit.**  `25·(Cl₃(2π/5) + Cl₃(4π/5)) = −12·ζ(3)`. -/
theorem cl3_zeta5_half_orbit :
    25 * ((∑' m : ℕ, Real.cos (2 * Real.pi * ((1 : ℕ) : ℝ) * m / (5 : ℕ)) / (m : ℝ) ^ 3)
        + ∑' m : ℕ, Real.cos (2 * Real.pi * ((2 : ℕ) : ℝ) * m / (5 : ℕ)) / (m : ℝ) ^ 3)
      = -12 * ∑' m : ℕ, 1 / (m : ℝ) ^ 3 := by
  -- reflection `k ↦ 5 − k` inside the orbit
  have reflect : ∀ k : ℕ, k ≤ 5 →
      ∑' m : ℕ, Real.cos (2 * Real.pi * ((5 - k : ℕ) : ℝ) * m / (5 : ℕ)) / (m : ℝ) ^ 3
        = ∑' m : ℕ, Real.cos (2 * Real.pi * (k : ℝ) * m / (5 : ℕ)) / (m : ℝ) ^ 3 := by
    intro k hk
    congr 1
    funext m
    have harg : 2 * Real.pi * ((5 - k : ℕ) : ℝ) * m / (5 : ℕ)
        = (m : ℕ) * (2 * Real.pi) - 2 * Real.pi * (k : ℝ) * m / (5 : ℕ) := by
      rw [Nat.cast_sub hk]
      field_simp
    rw [harg, Real.cos_nat_mul_two_pi_sub]
  have h := cl3_orbit_sum_real 5 (by norm_num)
  have h4 := reflect 1 (by norm_num)
  have h3 := reflect 2 (by norm_num)
  norm_num only at h4 h3
  rw [show Finset.Ico 1 5 = ({1, 2, 3, 4} : Finset ℕ) from by decide] at h
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton] at h
  rw [cl3OrbitSumPredicted, Ring.inverse_eq_inv'] at h
  push_cast at h h4 h3 ⊢
  rw [h4, h3] at h
  norm_num at h ⊢
  linarith

end QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal
