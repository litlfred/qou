import QOU.Transcendental.FluidDynamics.Sphere3.Metric

/-!
# The angular form of `ℝ⁴`

`det4 z u v w / |z|⁴` is the pull-back of the volume form of the unit sphere to `ℝ⁴` without the origin. It is closed: for a map `Z` of
four parameters the alternating sum of the four derivatives is `0` (`dang_closed`).

Archimedean step: T2 the closed angular form of `ℝ⁴`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

/-- The determinant of four vectors of `ℝ⁴`. -/
def det4 (a b c d : E4) : ℝ :=
  (a 0 * b 1 - a 1 * b 0) * (c 2 * d 3 - c 3 * d 2) - (a 0 * b 2 - a 2 * b 0) * (c 1 * d 3 - c 3 * d 1)
    + (a 0 * b 3 - a 3 * b 0) * (c 1 * d 2 - c 2 * d 1) + (a 1 * b 2 - a 2 * b 1) * (c 0 * d 3 - c 3 * d 0)
    - (a 1 * b 3 - a 3 * b 1) * (c 0 * d 2 - c 2 * d 0) + (a 2 * b 3 - a 3 * b 2) * (c 0 * d 1 - c 1 * d 0)

/-- The inner product of `ℝ⁴` in coordinates. -/
def dot4 (a b : E4) : ℝ := a 0 * b 0 + a 1 * b 1 + a 2 * b 2 + a 3 * b 3

lemma dot4_eq (a b : E4) : dot4 a b = inner ℝ a b := by
  simp [dot4, PiLp.inner_apply, Fin.sum_univ_four, mul_comm]

lemma dot4_self_ne {z : E4} (h : z ≠ 0) : dot4 z z ≠ 0 := by
  rw [dot4_eq]; exact inner_self_ne_zero.2 h

/-- The angular form. -/
noncomputable def ang (z u v w : E4) : ℝ := det4 z u v w / dot4 z z ^ 2

/-- The derivative of the angular form when its arguments have the derivatives `z' u' v' w'`. -/
noncomputable def dang (z u v w z' u' v' w' : E4) : ℝ :=
  (det4 z' u v w + det4 z u' v w + det4 z u v' w + det4 z u v w') / dot4 z z ^ 2 - 4 * dot4 z z' * det4 z u v w / dot4 z z ^ 3

