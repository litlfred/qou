import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates

Archimedean step: T2 derivatives and norms of cross products

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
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

lemma cross_apply3 (u v : EuclideanSpace ℝ (Fin 3)) (i : Fin 3) : cross u v i = u (i + 1) * v (i + 2) - u (i + 2) * v (i + 1) := by
  rw [cross_eq]; fin_cases i <;> simp

lemma bas_apply (a i : Fin 3) : bas a i = if i = a then 1 else 0 := by simp [bas]

lemma inner3 (a b : EuclideanSpace ℝ (Fin 3)) : inner ℝ a b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by
  rw [PiLp.inner_apply, Fin.sum_univ_three]; simp; ring

lemma continuous_crossC {X : Type*} [TopologicalSpace X] {f g : X → EuclideanSpace ℝ (Fin 3)} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun z => cross (f z) (g z) := continuous_cross.comp (hf.prodMk hg)

lemma norm_cross_le (u v : EuclideanSpace ℝ (Fin 3)) : ‖cross u v‖ ≤ ‖u‖ * ‖v‖ := by
  refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
  rw [mul_pow, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3]
  simp only [cross_apply3]
  simp
  nlinarith [sq_nonneg (u 0 * v 0 + u 1 * v 1 + u 2 * v 2)]

lemma norm_cross_sq (u v : EuclideanSpace ℝ (Fin 3)) : ‖cross u v‖ ^ 2 = ‖u‖ ^ 2 * ‖v‖ ^ 2 - (inner ℝ u v : ℝ) ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3, inner3]
  simp only [cross_apply3]
  simp
  ring

end QOU.FluidDynamics
