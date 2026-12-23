import QOU.Transcendental.MathlibExt.OddDistribution.IntegralGen
import QOU.Transcendental.MathlibExt.OddDistribution.HasSumGen
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.NumberTheory.LSeries.MellinEqDirichlet
import Mathlib.Analysis.MellinTransform

/-!
# `L(1, χ)` through logarithms of cyclotomic numbers

For `Re s > 1` the Mellin transform of the generating function is `Γ(s) G(ψ) L(ψ⁻¹, s)`. Both sides
are continuous at `s = 1`, where the left side is the integral of the generating function.

Archimedean step: T3 gaussSum_mul_LFunction
-/

set_option autoImplicit false
open Finset Complex Filter Topology MeasureTheory

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- **`G(ψ) L(ψ⁻¹, 1) = -Σ_j ψ(j) log(1 - e^{2πij/f})`** for a primitive character. -/
theorem gaussSum_mul_LFunction (hψ : ψ.IsPrimitive) (h1 : ψ ≠ 1) :
    gaussSum ψ ZMod.stdAddChar * DirichletCharacter.LFunction ψ⁻¹ 1
      = -∑ j, ψ j * log (1 - ZMod.stdAddChar j) := by
  have hf : f ≠ 1 := fun h => h1 (DirichletCharacter.level_one' _ h)
  have h0 : ψ 0 = 0 := DirichletCharacter.map_zero' _ hf
  have h0' : ψ⁻¹ 0 = 0 := DirichletCharacter.map_zero' _ hf
  have hs : ∑ j, ψ j = 0 := MulChar.sum_eq_zero_of_ne_one h1
  obtain ⟨C, hC⟩ := gen_bound h0
  have e1 : ∀ s : ℂ, 1 < s.re → mellin (gen ψ) s =
      Gamma s * (gaussSum ψ ZMod.stdAddChar * DirichletCharacter.LFunction ψ⁻¹ s) := fun s hsr => by
    have hsum : Summable fun n : ℕ =>
        ‖gaussSum ψ ZMod.stdAddChar * ψ⁻¹ (n : ZMod f)‖ / (n : ℝ) ^ s.re := by
      refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_)
        ((Real.summable_one_div_nat_rpow.mpr hsr).mul_left ‖gaussSum ψ ZMod.stdAddChar‖)
      rw [norm_mul, mul_div_assoc]
      gcongr
      exact DirichletCharacter.norm_le_one _ _
    have h2 := hasSum_mellin (a := fun n : ℕ => gaussSum ψ ZMod.stdAddChar * ψ⁻¹ (n : ZMod f))
      (p := fun n : ℕ => (n : ℝ)) (F := gen ψ) (s := s) (fun n => by
        rcases n.eq_zero_or_pos with rfl | hn
        · left; beta_reduce; rw [Nat.cast_zero, h0', mul_zero]
        · right; beta_reduce; exact_mod_cast hn) (by linarith) (fun t ht => hasSum_gen hψ h0 hs ht) hsum
    rw [← h2.tsum_eq, DirichletCharacter.LFunction_eq_LSeries _ hsr, LSeries, ← tsum_mul_left,
      ← tsum_mul_left]
    refine tsum_congr fun n => ?_
    rw [LSeries.term_def]
    beta_reduce
    split_ifs with hn
    · rw [hn, Nat.cast_zero, h0']; simp
    · push_cast; ring
  have hm : DifferentiableAt ℂ (mellin (gen ψ)) 1 := by
    refine mellin_differentiableAt_of_isBigO_rpow_exp (a := 1) (b := 0) one_pos
      (((gen_continuousOn h0).mono Set.Ioi_subset_Ici_self).locallyIntegrableOn measurableSet_Ioi)
      (Asymptotics.IsBigO.of_bound C ?_) (Asymptotics.IsBigO.of_bound |C| ?_) (by simp)
    · filter_upwards [eventually_ge_atTop 0] with t ht
      rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]; exact hC t ht
    · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
      rw [neg_zero, Real.rpow_zero, norm_one, mul_one]
      refine (hC t ht.le).trans ?_
      have h2 : Real.exp (-1 * t) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
      nlinarith [Real.exp_pos (-1 * t), le_abs_self C, abs_nonneg C]
  have hL : ContinuousAt (fun s : ℂ => Gamma s * (gaussSum ψ ZMod.stdAddChar *
      DirichletCharacter.LFunction ψ⁻¹ s)) 1 := by
    refine ContinuousAt.mul (differentiableAt_Gamma 1 fun m h => ?_).continuousAt (continuousAt_const.mul ?_)
    · have := congrArg re h
      simp only [one_re, neg_re, natCast_re] at this
      linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
    exact (DirichletCharacter.differentiable_LFunction (inv_ne_one.mpr h1)).continuous.continuousAt
  have hT : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[>] 1) (𝓝 1) := by
    rw [← ofReal_one]
    exact (continuous_ofReal.tendsto 1).mono_left nhdsWithin_le_nhds
  have h3 := tendsto_nhds_unique (hm.continuousAt.tendsto.comp hT)
    ((hL.tendsto.comp hT).congr' (by
      filter_upwards [self_mem_nhdsWithin] with x hx
      exact (e1 x (by simpa using hx)).symm))
  rw [Gamma_one, one_mul, mellin] at h3
  rw [← h3, ← integral_gen h0]
  exact setIntegral_congr_fun measurableSet_Ioi fun t _ => by simp

end OddDistribution
