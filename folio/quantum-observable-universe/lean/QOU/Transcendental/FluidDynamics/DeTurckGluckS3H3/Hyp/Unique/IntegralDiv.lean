import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `integral_div`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `integral_div`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The integral of a divergence is zero.** -/
theorem integral_div {U : H3 → T3} {u : Fin 3 → H3 → T3}
    (hU : HasFlow flow U fun a x => fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) (hs : HasCompactSupport U) :
    ∫ x, (∑ a, u a x a - 2 * U x 2) ∂vol = 0 := by
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun x => rot x (U x) a)
      fun _ x => rot' a x (U x) (fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) a := fun a =>
    ⟨continuous_coord (continuous_rot hU.cont) a, fun _ => continuous_coord (continuous_rot' hU.cont (hU.cont' a) a) a, fun _ x => by
        have := hasDerivAt_coord' (hasDerivAt_rot a x (hU.deriv a x)) a
        simpa only [flow_zero] using this⟩
  have hfl : ∀ a, Flows fun _ : Unit => flow a := fun a => ⟨fun _ => flows.add a, fun _ => flows.cont a⟩
  have hsr : ∀ a, HasCompactSupport fun x => rot x (U x) a := fun a => supp_of hs fun x hx => by
    rw [hx]; fin_cases a <;> simp [rot]
  have h0 := fun a => integral_flow (μ := vol) (hfl a) (hf a) (hsr a) ()
  have h1 : ∫ x, ∑ a, rot' a x (U x) (fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) a ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => ((hf a).cont' ()).integrable_of_hasCompactSupport ((hf a).hasCompactSupport (hfl a) (hsr a) ())).trans
      (Finset.sum_eq_zero fun a _ => h0 a)
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  beta_reduce
  rw [sum_rot, sum_rot_conj x fun a => u a x]

end QOU.FluidDynamics.H3
