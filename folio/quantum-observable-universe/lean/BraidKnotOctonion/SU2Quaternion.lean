import BraidKnotOctonion.SpecialUnitaryTwoCoordinates

/-!
# `SU(2)` as the unit quaternions

A quaternion is a pair `(r, v)` of a real number and a vector of `ℝ³`. The left multiplication
`lmul x` is linear, and `lmul (lmul x y) = lmul x ∘ lmul y`. An element `p` of `SU(2)` is the unit
quaternion `quat p = (re p, im p)`, and each unit quaternion comes from an element of `SU(2)`
(`exists_quat`). The left multiplications by the vectors `(0, w)` are a Lie algebra with the bracket
`2 v × w` (`lmul_bracket`). They are skew for the norm (`lmul_skew`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace QOU.Eightfold.ButruilleNK.SU2

/-- The quaternions as pairs. -/
abbrev Quat : Type := ℝ × (Fin 3 → ℝ)

/-- The scalar product of `ℝ³`. -/
theorem dotV (x y : Fin 3 → ℝ) : dotProduct x y = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 :=
  Fin.sum_univ_three fun i => x i * y i

theorem quat_ext {x y : Quat} (h : x.1 = y.1) (h0 : x.2 0 = y.2 0) (h1 : x.2 1 = y.2 1)
    (h2 : x.2 2 = y.2 2) : x = y := by
  refine Prod.ext h (funext fun i => ?_)
  fin_cases i <;> assumption

/-- The product of two quaternions. -/
def qmul (x y : Quat) : Quat := (x.1 * y.1 - (x.2 0 * y.2 0 + x.2 1 * y.2 1 + x.2 2 * y.2 2),
  ![x.1 * y.2 0 + y.1 * x.2 0 + (x.2 1 * y.2 2 - x.2 2 * y.2 1),
    x.1 * y.2 1 + y.1 * x.2 1 + (x.2 2 * y.2 0 - x.2 0 * y.2 2),
    x.1 * y.2 2 + y.1 * x.2 2 + (x.2 0 * y.2 1 - x.2 1 * y.2 0)])

/-- The left multiplication. -/
def lmul : Quat →ₗ[ℝ] Quat →ₗ[ℝ] Quat := LinearMap.mk₂ ℝ qmul
  (fun x x' y => by refine quat_ext ?_ ?_ ?_ ?_ <;> simp [qmul] <;> ring)
  (fun c x y => by refine quat_ext ?_ ?_ ?_ ?_ <;> simp [qmul] <;> ring)
  (fun x y y' => by refine quat_ext ?_ ?_ ?_ ?_ <;> simp [qmul] <;> ring)
  (fun c x y => by refine quat_ext ?_ ?_ ?_ ?_ <;> simp [qmul] <;> ring)

theorem lmul_apply (x y : Quat) : lmul x y = qmul x y := rfl

theorem lmul_lmul (x y z : Quat) : lmul (lmul x y) z = lmul x (lmul y z) := by
  refine quat_ext ?_ ?_ ?_ ?_ <;> simp [lmul_apply, qmul] <;> ring

theorem lmul_one (y : Quat) : lmul (1, 0) y = y := by
  refine quat_ext ?_ ?_ ?_ ?_ <;> simp [lmul_apply, qmul]

theorem lmul_apply_one (x : Quat) : lmul x (1, 0) = x := by
  refine quat_ext ?_ ?_ ?_ ?_ <;> simp [lmul_apply, qmul]

/-- **The bracket of two vectors is twice the cross product.** -/
theorem lmul_bracket (v w : Fin 3 → ℝ) (z : Quat) : lmul (0, v) (lmul (0, w) z) -
    lmul (0, w) (lmul (0, v) z) = lmul (0, (2 : ℝ) • crossProduct v w) z := by
  refine quat_ext ?_ ?_ ?_ ?_ <;> simp [lmul_apply, qmul, cross_apply] <;> ring

/-- The scalar product of two quaternions. -/
def qdot (x y : Quat) : ℝ := x.1 * y.1 + (x.2 0 * y.2 0 + x.2 1 * y.2 1 + x.2 2 * y.2 2)

/-- **The left multiplication by a vector is skew.** -/
theorem lmul_skew (w : Fin 3 → ℝ) (x y : Quat) :
    qdot (lmul (0, w) x) y + qdot x (lmul (0, w) y) = 0 := by
  simp [lmul_apply, qmul, qdot]; ring

/-- The unit quaternion of an element of `SU(2)`. -/
def quat (p : SU 2) : Quat := (re p, im p)

theorem quat_mul (p q : SU 2) : quat (p * q) = lmul (quat p) (quat q) := by
  refine quat_ext ?_ ?_ ?_ ?_
  · change re (p * q) = _
    rw [re_mul, dotV]; rfl
  all_goals
    simp only [quat, im_mul, lmul_apply, qmul, cross_apply]
    simp

theorem quat_one : quat 1 = (1, 0) := Prod.ext re_one im_one

theorem exists_quat {x : Quat} (h : qdot x x = 1) : ∃ p, quat p = x :=
  by
  have h1 : x.1 * x.1 + dotProduct x.2 x.2 = 1 := by rw [dotV]; exact h
  exact ⟨mk x.1 x.2 h1, Prod.ext (re_mk _ _ h1) (im_mk _ _ h1)⟩

end QOU.Eightfold.ButruilleNK.SU2
