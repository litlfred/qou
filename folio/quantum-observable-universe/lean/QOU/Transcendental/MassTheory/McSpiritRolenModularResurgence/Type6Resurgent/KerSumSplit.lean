import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.SummableDdPow

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `kerSum_split`

A step of `Type6Resurgent`.

Archimedean step: T2 kerSum_split
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The Borel transform on a ray: a partial sum of its series and a remainder. -/
theorem kerSum_split {N : ℕ} (hN : 1 ≤ N) {θ : ℝ} (hθ : Real.cos θ ≠ 0) (t : ℝ) :
    kerSum dd aa (dk 1) (t * exp (θ * I)) =
      (∑ n ∈ Finset.range N, cc n * (t * exp (θ * I)) ^ n) +
        kerSum dd aa (dk N) (t * exp (θ * I)) := by
  set u : ℂ := t * exp (θ * I) with hu
  have h1 : ∀ m : ℕ, dd m / (aa * m) * dk 1 (u / (aa * m)) =
      (∑ n ∈ Finset.range N, kk n * u ^ n * (dd m / (aa * m) ^ (n + 1))) +
        dd m / (aa * m) * dk N (u / (aa * m)) := fun m => by
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · simp [dd]
    have h0 : aa * (m : ℂ) ≠ 0 := mul_ne_zero aa_ne (by exact_mod_cast hm.ne')
    obtain ⟨h2, h3⟩ := ray_ne_pole hθ t m hm
    have h4 : dk 1 (u / (aa * m)) =
        (∑ n ∈ Finset.range N, kk n * (u / (aa * m)) ^ n) + dk N (u / (aa * m)) :=
      MathlibExt.OddGeometricKernel.sum_add_remainder
        (mul_inv_cancel₀ fun h => h2 (by
          rwa [sub_eq_zero, eq_comm, div_eq_one_iff_eq h0] at h))
        (mul_inv_cancel₀ fun h => h3 (by
          have h5 : u / (aa * m) = -1 := by linear_combination h
          rw [div_eq_iff h0] at h5; rw [← hu, h5]; ring)) N
    rw [h4, mul_add, Finset.mul_sum]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [div_pow, pow_succ]; field_simp
  have h2 : ∀ n ∈ Finset.range N, Summable fun m : ℕ =>
      kk n * u ^ n * (dd m / (aa * m) ^ (n + 1)) := fun n _ => by
    rcases Nat.eq_zero_or_pos n with rfl | h0
    · simpa [kk] using summable_zero
    · exact (summable_dd_pow h0).mul_left _
  have h3 : Summable fun m : ℕ => dd m / (aa * m) * dk N (u / (aa * m)) :=
    summable_kerSum (by simp [dd]) aa_ne (fun x hx => dk_small N hx) (summable_pow_mono hN hdd) u
  rw [kerSum, tsum_congr h1, (summable_sum h2).tsum_add h3, Summable.tsum_finsetSum h2, kerSum]
  congr 1
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [tsum_mul_left, cc_eq]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
