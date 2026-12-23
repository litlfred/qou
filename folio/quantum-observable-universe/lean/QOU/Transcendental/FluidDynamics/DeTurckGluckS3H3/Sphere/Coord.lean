import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# Real and imaginary part of a unit quaternion along the flows

Archimedean step: T2 derivatives along the flows

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

/-- The cross product in coordinates. -/
lemma cross_eq (u v : EuclideanSpace ℝ (Fin 3)) :
    cross u v = !₂[u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0] := by
  simp [cross, cross_apply]

/-- A curve in `ℝⁿ` is differentiable when its coordinates are. -/
lemma hasDerivAt_coords {n : ℕ} {f : ℝ → EuclideanSpace ℝ (Fin n)} {f' : EuclideanSpace ℝ (Fin n)} {t : ℝ}
    (h : ∀ i, HasDerivAt (fun s => f s i) (f' i) t) : HasDerivAt f f' t :=
  (PiLp.continuousLinearEquiv 2 ℝ fun _ : Fin n => ℝ).symm.hasFDerivAt.comp_hasDerivAt t (hasDerivAt_pi.2 h)

lemma hasDerivAt_coord' {n : ℕ} {f : ℝ → EuclideanSpace ℝ (Fin n)} {f' : EuclideanSpace ℝ (Fin n)} {t : ℝ}
    (h : HasDerivAt f f' t) (i : Fin n) : HasDerivAt (fun s => f s i) (f' i) t :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t h

lemma hasDerivAt_cross {u v : ℝ → EuclideanSpace ℝ (Fin 3)} {u' v' : EuclideanSpace ℝ (Fin 3)} {t : ℝ} (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) : HasDerivAt (fun s => cross (u s) (v s)) (cross u' (v t) + cross (u t) v') t := by
  have a := hasDerivAt_coord' hu
  have b := hasDerivAt_coord' hv
  refine hasDerivAt_coords fun i => ?_
  fin_cases i <;> simp only [cross_eq]
  · exact (((a 1).mul (b 2)).sub ((a 2).mul (b 1))).congr_deriv (by simp; ring)
  · exact (((a 2).mul (b 0)).sub ((a 0).mul (b 2))).congr_deriv (by simp; ring)
  · exact (((a 0).mul (b 1)).sub ((a 1).mul (b 0))).congr_deriv (by simp; ring)

lemma continuous_cross : Continuous fun p : EuclideanSpace ℝ (Fin 3) × EuclideanSpace ℝ (Fin 3) => cross p.1 p.2 := by
  simp only [cross_eq]
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

namespace S3

/-- The real part. -/
def re (z : S3) : ℝ := z.v 0

/-- The imaginary part. -/
def im (z : S3) : T3 := !₂[z.v 1, z.v 2, z.v 3]

lemma continuous_re : Continuous re := (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 4)).continuous.comp isEmbedding_v.continuous

lemma continuous_im : Continuous im :=
  have h := isEmbedding_v.continuous
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

lemma re_im (z : S3) : im z 0 ^ 2 + im z 1 ^ 2 + im z 2 ^ 2 = 1 - re z ^ 2 := by
  have := sum_sq z.norm_v
  simp [im, re]; linarith

lemma norm_im_sq (z : S3) : ‖im z‖ ^ 2 = 1 - re z ^ 2 := by
  rw [← re_im, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp

lemma re_le (z : S3) : re z ≤ 1 := by nlinarith [re_im z, sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]

lemma neg_one_le_re (z : S3) : -1 ≤ re z := by nlinarith [re_im z, sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]

lemma re_eq_one {z : S3} : re z = 1 ↔ z = 1 := by
  refine ⟨fun h => S3.ext ?_, fun h => by rw [h]; simp [re, one_v]⟩
  have e := re_im z
  rw [h] at e
  have e0 : im z 0 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  have e1 : im z 1 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  have e2 : im z 2 = 0 := by nlinarith [sq_nonneg (im z 0), sq_nonneg (im z 1), sq_nonneg (im z 2)]
  simp only [re, im] at h e0 e1 e2
  rw [one_v]
  ext i; fin_cases i
  · exact h
  · exact e0
  · exact e1
  · exact e2

lemma re_lt {z : S3} (h : z ≠ 1) : re z < 1 := lt_of_le_of_ne (re_le z) fun e => h (re_eq_one.1 e)

/-- The derivative of the coordinates along a flow. -/
lemma hasDerivAt_flow (a : Fin 3) (z : S3) :
    HasDerivAt (fun s => (flow a s * z).v) (qm !₂[0, bas a 0, bas a 1, bas a 2] z.v) 0 := by
  have c := hasDerivAt_cos 0
  have s := hasDerivAt_sin 0
  rw [sin_zero, neg_zero] at c
  rw [cos_zero] at s
  refine hasDerivAt_coords fun i => ?_
  have h : ∀ x y : ℝ, HasDerivAt (fun r => cos r * x + sin r * y) y 0 := fun x y =>
    ((c.mul_const x).add (s.mul_const y)).congr_deriv (by ring)
  have k : ∀ {f : ℝ → ℝ} {d : ℝ} (x y : ℝ), (∀ r, f r = cos r * x + sin r * y) → d = y → HasDerivAt f d 0 := fun x y e e' => by
    rw [funext e, e']; exact h x y
  fin_cases a <;> fin_cases i
  · exact k (z.v 0) (-z.v 1) (fun r => by simp [mul_v, qm, flow]; ring) (by simp [qm, bas])
  · exact k (z.v 1) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (-z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 0) (-z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 1) (z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (-z.v 1) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 0) (-z.v 3) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 1) (-z.v 2) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 2) (z.v 1) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])
  · exact k (z.v 3) (z.v 0) (fun r => by simp [mul_v, qm, flow]; try ring) (by simp [qm, bas])

/-- The derivative of the imaginary part. -/
noncomputable def im' (a : Fin 3) (z : S3) : T3 := re z • bas a + cross (bas a) (im z)

lemma hasDerivAt_re (a : Fin 3) (z : S3) : HasDerivAt (fun s => re (flow a s * z)) (-im z a) 0 := by
  refine (hasDerivAt_coord' (hasDerivAt_flow a z) 0).congr_deriv ?_
  fin_cases a <;> simp [qm, bas, im]

lemma hasDerivAt_im (a : Fin 3) (z : S3) : HasDerivAt (fun s => im (flow a s * z)) (im' a z) 0 := by
  have h := hasDerivAt_coord' (hasDerivAt_flow a z)
  refine hasDerivAt_coords fun i => ?_
  fin_cases i
  · refine (h 1).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]
  · refine (h 2).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]
  · refine (h 3).congr_deriv ?_
    fin_cases a <;> simp [qm, bas, im, im', re, cross_eq]

lemma flow_zero (a : Fin 3) (z : S3) : flow a 0 * z = z := by rw [flows.zero, one_mul]

lemma hasDerivAt_comp_re {f : ℝ → ℝ} {f' : ℝ} (a : Fin 3) {z : S3} (h : HasDerivAt f f' (re z)) :
    HasDerivAt (fun s => f (re (flow a s * z))) (f' * -im z a) 0 :=
  HasDerivAt.comp (0 : ℝ) (by rwa [flow_zero]) (hasDerivAt_re a z)

lemma continuousOn_comp_re {f : ℝ → ℝ} (hf : ContinuousOn f (Iio 1)) : ContinuousOn (fun z => f (re z)) {1}ᶜ :=
  hf.comp continuous_re.continuousOn fun _ hz => re_lt hz

end S3

end QOU.FluidDynamics
