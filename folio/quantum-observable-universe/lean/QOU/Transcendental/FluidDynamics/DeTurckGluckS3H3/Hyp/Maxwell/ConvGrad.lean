import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKer
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousOnKerPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousRowPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.DEqSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegrableApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.IntegralSum
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.SumKerConj

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `conv_grad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `conv_grad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **The integral vanishes on gradients.** -/
theorem conv_grad {f : H3 → ℝ} (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (hc : Continuous V) (hs : HasCompactSupport V) (hsf : HasCompactSupport f)
    (y : H3) : conv kerL V y = 0 := by
  have hU := (h.hasFlow y).cont
  have hW := (h.hasFlow y).cont'
  have sU : HasCompactSupport fun x => f (y * x) := isCompact_tsupport_mul hsf y
  have e : ∀ x, x ≠ 1 → ∑ a, (f (y * x) • ker' a x (row a x) (row' a a x) + (D f (y * x) (fr a x) : ℝ) • ker x (row a x)) =
      kerL x (V (y * x)) := fun x hx => by
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, sum_ker_row hx, smul_zero, zero_add, kerL_apply, hV, grad,
      ← sum_ker_conj x fun a => D f (y * x) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [D_eq_sum]
  have key := integral_sum (F := fun a x => f (y * x) • ker x (row a x))
    (F' := fun a x => f (y * x) • ker' a x (row a x) (row' a a x) + (D f (y * x) (fr a x) : ℝ) • ker x (row a x)) (v₀ := 0)
    (fun a => hU.continuousOn.smul (continuousOn_ker (continuous_row a)))
    (fun a => (hU.continuousOn.smul (continuousOn_ker' (continuous_row a) (continuous_row' a a) a)).add
      ((hW a).continuousOn.smul (continuousOn_ker (continuous_row a)))) (fun a x hx => ?_) (fun a => sU.smul_right)
    ((integrable_apply locallyIntegrable_kerL (hc.comp (continuous_const.mul continuous_id)) (isCompact_tsupport_mul hs y)).congr
      ((ae_ne 1).mono fun x hx => (e x hx).symm)) ?_
  · rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e)] at key
    exact key
  · have := ((h.hasFlow y).deriv a x).smul (hasDerivAt_ker a hx (hasDerivAt_row a a x))
    simp only [flow_zero] at this
    exact this
  · refine tendsto_const_nhds.congr fun x => ?_
    have h2 := t_mul x
    have h3 := ch_sq x
    have : ∑ a, hy x a • f (y * x) • ker x (row a x) = 0 := by
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, ker, dhy, row, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
      generalize kp (ch x) = p at *
      generalize ch x = c at *
      generalize hy x = Y at *
      generalize x.t = t at *
      fin_cases i <;> simp <;> grind
    rw [this, smul_zero]

end QOU.FluidDynamics.H3
