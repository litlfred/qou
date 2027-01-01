import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.RelQ

/-!
# The pointwise identities for the kernel in hyperbolic space: `sum_curl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities`.

Archimedean step: T2 `sum_curl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {x : H3} (hx : x ≠ 1)

include hx

/-- **The curl of the kernel.** -/
lemma sum_curl (w : Fin 3 → T3) (v : T3) :
    ∑ a, (cross (bas a) (ker' a x v (w a)) - ((kq' (ch x) * hy x a) * inner ℝ (gch x) v +
        kq (ch x) * (inner ℝ (gch' a x) v + inner ℝ (gch x) (w a))) • bas a) =
      ∑ a, (cross (bas a) (ker x (w a)) - (kq (ch x) * inner ℝ (gch x) (w a)) • bas a) + cross (ker x v) e := by
  have h1 := rel_q hx
  have h2 := t_mul x
  have h3 := ch_sq x
  have key : ∀ i, (∑ a, (cross (bas a) (ker' a x v 0) - ((kq' (ch x) * hy x a) * inner ℝ (gch x) v +
        kq (ch x) * inner ℝ (gch' a x) v) • bas a) : T3) i = cross (ker x v) e i := fun i => by
    simp only [Fin.sum_univ_three, inner3, ker', ker, kp, kp', dhy, dhy', hy', gch, gch', e, PiLp.add_apply, PiLp.sub_apply,
      PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
    fin_cases i <;> simp <;> generalize kq' (ch x) = q' at * <;> generalize kq (ch x) = q at * <;> generalize ch x = c at * <;>
      generalize hy x = Y at * <;> generalize x.t = t at * <;> grind
  have lin : ∀ a, ker' a x v (w a) = ker' a x v 0 + ker x (w a) := fun a => by
    refine PiLp.ext fun i => ?_
    simp only [ker', ker, dhy, dhy', PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
    fin_cases i <;> simp <;> ring
  rw [← (PiLp.ext key : _ = cross (ker x v) e), ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [lin]
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end QOU.FluidDynamics.H3
