import BraidKnotOctonion.TwistorSymplectic

/-!
# The Lie algebra of `Sp(2)` on `ℂ⁴`

`Sp(2)` is the group of the complex linear maps of `ℂ⁴` that preserve the symplectic form `om` and
commute with the quaternionic structure `jhat` (`exists_lin4`). An infinitesimal symmetry
(`IsInfSym`) has ten real coordinates (`IsInfSym.eq_infSym`). Six of them are the entries of the
first column below the diagonal, which are the tangent vector at the base point of the twistor
space. The other four are the coordinates of the isotropy algebra `𝔲(1) ⊕ 𝔰𝔭(1)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion
open MathlibExt.TwistorFrame

/-- The basis vectors of `ℂ⁴` that generate it over the quaternions. -/
def e0 : C4 := ![1, 0, 0, 0]

@[inherit_doc e0] def e2 : C4 := ![0, 0, 1, 0]

theorem vec_eq (x : C4) : x = x 0 • e0 + x 1 • jhat e0 + (x 2 • e2 + x 3 • jhat e2) := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [e0, e2, jhat]

/-- In an algebra of finite dimension a left inverse is a right inverse. -/
theorem mul_eq_one_swap {R : Type*} [Ring R] [Algebra ℝ R] [FiniteDimensional ℝ R] {x y : R}
    (h : x * y = 1) : y * x = 1 := by
  have h1 : LinearMap.mulLeft ℝ x * LinearMap.mulLeft ℝ y = 1 := by
    ext z
    change x * (y * z) = z
    rw [← mul_assoc, h, one_mul]
  have h2 := DFunLike.congr_fun (LinearMap.mul_eq_one_comm.mp h1) 1
  change y * (x * 1) = 1 at h2
  rwa [mul_one] at h2

/-- **`Sp(2)` is the group of the linear maps that preserve `om` and commute with `jhat`.** -/
theorem exists_lin4 {B : C4 →ₗ[ℂ] C4} (h1 : ∀ x y, om (B x) (B y) = om x y)
    (h2 : ∀ x, B (jhat x) = jhat (B x)) : ∃ g : Sp2, lin4 g = B := by
  let A : Fin 2 → Fin 2 → ℍ[ℝ] := ![![ofCC (B e0 0) (B e0 1), ofCC (B e2 0) (B e2 1)],
    ![ofCC (B e0 2) (B e0 3), ofCC (B e2 2) (B e2 3)]]
  have k1 := h1 e0 (jhat e0)
  have k2 := h1 e0 (jhat e2)
  have k3 := h1 e2 (jhat e0)
  have k4 := h1 e2 (jhat e2)
  have k5 := h1 e0 e2
  have k6 := h1 e2 e0
  rw [h2] at k1 k2 k3 k4
  have ent (i j : Fin 2) :
      star (A 0 i) * A 0 j + star (A 1 i) * A 1 j = if i = j then 1 else 0 := by
    fin_cases i <;> fin_cases j <;> refine cc_ext ?_ ?_ <;>
      simp [A, cz_add, cw_add, cz_mul, cw_mul, cz_star, cw_star, cz_ofCC, cw_ofCC, cz_one, cw_one,
        cz_zero, cw_zero, om, jhat, e0, e2] at k1 k2 k3 k4 k5 k6 ⊢
    · linear_combination k1
    · ring
    · linear_combination k3
    · linear_combination k5
    · linear_combination k2
    · linear_combination k6
    · linear_combination k4
    · ring
  have hA : ∃ g : Sp2, g.1 = A := by
    refine ⟨⟨A, Unitary.mem_iff.2 ((fun e1 => ⟨e1, mul_eq_one_swap e1⟩) ?_)⟩, rfl⟩
    funext i j
    exact (Fin.sum_univ_two fun k => star (A k i) * A k j).trans (ent i j)
  obtain ⟨g, hg⟩ := hA
  refine ⟨g, LinearMap.ext fun x => ?_⟩
  rw [vec_eq x]
  simp only [map_add, map_smul, h2, lin4_jhat]
  have c0 : lin4 g e0 = B e0 := by
    refine funext4 ?_ ?_ ?_ ?_ <;> simp [lin4, hg, A, e0, cz_ofCC, cw_ofCC]
  have c2 : lin4 g e2 = B e2 := by
    refine funext4 ?_ ?_ ?_ ?_ <;> simp [lin4, hg, A, e2, cz_ofCC, cw_ofCC]
  rw [c0, c2]

/-! ## The infinitesimal symmetries -/

/-- An infinitesimal symmetry of `om` and `jhat`. -/
structure IsInfSym (a : C4 →ₗ[ℂ] C4) : Prop where
  skew : ∀ x y, om (a x) y + om x (a y) = 0
  comm : ∀ x, a (jhat x) = jhat (a x)

/-- The infinitesimal symmetry with given coordinates. -/
def infSym (r s : ℝ) (p z w q : ℂ) : C4 →ₗ[ℂ] C4 where
  toFun x := ![r * Complex.I * x 0 - star p * x 1 - star z * x 2 - star w * x 3,
    p * x 0 - r * Complex.I * x 1 + w * x 2 - z * x 3,
    z * x 0 - star w * x 1 + s * Complex.I * x 2 - star q * x 3,
    w * x 0 + star z * x 1 + q * x 2 - s * Complex.I * x 3]
  map_add' x y := by refine funext4 ?_ ?_ ?_ ?_ <;> simp <;> ring
  map_smul' c x := by refine funext4 ?_ ?_ ?_ ?_ <;> simp <;> ring

theorem isInfSym_infSym (r s : ℝ) (p z w q : ℂ) : IsInfSym (infSym r s p z w q) where
  skew x y := by simp [infSym, om]; ring
  comm x := by refine funext4 ?_ ?_ ?_ ?_ <;> simp [infSym, jhat] <;> ring

/-- **An infinitesimal symmetry has ten real coordinates.** -/
theorem IsInfSym.eq_infSym {a : C4 →ₗ[ℂ] C4} (h : IsInfSym a) :
    a = infSym (a e0 0).im (a e2 2).im (a e0 1) (a e0 2) (a e0 3) (a e2 3) := by
  have k1 := h.skew e0 (jhat e0)
  have k2 := h.skew e0 (jhat e2)
  have k4 := h.skew e2 (jhat e2)
  have k5 := h.skew e0 e2
  rw [h.comm] at k1 k2 k4
  simp [om, jhat, e0, e2] at k1 k2 k4 k5
  have im (z : ℂ) (hz : z + (starRingEnd ℂ) z = 0) : (z.im : ℂ) * Complex.I = z := by
    refine Complex.ext ?_ ?_ <;> have := congrArg Complex.re hz <;> simp at this ⊢
    linarith
  have m1 := im _ k1
  have m2 := im _ k4
  have k3 := congrArg star k2
  simp at k3
  refine LinearMap.ext fun x => ?_
  conv_lhs => rw [vec_eq x]
  simp only [map_add, map_smul, h.comm]
  have e : e0 = ![1, 0, 0, 0] := rfl
  have e' : e2 = ![0, 0, 1, 0] := rfl
  rw [← e] at k1 k2 k3 k5
  rw [← e'] at k2 k3 k4 k5
  rw [← e] at m1
  rw [← e'] at m2
  refine funext4 ?_ ?_ ?_ ?_
  · change x 0 * a e0 0 + x 1 * -starRingEnd ℂ (a e0 1) +
        (x 2 * a e2 0 + x 3 * -starRingEnd ℂ (a e2 1)) =
      (a e0 0).im * Complex.I * x 0 - starRingEnd ℂ (a e0 1) * x 1 - starRingEnd ℂ (a e0 2) * x 2 -
        starRingEnd ℂ (a e0 3) * x 3
    rw [m1]
    have := congrArg star k5
    simp at this
    linear_combination x 2 * k3 - x 3 * this
  · change x 0 * a e0 1 + x 1 * starRingEnd ℂ (a e0 0) +
        (x 2 * a e2 1 + x 3 * starRingEnd ℂ (a e2 0)) =
      a e0 1 * x 0 - (a e0 0).im * Complex.I * x 1 + a e0 3 * x 2 - a e0 2 * x 3
    rw [m1]
    linear_combination x 1 * k1 + x 2 * k5 + x 3 * k2
  · change x 0 * a e0 2 + x 1 * -starRingEnd ℂ (a e0 3) +
        (x 2 * a e2 2 + x 3 * -starRingEnd ℂ (a e2 3)) =
      a e0 2 * x 0 - starRingEnd ℂ (a e0 3) * x 1 + (a e2 2).im * Complex.I * x 2 -
        starRingEnd ℂ (a e2 3) * x 3
    rw [m2]
    ring
  · change x 0 * a e0 3 + x 1 * starRingEnd ℂ (a e0 2) +
        (x 2 * a e2 3 + x 3 * starRingEnd ℂ (a e2 2)) =
      a e0 3 * x 0 + starRingEnd ℂ (a e0 2) * x 1 + a e2 3 * x 2 - (a e2 2).im * Complex.I * x 3
    rw [m2]
    linear_combination x 3 * k4

theorem infSym_e0 (r s : ℝ) (p z w q : ℂ) : infSym r s p z w q e0 = ![r * Complex.I, p, z, w] := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [infSym, e0]

theorem infSym_e2 (r s : ℝ) (p z w q : ℂ) :
    infSym r s p z w q e2 = ![-star z, w, s * Complex.I, q] := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [infSym, e2]

/-- **An infinitesimal symmetry that is zero to first order at the base point is zero.** -/
theorem IsInfSym.eq_zero {a : C4 →ₗ[ℂ] C4} (h : IsInfSym a) (h1 : a e0 1 = 0) (h2 : a e0 2 = 0)
    (h3 : a e0 3 = 0) (hw : ∀ w : Fin 3 → ℂ, a (dZ w) 1 = a e0 0 * w 0 ∧
      a (dZ w) 2 = a e0 0 * w 1 ∧ a (dZ w) 3 = a e0 0 * w 2) : a = 0 := by
  have h4 := h.eq_infSym
  rw [h1, h2, h3] at h4
  generalize (a e0 0).im = r at h4
  generalize (a e2 2).im = s at h4
  generalize a e2 3 = q at h4
  subst h4
  have m1 := (hw ![1, 0, 0]).1
  obtain ⟨-, m2, m3⟩ := hw ![0, 1, 0]
  rw [infSym_e0] at m1 m2 m3
  have j0 : dZ ![(1 : ℂ), 0, 0] = ![0, 1, 0, 0] := by refine funext4 ?_ ?_ ?_ ?_ <;> rfl
  have j1 : dZ ![(0 : ℂ), 1, 0] = e2 := by refine funext4 ?_ ?_ ?_ ?_ <;> rfl
  rw [j1, infSym_e2] at m2 m3
  rw [j0] at m1
  simp [infSym] at m1 m2 m3
  have r0 : r = 0 := by
    have := congrArg Complex.im m1
    simp at this
    linarith
  subst r0
  have s0 : s = 0 := by simpa using m2
  subst s0 m3
  refine LinearMap.ext fun x => ?_
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [infSym]

theorem ptZ_zero : ptZ (0 : Fin 3 → ℂ) = e0 := by
  refine funext4 ?_ ?_ ?_ ?_ <;> rfl

end QOU.Eightfold.ButruilleNK.Twistor