lemma hasDerivAt_coord {f : ℝ → E4} {f' : E4} {t : ℝ} (h : HasDerivAt f f' t) (i : Fin 4) : HasDerivAt (fun s => f s i) (f' i) t :=
  (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t h

lemma hasDerivAt_dot4 {f g : ℝ → E4} {f' g' : E4} {t : ℝ} (h : HasDerivAt f f' t) (k : HasDerivAt g g' t) :
    HasDerivAt (fun s => dot4 (f s) (g s)) (dot4 f' (g t) + dot4 (f t) g') t := by
  have e := fun i => (hasDerivAt_coord h i).mul (hasDerivAt_coord k i)
  refine ((((e 0).add (e 1)).add (e 2)).add (e 3)).congr_deriv ?_
  unfold dot4; ring

/-- A minor of two vectors. -/
def minor (a b : E4) (i j : Fin 4) : ℝ := a i * b j - a j * b i

lemma hasDerivAt_minor {f g : ℝ → E4} {f' g' : E4} {t : ℝ} (h : HasDerivAt f f' t) (k : HasDerivAt g g' t) (i j : Fin 4) :
    HasDerivAt (fun s => minor (f s) (g s) i j) (minor f' (g t) i j + minor (f t) g' i j) t := by
  refine (((hasDerivAt_coord h i).mul (hasDerivAt_coord k j)).sub ((hasDerivAt_coord h j).mul (hasDerivAt_coord k i))).congr_deriv ?_
  unfold minor; ring

lemma hasDerivAt_det4 {z u v w : ℝ → E4} {z' u' v' w' : E4} {t : ℝ} (hz : HasDerivAt z z' t) (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) (hw : HasDerivAt w w' t) :
    HasDerivAt (fun s => det4 (z s) (u s) (v s) (w s))
      (det4 z' (u t) (v t) (w t) + det4 (z t) u' (v t) (w t) + det4 (z t) (u t) v' (w t) + det4 (z t) (u t) (v t) w') t := by
  have m := fun i j => hasDerivAt_minor hz hu i j
  have n := fun i j => hasDerivAt_minor hv hw i j
  have e := (((((((m 0 1).mul (n 2 3)).sub ((m 0 2).mul (n 1 3))).add ((m 0 3).mul (n 1 2))).add ((m 1 2).mul (n 0 3))).sub
    ((m 1 3).mul (n 0 2))).add ((m 2 3).mul (n 0 1)))
  refine HasDerivAt.congr_deriv (f := fun s => det4 (z s) (u s) (v s) (w s)) e ?_
  unfold det4 minor; ring

lemma hasDerivAt_ang {z u v w : ℝ → E4} {z' u' v' w' : E4} {t : ℝ} (hz : HasDerivAt z z' t) (hu : HasDerivAt u u' t)
    (hv : HasDerivAt v v' t) (hw : HasDerivAt w w' t) (h0 : z t ≠ 0) :
    HasDerivAt (fun s => ang (z s) (u s) (v s) (w s)) (dang (z t) (u t) (v t) (w t) z' u' v' w') t := by
  have h1 := dot4_self_ne h0
  refine ((hasDerivAt_det4 hz hu hv hw).div ((hasDerivAt_dot4 hz hz).pow 2) (pow_ne_zero 2 h1)).congr_deriv ?_
  have e : dot4 z' (z t) = dot4 (z t) z' := by unfold dot4; ring
  rw [dang, e]
  simp only [Pi.pow_apply]
  field_simp
  ring

/-- `|z|² det(a, b, c, d)` in terms of the inner products with `z`. -/
lemma dot4_mul_det4 (z a b c d : E4) :
    dot4 z z * det4 a b c d = dot4 z a * det4 z b c d - dot4 z b * det4 z a c d + dot4 z c * det4 z a b d - dot4 z d * det4 z a b c := by
  unfold det4 dot4; ring

/-- **The angular form is closed.** The parameters are `1, 2, 3, 4`; `zᵢ` are the first derivatives and `zᵢⱼ` the second ones. -/
lemma dang_closed {z : E4} (h : z ≠ 0) (z₁ z₂ z₃ z₄ z₁₂ z₁₃ z₁₄ z₂₃ z₂₄ z₃₄ : E4) :
    dang z z₂ z₃ z₄ z₁ z₁₂ z₁₃ z₁₄ - dang z z₁ z₃ z₄ z₂ z₁₂ z₂₃ z₂₄ + dang z z₁ z₂ z₄ z₃ z₁₃ z₂₃ z₃₄
      - dang z z₁ z₂ z₃ z₄ z₁₄ z₂₄ z₃₄ = 0 := by
  have h1 := dot4_self_ne h
  have h2 := dot4_mul_det4 z z₁ z₂ z₃ z₄
  have e1 : det4 z₂ z₁ z₃ z₄ = -det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e2 : det4 z₃ z₁ z₂ z₄ = det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e3 : det4 z₄ z₁ z₂ z₃ = -det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e4 : (det4 z z₁₂ z₃ z₄ + det4 z z₂ z₁₃ z₄ + det4 z z₂ z₃ z₁₄) - (det4 z z₁₂ z₃ z₄ + det4 z z₁ z₂₃ z₄ + det4 z z₁ z₃ z₂₄)
      + (det4 z z₁₃ z₂ z₄ + det4 z z₁ z₂₃ z₄ + det4 z z₁ z₂ z₃₄) - (det4 z z₁₄ z₂ z₃ + det4 z z₁ z₂₄ z₃ + det4 z z₁ z₂ z₃₄) = 0 := by
    unfold det4; ring
  unfold dang
  rw [e1, e2, e3]
  field_simp
  linear_combination dot4 z z * e4 + 4 * h2

end QOU.FluidDynamics.S3
