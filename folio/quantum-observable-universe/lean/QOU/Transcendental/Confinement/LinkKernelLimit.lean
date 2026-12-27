import MathlibExt.LinkKernel
import Mathlib.Analysis.Normed.Module.FiniteDimension

set_option autoImplicit false

/-!
# The integer charge is a limit of continuous charges with the same one-link bound

The charge `LinkKernel.charge Real.sign` jumps when an eigenvalue crosses zero. With the piecewise
linear function `ramp n` in place of the sign it is continuous in the link variables, because the
eigenvalues are. As `n` grows it converges to the integer charge at every configuration.

Archimedean step: T3 `charge_ramp_spec`
-/

namespace QOU.Transcendental.Confinement.LinkKernelLimit

open Finset SpectralAsymmetry EigenvalueRankShift

variable {E V H : Type*} [Fintype E] [NormedAddCommGroup V] [InnerProductSpace ℂ V]
  [FiniteDimensional ℂ V] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
  {ν : ℕ}

/-- **Each regularised charge is continuous, and they converge to the integer charge.** -/
theorem charge_ramp_spec (k : LinkKernel E V H ν) :
    (∀ n, Continuous fun u : E → V →L[ℂ] V => k.charge (ramp n) fun l => (u l : V →ₗ[ℂ] V)) ∧
      ∀ u, Filter.Tendsto (fun n => k.charge (ramp n) u) Filter.atTop
        (nhds (k.charge Real.sign u)) := by
  haveI : CompleteSpace V := FiniteDimensional.complete ℂ V
  haveI : CompleteSpace H := FiniteDimensional.complete ℂ H
  refine ⟨fun n => ?_, fun u => (tendsto_finset_sum _ fun i _ => ?_).const_mul _⟩
  · have hr : Continuous (ramp n) :=
      continuous_const.max (continuous_const.min (continuous_const.mul continuous_id))
    let T : (E → V →L[ℂ] V) → H →L[ℂ] H := fun u =>
      LinearMap.toContinuousLinearMap (k.op fun l => (u l : V →ₗ[ℂ] V))
    have hT : Continuous T := by
      refine continuous_clm_apply.2 fun x => ?_
      change Continuous fun u : E → V →L[ℂ] V => k.op (fun l => (u l : V →ₗ[ℂ] V)) x
      simp only [LinkKernel.op, LinkKernel.hop, LinearMap.add_apply, LinearMap.sum_apply]
      refine continuous_const.add
        (continuous_finset_sum _ fun l _ => continuous_finset_sum _ fun a _ => ?_)
      have hl : Continuous fun u : E → V →L[ℂ] V => u l := continuous_apply l
      refine Continuous.add ?_ ?_
      · exact (k.X l a).continuous_of_finiteDimensional.comp (hl.clm_apply continuous_const)
      · exact (k.Y l a).continuous_of_finiteDimensional.comp
          (((ContinuousLinearMap.adjoint (𝕜 := ℂ) (E := V) (F := V)).continuous.comp hl).clm_apply
            continuous_const)
    refine continuous_const.mul (continuous_finset_sum _ fun i _ => hr.comp ?_)
    refine continuous_iff_continuousAt.2 fun x => ?_
    have h1 : Filter.Tendsto (fun y => ‖T y - T x‖) (nhds x) (nhds 0) := by
      have := (hT.sub (continuous_const (y := T x))).norm.tendsto x
      simpa using this
    refine tendsto_iff_norm_sub_tendsto_zero.2
      (squeeze_zero (fun _ => norm_nonneg _) (fun y => ?_) h1)
    refine abs_eigenvalues_sub_le (k.isSymmetric _) (k.isSymmetric _) rfl (fun v => ?_) i
    rw [← map_sub, ← inner_sub_left]
    change |RCLike.re (inner ℂ ((T y - T x) v) v)| ≤ _
    calc _ ≤ ‖inner ℂ ((T y - T x) v) v‖ := RCLike.abs_re_le_norm _
      _ ≤ ‖(T y - T x) v‖ * ‖v‖ := norm_inner_le_norm _ _
      _ ≤ (‖T y - T x‖ * ‖v‖) * ‖v‖ :=
        mul_le_mul_of_nonneg_right ((T y - T x).le_opNorm v) (norm_nonneg _)
      _ = _ := by ring
  · set x := (k.isSymmetric u).eigenvalues rfl i
    refine tendsto_const_nhds.congr' ?_
    rcases lt_trichotomy x 0 with hx | hx | hx
    · obtain ⟨N, hN⟩ := exists_nat_ge (1 / -x)
      filter_upwards [Filter.eventually_ge_atTop N] with n hn
      have h1 : 1 ≤ (n : ℝ) * -x := (div_le_iff₀ (by linarith)).1 (hN.trans (by exact_mod_cast hn))
      rw [Real.sign_of_neg hx, ramp, min_eq_right (by linarith), max_eq_left (by linarith)]
    · exact Filter.Eventually.of_forall fun n => by simp [ramp, hx]
    · obtain ⟨N, hN⟩ := exists_nat_ge (1 / x)
      filter_upwards [Filter.eventually_ge_atTop N] with n hn
      have h1 : 1 ≤ (n : ℝ) * x := (div_le_iff₀ hx).1 (hN.trans (by exact_mod_cast hn))
      rw [Real.sign_of_pos hx, ramp, min_eq_left h1, max_eq_right (by norm_num)]

end QOU.Transcendental.Confinement.LinkKernelLimit
