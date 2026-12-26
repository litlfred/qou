import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableDpull
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegralDeriv

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integral_dU`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integral_dU`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

section Homotopy

variable {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} {Φ : ℝ × E × E' → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) (hΦ : ContDiff ℝ 2 Φ)

include hx hy

variable (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, Φ (τ, x s, y t) ≠ 0)

include hΦ h0

lemma integral_dU : ∫ q : ℝ × ℝ × ℝ, dpull Φ (q.1, x q.2.1, y q.2.2) (inU (deriv x q.2.1)) (inV (deriv y q.2.2)) inT ∂cubeMeas a b = 0 := by
  have hi := integrable_dpull hx hy hΦ h0 (f := fun w => inU w.1) (g := fun w => inV w.2) (h := fun _ => inT)
    (by unfold inU; fun_prop) (by unfold inV; fun_prop) continuous_const
  refine integral_zero_snd hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with τ hτ hi
  refine integral_zero_fst hi ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace hτ := Ioc_subset_Icc_self hτ
  replace ht := Ioc_subset_Icc_self ht
  refine hx.integral_deriv (F := fun s => pull Φ (τ, x s, y t) (inV (deriv y t)) inT) ?_ (by simp only [hx.closed]) (fun s hs h1 => ?_) hi
  · exact continuousOn_pull_comp hΦ (P := fun s => (τ, x s, y t)) (continuousOn_const.prodMk (hx.cont.prodMk continuousOn_const))
      continuousOn_const continuousOn_const fun s hs => h0 τ hτ s hs t ht
  · exact hasDerivAt_pull hΦ (p := fun s => (τ, x s, y t))
      ((hasDerivAt_const _ _).prodMk (h1.prodMk (hasDerivAt_const _ _))) (h0 τ hτ s (Ioo_subset_Icc_self hs) t ht) _ _

end Homotopy

end QOU.TripleLinking
