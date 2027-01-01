import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.HasFlowInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IntegralDInv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.IsCompactTsupportInv

/-!
# The four properties do not determine the operator on `H³`: `lam_div`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `lam_div`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma lam_div {V : H3 → T3} (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) : lam V = 0 := by
  have hc : ∀ a : Fin 3, CDiff 1 fun x => V x a := fun a => h.clm (EuclideanSpace.proj (𝕜 := ℝ) a)
  have hk : ∀ a : Fin 3, HasCompactSupport fun x => V x a := fun a => hs.comp_left (g := fun v : T3 => v a) rfl
  have e : ∀ x (a : Fin 3), D V x (bas a) a = D (fun x => V x a) x (bas a) := fun x a =>
    (hasDerivAt_coord' (h.hasDerivAt_mul_flow a x) a).unique ((hc a).hasDerivAt_mul_flow a x)
  have i : ∀ a : Fin 3, Integrable (fun x => D (fun x => V x a) x⁻¹ (bas a)) vol := fun a => by
    have := ((hasFlow_inv (hc a)).cont' a).integrable_of_hasCompactSupport (μ := vol)
      ((hasFlow_inv (hc a)).hasCompactSupport flows (isCompact_tsupport_inv (hk a)) a)
    exact this.neg.congr (Eventually.of_forall fun x => neg_neg _)
  have e2 : ∀ x, V x⁻¹ 2 = 1 / 2 * ∑ a, D (fun x => V x a) x⁻¹ (bas a) := fun x => by
    have := hd x⁻¹
    rw [div_eq] at this
    simp only [e] at this
    linarith
  simp only [lam, e2]
  rw [integral_const_mul, integral_finset_sum _ fun a _ => i a, Finset.sum_eq_zero fun a _ => integral_D_inv (hc a) (hk a) a, mul_zero]

end QOU.FluidDynamics.H3
