import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKerPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.DivEq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegrableApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegralSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.KerZero
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SumProj
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SuppOf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Trd

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `sum_div`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `sum_div`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **No divergence.** -/
theorem sum_div (h : CDiff 1 V) (hs : HasCompactSupport V) (y : H3) : div (conv kerL V) y = 0 := by
  have hU : Continuous (tr V y) := (h.hasFlow y).cont
  have hW : ∀ a, Continuous (tr' V y a) := (h.hasFlow y).cont'
  have sU : HasCompactSupport (tr V y) := isCompact_tsupport_mul hs y
  have sW : ∀ a, HasCompactSupport (tr' V y a) := (h.hasFlow y).hasCompactSupport flows sU
  have hK := fun a => integrable_apply locallyIntegrable_kerL (hW a) (sW a)
  have hB := integrable_apply locallyIntegrable_kerL hU sU
  have e : ∀ᵐ x ∂vol, ∑ a, ker' a x (tr V y x) (tr' V y a x) a = ∑ a, kerL x (tr' V y a x) a - 2 * kerL x (tr V y x) 2 := by
    filter_upwards [ae_ne 1] with x hx
    simpa only [kerL_apply] using sum_ker hx (fun a => tr' V y a x) (tr V y x)
  have pj : ∀ {f : H3 → T3} (i : Fin 3), Integrable f vol → Integrable (fun x => f x i) vol := fun i hf =>
    (EuclideanSpace.proj (𝕜 := ℝ) i).integrable_comp hf
  have hX : Integrable (fun x => ∑ a, kerL x (tr' V y a x) a) vol := integrable_finset_sum _ fun a _ => pj a (hK a)
  have hY : Integrable (fun x => 2 * kerL x (tr V y x) 2) vol := (pj 2 hB).const_mul 2
  have key := integral_sum (F := fun a x => ker x (tr V y x) a) (F' := fun a x => ker' a x (tr V y x) (tr' V y a x) a) (v₀ := 0)
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker hU))
    (fun a => (EuclideanSpace.proj (𝕜 := ℝ) a).continuous.comp_continuousOn (continuousOn_ker' hU (hW a) a))
    (fun a x hx => ?_) (fun a => supp_of sU fun x hx => by beta_reduce; rw [hx, ker_zero]; rfl) ((hX.sub hY).congr (e.mono fun x hx => hx.symm)) ?_
  · have hs2 : ∫ x, (∑ a, kerL x (tr' V y a x) a - 2 * kerL x (tr V y x) 2) ∂vol =
        ∑ a, ∫ x, kerL x (tr' V y a x) a ∂vol - 2 * ∫ x, kerL x (tr V y x) 2 ∂vol := by
      refine (integral_sub hX hY).trans ?_
      rw [integral_const_mul]
      congr 1
      exact integral_finset_sum _ fun a _ => pj a (hK a)
    rw [integral_congr_ae e, hs2, neg_zero] at key
    rw [div_eq, ← key]
    congr 1
    · refine Finset.sum_congr rfl fun a _ => ?_
      rw [D_conv locallyIntegrable_kerL h hs]
      exact sum_proj (hK a) a
    · rw [← sum_proj hB 2]; rfl
  · have := hasDerivAt_coord' (hasDerivAt_ker a hx (trd h y a x)) a
    simpa only [flow_zero] using this
  · refine tendsto_const_nhds.congr fun x => ?_
    have : ∑ a, hy x a * ker x (tr V y x) a = 0 := by
      simp only [Fin.sum_univ_three, ker, PiLp.smul_apply, smul_eq_mul, cross_apply3]
      simp; ring
    simp only [smul_eq_mul]
    rw [this, mul_zero]

end QOU.FluidDynamics.H3
