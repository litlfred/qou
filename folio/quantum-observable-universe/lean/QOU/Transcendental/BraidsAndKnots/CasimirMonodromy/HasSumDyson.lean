import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.DysonBound
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasDerivDyson
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol

/-!
# The solution is the sum of the iterated integrals

`hasSum_dyson`: let `u_n` be the iterated integrals of a continuous `Y`. For every number `κ` the solution of `U' = κ Y U`, `U(0) = 1`, is `Σ_n κⁿ u_n`.

*Proof.* The remainder `R_N = U − Σ_{n<N} κⁿ u_n` satisfies `R_{N+1}(t) = ∫₀ᵗ κ Y R_N`. So it tends to `0` by `norm_iterated_le`. The same bound for `κⁿ u_n` gives
absolute convergence. ∎

Archimedean step: T3 `hasSum_dyson`
-/

set_option autoImplicit false

open Set MeasureTheory Filter Topology

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem hasSum_dyson {Y : ℝ → A} (hY : ContinuousOn Y (Icc 0 1)) (κ : ℂ) {U : ℝ → A} (hU : IsFundSol (fun t => κ • Y t) U) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : HasSum (fun n => κ ^ n • dyson Y n t) (U t) := by
  letI : NormedAlgebra ℝ A := NormedAlgebra.restrictScalars ℝ ℂ A
  have hX : ContinuousOn (fun t => κ • Y t) (Icc 0 1) := continuousOn_const.smul hY
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn hX
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0 ⟨le_rfl, zero_le_one⟩)
  have hUc : ContinuousOn U (Icc 0 1) := fun t ht => (hU.2 t ht).continuousWithinAt
  obtain ⟨C, hC⟩ := isCompact_Icc.exists_bound_of_continuousOn hUc
  have hdc : ∀ n, ContinuousOn (dyson Y n) (Icc 0 1) := fun n => by
    cases n with
    | zero => exact continuousOn_const
    | succ n => exact fun t ht => (hasDerivWithinAt_dyson hY n t ht).continuousWithinAt
  have hint : ∀ {f : ℝ → A}, ContinuousOn f (Icc 0 1) → ∀ t ∈ Icc (0 : ℝ) 1, IntervalIntegrable (fun s => κ • Y s * f s) volume 0 t :=
    fun hf t ht => ((hX.mul hf).mono (by rw [uIcc_of_le ht.1]; exact Icc_subset_Icc_right ht.2)).intervalIntegrable
  -- the integral equation
  have hUi : ∀ t ∈ Icc (0 : ℝ) 1, U t = 1 + ∫ s in (0 : ℝ)..t, κ • Y s * U s := fun t ht => by
    have h1 := intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le ht.1 (hUc.mono (Icc_subset_Icc_right ht.2)) (fun s hs =>
      ((hU.2 s ⟨hs.1.le, hs.2.le.trans ht.2⟩).hasDerivAt (Icc_mem_nhds hs.1 (hs.2.trans_le ht.2))).hasDerivWithinAt) (hint hUc t ht)
    rw [h1, hU.1]; abel
  let R : ℕ → ℝ → A := fun N t => U t - ∑ n ∈ Finset.range N, κ ^ n • dyson Y n t
  have hRc : ∀ N, ContinuousOn (R N) (Icc 0 1) := fun N => hUc.sub (continuousOn_finset_sum _ fun n _ => continuousOn_const.smul (hdc n))
  have hstep : ∀ n t, κ ^ (n + 1) • dyson Y (n + 1) t = ∫ s in (0 : ℝ)..t, κ • Y s * κ ^ n • dyson Y n s := fun n t => by
    rw [dyson, ← intervalIntegral.integral_smul]
    refine intervalIntegral.integral_congr fun s _ => ?_
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
    rw [pow_succ', mul_comm]
  have hR : ∀ N, ∀ t ∈ Icc (0 : ℝ) 1, R (N + 1) t = ∫ s in (0 : ℝ)..t, κ • Y s * R N s := fun N t ht => by
    have h1 : (fun s => κ • Y s * R N s) = fun s => κ • Y s * U s - ∑ n ∈ Finset.range N, κ • Y s * κ ^ n • dyson Y n s := funext fun s => by
      rw [mul_sub, Finset.mul_sum]
    rw [h1, intervalIntegral.integral_sub (hint hUc t ht), intervalIntegral.integral_finset_sum]
    · simp only [← hstep]
      change U t - _ = _
      rw [Finset.sum_range_succ', hUi t ht, pow_zero, one_smul]
      change 1 + _ - (_ + 1) = _
      abel
    · exact fun n _ => hint (continuousOn_const.smul (hdc n)) t ht
    · have := hint (continuousOn_finset_sum (Finset.range N) fun n _ => (continuousOn_const (c := κ ^ n)).smul (hdc n)) t ht
      simpa only [Finset.mul_sum, Pi.smul_apply, Pi.smul_apply'] using this
  have hb1 := norm_iterated_le hM0 hM (f := R) (C := C) (fun t ht => by simpa [R] using hC t ht) hR
  have hb2 := norm_iterated_le hM0 hM (f := fun n t => κ ^ n • dyson Y n t) (C := ‖(1 : A)‖) (fun t _ => by simp [dyson]) fun n t _ => hstep n t
  have hle : ∀ (D : ℝ) n, D * M ^ n / n.factorial * t ^ n = D * ((M * t) ^ n / n.factorial) := fun D n => by rw [mul_pow]; ring
  have hs : Summable fun n => κ ^ n • dyson Y n t := by
    refine Summable.of_norm_bounded ((Real.summable_pow_div_factorial (M * t)).mul_left ‖(1 : A)‖) fun n => ?_
    rw [← hle]; exact hb2 n t ht
  refine (hs.hasSum_iff_tendsto_nat).2 ?_
  have h0 : Tendsto (fun N => R N t) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n => (hb1 n t ht).trans_eq (hle C n)) ?_
    simpa using (FloorSemiring.tendsto_pow_div_factorial_atTop (M * t)).const_mul C
  have h1 := (tendsto_const_nhds (x := U t)).sub h0
  simpa [R] using h1

end KZHolonomy
