import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Maxwell
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffAdd
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffD
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.CDiffSub
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique.FrameFrame

/-!
# DeTurck–Gluck, Theorem 2, on the 3-sphere: `D_D`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Unique`.

Archimedean step: T3 `D_D`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The commutator of two derivatives.** -/
lemma D_D {V : S3 → E} (h : CDiff 2 V) (i j : Fin 3) (y : S3) :
    S3.D (fun y => S3.D V y (bas j)) y (bas i) - S3.D (fun y => S3.D V y (bas i)) y (bas j) =
      (2 : ℝ) • S3.D V y (cross (bas i) (bas j)) := by
  have hat : ContDiffAt ℝ 2 (fun x => V (ray x)) y.v := h.contDiffAt (isOpen_compl_singleton.mem_nhds y.v_ne_zero)
  have hd : HasFDerivAt (fderiv ℝ fun x => V (ray x)) (fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v) y.v :=
    ((hat.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero).hasFDerivAt
  have key : ∀ i j : Fin 3, S3.D (fun y => S3.D V y (bas j)) y (bas i) =
      fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v (frame y.v (bas i)) (frame y.v (bas j)) +
        fderiv ℝ (fun x => V (ray x)) y.v (frame (frame y.v (bas i)) (bas j)) := fun i j => by
    refine ((h.D (m := 1) (by norm_num) (bas j)).hasDerivAt_mul_flow i y).unique ?_
    have h1 := hasDerivAt_mul_flow i y
    have h2 : HasDerivAt (fun s => fderiv ℝ (fun x => V (ray x)) (y * flow i s).v)
        (fderiv ℝ (fderiv ℝ fun x => V (ray x)) y.v (frame y.v (bas i))) 0 :=
      HasFDerivAt.comp_hasDerivAt (0 : ℝ) (by rwa [mul_flow_zero]) h1
    have h3 : HasDerivAt (fun s => frame (y * flow i s).v (bas j)) (frame (frame y.v (bas i)) (bas j)) 0 := by
      refine hasDerivAt_coords fun k => ?_
      have c := hasDerivAt_coord' h1
      fin_cases k
      · exact ((((c 1).neg.mul_const (bas j 0)).sub ((c 2).mul_const (bas j 1))).sub ((c 3).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame]; ring)
      · exact ((((c 0).mul_const (bas j 0)).sub ((c 3).mul_const (bas j 1))).add ((c 2).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame])
      · exact ((((c 3).mul_const (bas j 0)).add ((c 0).mul_const (bas j 1))).sub ((c 1).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame])
      · exact ((((c 2).neg.mul_const (bas j 0)).add ((c 1).mul_const (bas j 1))).add ((c 0).mul_const (bas j 2))).congr_of_eventuallyEq
          (Eventually.of_forall fun s => by simp [frame]) |>.congr_deriv (by simp [frame]; ring)
    have := h2.clm_apply h3
    simp only [mul_flow_zero] at this
    exact this
  have hs := (hat.isSymmSndFDerivAt (by simp)).eq (frame y.v (bas i)) (frame y.v (bas j))
  rw [key i j, key j i, hs, add_sub_add_left_eq_sub, ← map_sub, frame_frame, map_smul, map_smul]
  rfl

end QOU.FluidDynamics.S3
