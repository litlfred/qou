import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.IsContinuedDd

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `isModularResurgent_type6`

A step of `Type6Resurgent`.

Archimedean step: T2 isModularResurgent_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **The series is modular resurgent**: simple poles at `2πi m`, `m ≠ 0`, with Stokes constants
proportional to the number of divisors of `|m|`. -/
theorem isModularResurgent_type6 : IsModularResurgent type6Series := by
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hK : 2 * π * I * (4 * I / π) ≠ 0 := by simp [hpi]
  set S : ℤ → ℂ := fun m => 2 * π * I * (4 * I / π) * dd m.natAbs with hS
  refine ⟨hasGerm_type6.isGevrey1, 1, aa, S, _, fun n h => ?_, aa_ne, ⟨1, one_ne_zero, ?_⟩,
    hasGerm_type6, fun u hu => analyticAt_const.mul (analyticAt_kerSum_type6 fun m hm => ⟨?_, ?_⟩),
    fun m hm => ?_, ?_, ?_⟩
  · have h1 := congrArg re h
    simp at h1; linarith [n.cast_nonneg (α := ℝ)]
  · simp only [hS]; exact mul_ne_zero hK (by simp [dd])
  · simpa using hu m (by exact_mod_cast hm.ne')
  · simpa using hu (-m) (by simpa using hm.ne')
  · -- the pole at `2πi m`
    obtain ⟨k, hk⟩ : ∃ k, k = m.natAbs := ⟨_, rfl⟩
    have hk0 : 0 < k := by rw [hk]; exact Int.natAbs_pos.2 hm
    have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk0.ne'
    have hρ : aa * (k : ℂ) ≠ 0 := mul_ne_zero aa_ne hkc
    have hmk : (m : ℂ) = k ∨ (m : ℂ) = -k := by
      rcases Int.natAbs_eq m with h | h
      · left; rw [h, ← hk]; simp
      · right; rw [h, ← hk]; simp
    set b' := Function.update dd k 0 with hb'
    have hb'0 : b' 0 = 0 := by rw [hb', Function.update_of_ne hk0.ne]; simp [dd]
    have hle : ∀ j, ‖b' j‖ ≤ ‖dd j‖ := fun j => by
      rcases eq_or_ne j k with rfl | h
      · simp [hb']
      · rw [hb', Function.update_of_ne h]
    have hb's : Summable fun j : ℕ => ‖b' j‖ / (j : ℝ) ^ (1 + 1) :=
      Summable.of_nonneg_of_le (fun j => by positivity) (fun j => by gcongr; exact hle j) hdd
    have hsplit : ∀ u, kerSum dd aa (dk 1) u = kerSum b' aa (dk 1) u +
        dd k / (aa * k) * dk 1 (u / (aa * k)) := fun u => by
      have h1 := (summable_kerSum hb'0 aa_ne (fun x hx => dk_small 1 hx) hb's u).hasSum.add
        (hasSum_ite_eq k (dd k / (aa * k) * dk 1 (u / (aa * k))))
      rw [kerSum, kerSum, ← h1.tsum_eq]
      refine tsum_congr fun j => ?_
      rcases eq_or_ne j k with rfl | h
      · simp [hb']
      · rw [hb', Function.update_of_ne h, if_neg h, add_zero]
    have hreg : AnalyticAt ℂ (kerSum b' aa (dk 1)) (aa * m) := by
      refine analyticAt_kerSum hb'0 aa_ne (fun x hx => dk_small 1 hx) (analyticAt_dk_ball 1) hb's
        fun j hj hbj => ?_
      have hjk : j ≠ k := fun h => hbj (by rw [h, hb', Function.update_self])
      have hj0 : aa * (j : ℂ) ≠ 0 := mul_ne_zero aa_ne (by exact_mod_cast hj.ne')
      have hj1 : (m : ℂ) ≠ j := fun h => by
        have h1 : m = j := by exact_mod_cast h
        exact hjk (by rw [hk, h1]; simp)
      have hj2 : (m : ℂ) ≠ -j := fun h => by
        have h1 : m = -(j : ℤ) := by exact_mod_cast h
        exact hjk (by rw [hk, h1]; simp)
      refine analyticAt_dk 1 (fun h => hj1 ?_) fun h => hj2 ?_
      · rw [div_eq_one_iff_eq hj0] at h; exact mul_left_cancel₀ aa_ne h
      · rw [div_eq_iff hj0] at h; exact mul_left_cancel₀ aa_ne (by rw [h]; ring)
    -- the other half of the kernel is regular
    have hm0 : (m : ℂ) ≠ 0 := by exact_mod_cast hm
    have hsum : aa * (m : ℂ) + aa * m ≠ 0 := by
      rw [← two_mul]; exact mul_ne_zero two_ne_zero (mul_ne_zero aa_ne hm0)
    refine ⟨fun u => 4 * I / π * (kerSum b' aa (dk 1) u - dd k / (u + aa * m)), ?_, ?_⟩
    · exact analyticAt_const.mul (hreg.sub (analyticAt_const.div (by fun_prop) hsum))
    · filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds
        ((by fun_prop : Continuous fun u : ℂ => u + aa * m).continuousAt.eventually_ne hsum)]
        with u h1 h2
      have h1 : u - aa * m ≠ 0 := sub_ne_zero.2 h1
      have h3 : dd k / (aa * k) * dk 1 (u / (aa * k)) =
          -(dd k / (u - aa * m)) - dd k / (u + aa * m) := by
        have h4 : (u - aa * m) * (u + aa * m) = u ^ 2 - (aa * k) ^ 2 := by
          rcases hmk with h | h <;> rw [h] <;> ring
        have h5 : u ^ 2 - (aa * k) ^ 2 ≠ 0 := by rw [← h4]; exact mul_ne_zero h1 h2
        have ha := aa_ne
        have h6 : (1 : ℂ) ^ 2 - (u / (aa * k)) ^ 2 = -(u ^ 2 - (aa * k) ^ 2) / (aa * k) ^ 2 := by
          field_simp; ring
        have h7 : (1 : ℂ) ^ 2 - (u / (aa * k)) ^ 2 ≠ 0 := by
          rw [h6]; exact div_ne_zero (neg_ne_zero.2 h5) (pow_ne_zero _ hρ)
        have h8 : dk 1 (u / (aa * k)) = 2 * (u / (aa * k)) / (1 ^ 2 - (u / (aa * k)) ^ 2) :=
          MathlibExt.OddGeometricKernel.kernel_eq
            (mul_inv_cancel₀ fun h => h7 (by linear_combination (1 + u / (aa * k)) * h))
            (mul_inv_cancel₀ fun h => h7 (by linear_combination (1 - u / (aa * k)) * h))
            (mul_inv_cancel₀ h7)
        rw [h8, h6, neg_div', div_sub_div _ _ h1 h2, h4]
        generalize u ^ 2 - (aa * k) ^ 2 = D at h5 ⊢
        field_simp
        ring
      rw [hsplit, h3]
      simp only [hS, ← hk]
      have h8 : 2 * π * I * (4 * I / π) * dd k / (2 * π * I * (u - aa * m)) =
          4 * I / π * (dd k / (u - aa * m)) := by
        have := two_pi_I_ne_zero; field_simp
      rw [h8]; ring
  · simpa [hS] using isContinued_dd (2 * π * I * (4 * I / π))
  · simpa [hS] using isContinued_dd (-(2 * π * I * (4 * I / π)))

end QOU.MassTheory.McSpiritRolenModularResurgence
