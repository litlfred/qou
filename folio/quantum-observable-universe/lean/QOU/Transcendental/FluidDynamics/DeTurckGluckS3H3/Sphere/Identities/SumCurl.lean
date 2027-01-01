import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelP
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities.RelPPrime

/-!
# The kernel of the Biot–Savart integral on the 3-sphere: the pointwise identities: `sum_curl`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Identities`.

Archimedean step: T2 `sum_curl`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6 (Key Lemma).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

/-- **The curl of the kernel.** -/
lemma sum_curl (w : Fin 3 → T3) (v : T3) :
    ∑ a, (cross (bas a) (ker' 1 a z v (w a)) - (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) v +
        kQ (re z) * (inner ℝ (im' a z) v + inner ℝ (im z) (w a))) • bas a) =
      ∑ a, (cross (bas a) (ker 1 z (w a)) - (kQ (re z) * inner ℝ (im z) (w a)) • bas a) - (2 : ℝ) • ker 1 z v := by
  have h1 := rel_p hz
  have h2 := rel_p' hz
  have h3 := re_im z
  have key : ∀ i, (∑ a, (cross (bas a) (ker' 1 a z v 0) - (((2 * kP (re z) + re z * kP' (re z)) * -im z a) * inner ℝ (im z) v +
        kQ (re z) * inner ℝ (im' a z) v) • bas a) : T3) i = (-(2 : ℝ) • ker 1 z v) i := fun i => by
    simp only [Fin.sum_univ_three, inner3, ker', ker, im', kQ, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply,
      smul_eq_mul, cross_apply3, bas_apply, PiLp.zero_apply]
    generalize kP' (re z) = p' at *
    generalize kP (re z) = p at *
    generalize kJ (re z) = j at *
    generalize re z = c at *
    generalize im z = Z at *
    fin_cases i <;> simp <;> grind
  have lin : ∀ a, ker' 1 a z v (w a) = ker' 1 a z v 0 + ker 1 z (w a) := fun a => by
    ext i
    simp only [ker', ker, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, PiLp.zero_apply]
    ring
  have key' := (PiLp.ext key : _ = -(2 : ℝ) • ker 1 z v)
  rw [sub_eq_add_neg, ← neg_smul, ← key', ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [lin]
  ext i
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  ring

end QOU.FluidDynamics.S3
