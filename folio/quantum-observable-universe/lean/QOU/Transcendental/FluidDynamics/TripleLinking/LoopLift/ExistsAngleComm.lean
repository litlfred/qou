import QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift.Defs

/-!
# Lifts of families of loops in the complement of two curves: `exists_angle_comm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopLift`.

Archimedean step: T2 `exists_angle_comm`

-- Ref: [dgkmsv2009] §3 and §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- A map into the unit quaternions that commutes with `f` is an exponential. -/
lemma exists_angle_comm {f v : E3 → ℍ[ℝ]} (cf : Continuous f) (pf : IsPer f) (uf : ∀ x, IsUI (f x)) (hv : UMap v) (hc : ∀ x, v x * f x = f x * v x) :
    ∃ (a : Fin 3 → ℤ) (ψ : E3 → ℝ), Continuous ψ ∧ IsPer ψ ∧ ∀ x, v x = circ (cos (linAng a x + ψ x)) (sin (linAng a x + ψ x)) (f x) := by
  have n : ∀ x, (v x).re ^ 2 + (-(v x * f x).re) ^ 2 = 1 := fun x => by
    have e := normSq_coord (v x)
    have g := (uf x).sq_sum
    have g0 : (f x).re = 0 := (uf x).im
    rw [hv.unit, (uf x).eq_circ (hc x)] at e
    simp only [circ, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
      Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, g0, smul_eq_mul] at e
    linear_combination -e - (-(v x * f x).re) ^ 2 * g
  obtain ⟨a, ψ, cψ, pψ, hψ⟩ := exists_angle (Quaternion.continuous_re.comp hv.cont) (Quaternion.continuous_re.comp (hv.cont.mul cf)).neg
    (fun x i => by simp only [Function.comp_apply, hv.per x i]) (fun x i => by simp only [Pi.neg_apply, Function.comp_apply, Pi.mul_apply, hv.per x i, pf x i]) n
  exact ⟨a, ψ, cψ, pψ, fun x => by rw [← (hψ x).1, ← (hψ x).2]; exact (uf x).eq_circ (hc x)⟩

end QOU.TripleLinking
