import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.DetEqDet4

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `det_coneD`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `det_coneD`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

lemma det_coneD {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 1 f) (h1 : ∀ x, ‖f x‖ = 1) (q : E4) : (coneD f q).det = q 0 ^ 3 * volPull f (tailL q) := by
  have t : ∀ v : E4, coneD f q v = q 0 • coL (fderiv ℝ f (tailL q) (tailL v)) + v 0 • coL (f (tailL q)) := fun v => rfl
  have t0 : tailL (EuclideanSpace.single 0 1) = 0 := by ext i; fin_cases i <;> simp [tailL]
  have ts : ∀ i : Fin 3, tailL (EuclideanSpace.single i.succ 1) = Pi.single i 1 := fun i => by
    ext j; fin_cases i <;> fin_cases j <;> simp [tailL]
  have e0 : coneD f q (EuclideanSpace.single 0 1) = coL (f (tailL q)) := by rw [t, t0, map_zero, map_zero]; simp
  have es : ∀ i : Fin 3, coneD f q (EuclideanSpace.single i.succ 1) = q 0 • coL (f (tailL q) * logL f i (tailL q)) := fun i => by
    rw [t, ts, logL, ← mul_assoc, mul_star_self_of_norm (h1 _), one_mul]
    have z : (EuclideanSpace.single i.succ 1 : E4) 0 = 0 := by fin_cases i <;> simp
    rw [z, zero_smul, add_zero]; rfl
  have n := normSq_coord (f (tailL q))
  rw [h1] at n
  have im := fun i => isIm_logL hf h1 i (tailL q)
  have := vol3_eq_detF (f := f (tailL q)) (by linarith) (im 0) (im 1) (im 2)
  rw [det_eq_det4, e0]
  rw [show (EuclideanSpace.single 1 1 : E4) = EuclideanSpace.single (0 : Fin 3).succ 1 from rfl,
    show (EuclideanSpace.single 2 1 : E4) = EuclideanSpace.single (1 : Fin 3).succ 1 from rfl,
    show (EuclideanSpace.single 3 1 : E4) = EuclideanSpace.single (2 : Fin 3).succ 1 from rfl, es, es, es, volPull, ← this]
  have c0 : ∀ z : ℍ[ℝ], coL z 0 = z.re := fun _ => rfl
  have c1 : ∀ z : ℍ[ℝ], coL z 1 = z.imI := fun _ => rfl
  have c2 : ∀ z : ℍ[ℝ], coL z 2 = z.imJ := fun _ => rfl
  have c3 : ∀ z : ℍ[ℝ], coL z 3 = z.imK := fun _ => rfl
  simp only [det4, PiLp.smul_apply, smul_eq_mul, c0, c1, c2, c3]
  ring

end QOU.TripleLinking
