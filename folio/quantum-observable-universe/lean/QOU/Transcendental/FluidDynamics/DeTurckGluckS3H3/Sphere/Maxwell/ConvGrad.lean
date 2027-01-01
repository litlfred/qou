import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral on the 3-sphere: `conv_grad`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell`.

Archimedean step: T3 `conv_grad`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {V : S3 → T3}

/-- **The integral vanishes on gradients.** -/
theorem conv_grad {f : S3 → ℝ} (h : CDiff 1 f) (hV : ∀ x, V x = grad f x) (hc : Continuous V) (y : S3) : conv (kerL 1) V y = 0 := by
  have hU := (h.hasFlow y).cont
  have hW := (h.hasFlow y).cont'
  have cb : ∀ a : Fin 3, Continuous fun _ : S3 => bas a := fun a => continuous_const
  have e : ∀ z, z ≠ 1 → ∑ a, (f (y * z) • ker' (-1) a z (bas a) 0 + (D f (y * z) (rot z⁻¹ (bas a)) : ℝ) • ker (-1) z (bas a)) =
      kerL 1 z (V (y * z)) := fun z hz => by
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, sum_ker_bas hz, smul_zero, zero_add, kerL_apply, hV, grad,
      ← sum_ker_conj z fun a => D f (y * z) (bas a)]
    exact Finset.sum_congr rfl fun a _ => by rw [D_eq_sum]
  have key := integral_sum (F := fun a z => f (y * z) • ker (-1) z (bas a))
    (F' := fun a z => f (y * z) • ker' (-1) a z (bas a) 0 + (D f (y * z) (rot z⁻¹ (bas a)) : ℝ) • ker (-1) z (bas a)) (v₀ := 0)
    (fun a => hU.continuousOn.smul (continuousOn_ker (cb a) (-1)))
    (fun a => (hU.continuousOn.smul (continuousOn_ker' (cb a) continuous_const (-1) a)).add
      ((hW a).continuousOn.smul (continuousOn_ker (cb a) (-1)))) (fun a z hz => ?_)
    ((integrable_apply (integrable_kerL 1) (hc.comp (continuous_const.mul continuous_id))).congr
      ((ae_ne 1).mono fun z hz => (e z hz).symm)) ?_
  · rw [neg_zero, integral_congr_ae ((ae_ne 1).mono e)] at key
    exact key
  · have := ((h.hasFlow y).deriv a z).smul (hasDerivAt_ker (-1) a hz (hasDerivAt_const (0 : ℝ) (bas a)))
    simp only [flow_zero] at this
    exact this
  · refine tendsto_const_nhds.congr fun z => ?_
    have : ∑ a, -im z a • f (y * z) • ker (-1) z (bas a) = 0 := by
      refine PiLp.ext fun i => ?_
      simp only [Fin.sum_univ_three, ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
      fin_cases i <;> simp <;> ring
    rw [this, smul_zero]

end QOU.FluidDynamics.S3
