import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import MathlibExt.TwistorFrame

/-!
# `Sp(2)` on `ℂ⁴`

A quaternion `q` is `z + j w` with `z = cz q` and `w = cw q` in `ℂ`. So `ℍ²` is `ℂ⁴`, with the
scalars on the right, and an element `g` of `Sp(2)` is a complex linear map `lin4 g` of `ℂ⁴`. It
preserves the alternating form `om` (`om_lin4`) and commutes with `jhat` (`lin4_jhat`). These are
the hypotheses of `MathlibExt.TwistorFrame`.

`mem_of_col`: an element of `Sp(2)` whose first column is a complex multiple of the first basis
vector is in `U(1)Sp(1)`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion

open MathlibExt.TwistorFrame

/-- The vectors of `ℂ⁴`. -/
abbrev C4 := Fin 4 → ℂ

/-- The first complex coordinate of a quaternion. -/
def cz (q : ℍ[ℝ]) : ℂ := ⟨q.re, q.imI⟩

/-- The second complex coordinate of a quaternion. -/
def cw (q : ℍ[ℝ]) : ℂ := ⟨q.imJ, -q.imK⟩

/-- The quaternion `z + j w`. -/
def ofCC (z w : ℂ) : ℍ[ℝ] := ⟨z.re, z.im, w.re, -w.im⟩

theorem cz_ofCC (z w : ℂ) : cz (ofCC z w) = z := rfl

theorem cw_ofCC (z w : ℂ) : cw (ofCC z w) = w := Complex.ext rfl (neg_neg _)

theorem cc_ext {p q : ℍ[ℝ]} (h1 : cz p = cz q) (h2 : cw p = cw q) : p = q := by
  have a := Complex.ext_iff.mp h1
  have b := Complex.ext_iff.mp h2
  exact QuaternionAlgebra.ext a.1 a.2 b.1 (neg_inj.mp b.2)

theorem cz_one : cz (1 : ℍ[ℝ]) = 1 := Complex.ext rfl rfl

theorem cw_one : cw (1 : ℍ[ℝ]) = 0 := Complex.ext rfl neg_zero

theorem cz_zero : cz (0 : ℍ[ℝ]) = 0 := Complex.ext rfl rfl

theorem cw_zero : cw (0 : ℍ[ℝ]) = 0 := Complex.ext rfl neg_zero

theorem cz_add (p q : ℍ[ℝ]) : cz (p + q) = cz p + cz q := rfl

theorem cw_add (p q : ℍ[ℝ]) : cw (p + q) = cw p + cw q :=
  Complex.ext rfl (by simp [cw]; ring)

theorem cz_mul (p q : ℍ[ℝ]) : cz (p * q) = cz p * cz q - star (cw p) * cw q := by
  apply Complex.ext <;> simp [cz, cw] <;> ring

theorem cw_mul (p q : ℍ[ℝ]) : cw (p * q) = star (cz p) * cw q + cw p * cz q := by
  apply Complex.ext <;> simp [cz, cw] <;> ring

theorem cz_star (p : ℍ[ℝ]) : cz (star p) = star (cz p) := by
  apply Complex.ext <;> simp [cz]

theorem cw_star (p : ℍ[ℝ]) : cw (star p) = -cw p := by
  apply Complex.ext <;> simp [cw]

/-- The complex linear map of an element of `Sp(2)`. -/
def lin4 (g : Sp2) : C4 →ₗ[ℂ] C4 where
  toFun x := ![cz (g.1 0 0) * x 0 - star (cw (g.1 0 0)) * x 1 +
      (cz (g.1 0 1) * x 2 - star (cw (g.1 0 1)) * x 3),
    star (cz (g.1 0 0)) * x 1 + cw (g.1 0 0) * x 0 +
      (star (cz (g.1 0 1)) * x 3 + cw (g.1 0 1) * x 2),
    cz (g.1 1 0) * x 0 - star (cw (g.1 1 0)) * x 1 +
      (cz (g.1 1 1) * x 2 - star (cw (g.1 1 1)) * x 3),
    star (cz (g.1 1 0)) * x 1 + cw (g.1 1 0) * x 0 +
      (star (cz (g.1 1 1)) * x 3 + cw (g.1 1 1) * x 2)]
  map_add' x y := by refine funext4 ?_ ?_ ?_ ?_ <;> simp <;> ring
  map_smul' c x := by refine funext4 ?_ ?_ ?_ ?_ <;> simp <;> ring

theorem lin4_0 (g : Sp2) (x : C4) : lin4 g x 0 = cz (g.1 0 0) * x 0 - star (cw (g.1 0 0)) * x 1 +
      (cz (g.1 0 1) * x 2 - star (cw (g.1 0 1)) * x 3) := rfl

theorem lin4_1 (g : Sp2) (x : C4) : lin4 g x 1 = star (cz (g.1 0 0)) * x 1 + cw (g.1 0 0) * x 0 +
      (star (cz (g.1 0 1)) * x 3 + cw (g.1 0 1) * x 2) := rfl

theorem lin4_2 (g : Sp2) (x : C4) : lin4 g x 2 = cz (g.1 1 0) * x 0 - star (cw (g.1 1 0)) * x 1 +
      (cz (g.1 1 1) * x 2 - star (cw (g.1 1 1)) * x 3) := rfl

theorem lin4_3 (g : Sp2) (x : C4) : lin4 g x 3 = star (cz (g.1 1 0)) * x 1 + cw (g.1 1 0) * x 0 +
      (star (cz (g.1 1 1)) * x 3 + cw (g.1 1 1) * x 2) := rfl

theorem lin4_jhat (g : Sp2) (x : C4) : lin4 g (jhat x) = jhat (lin4 g x) := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [lin4, jhat] <;> ring

theorem entry_mul (g h : Sp2) (i j : Fin 2) :
    (g * h).1 i j = g.1 i 0 * h.1 0 j + g.1 i 1 * h.1 1 j :=
  Fin.sum_univ_two fun k => g.1 i k * h.1 k j

theorem lin4_mul (g h : Sp2) (x : C4) : lin4 (g * h) x = lin4 g (lin4 h x) := by
  refine funext4 ?_ ?_ ?_ ?_ <;>
    simp only [lin4_0, lin4_1, lin4_2, lin4_3, entry_mul, cz_add, cw_add, cz_mul, cw_mul, star_add,
      star_sub, star_mul', star_star] <;> ring

theorem star_mul_entry (g : Sp2) (i j : Fin 2) :
    star (g.1 0 i) * g.1 0 j + star (g.1 1 i) * g.1 1 j = if i = j then 1 else 0 := by
  have h : star g.1 * g.1 = 1 := (Unitary.mem_iff.1 g.2).1
  exact (Fin.sum_univ_two fun k => star (g.1 k i) * g.1 k j).symm.trans
    (congrFun (congrFun h i) j)

/-- **`Sp(2)` preserves the alternating form.** -/
theorem om_lin4 (g : Sp2) (x y : C4) : om (lin4 g x) (lin4 g y) = om x y := by
  have hz (i j : Fin 2) := congrArg cz (star_mul_entry g i j)
  have hw (i j : Fin 2) := congrArg cw (star_mul_entry g i j)
  simp only [cz_add, cw_add, cz_mul, cw_mul, cz_star, cw_star, star_star, star_neg] at hz hw
  have z00 := hz 0 0
  have z01 := hz 0 1
  have z10 := hz 1 0
  have z11 := hz 1 1
  have w00 := hw 0 0
  have w01 := hw 0 1
  have w10 := hw 1 0
  have w11 := hw 1 1
  simp only [if_pos, zero_ne_one, one_ne_zero, reduceIte, cz_one, cw_one, cz_zero, cw_zero]
    at z00 z01 z10 z11 w00 w01 w10 w11
  have s01 := congrArg star w01
  simp only [star_add, star_mul', star_neg, star_zero] at s01
  simp only [om, lin4_0, lin4_1, lin4_2, lin4_3]
  linear_combination (x 0 * y 1 - x 1 * y 0) * z00 + (x 2 * y 3 - x 3 * y 2) * z11 +
    (x 2 * y 1 - x 1 * y 2) * z01 + (x 0 * y 3 - x 3 * y 0) * z10 +
    (x 0 * y 2 - x 2 * y 0) * w01 + (x 1 * y 3 - x 3 * y 1) * s01

theorem lin4_one (x : C4) : lin4 1 x = x := by
  have e (i j : Fin 2) : (1 : Sp2).1 i j = if i = j then 1 else 0 := rfl
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [lin4, e, cz_one, cw_one, cz_zero, cw_zero]

theorem lin4_inv (g : Sp2) (x : C4) : lin4 g⁻¹ (lin4 g x) = x := by
  rw [← lin4_mul, inv_mul_cancel, lin4_one]

/-! ## The first column -/

/-- The first column, as a vector of `ℂ⁴`. -/
def col4 (g : Sp2) : C4 := ![cz (g.1 0 0), cw (g.1 0 0), cz (g.1 1 0), cw (g.1 1 0)]

theorem col4_eq (g : Sp2) : col4 g = lin4 g ![1, 0, 0, 0] := by
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [lin4, col4]

theorem col4_mul (g h : Sp2) : col4 (g * h) = lin4 g (col4 h) := by
  rw [col4_eq, lin4_mul, ← col4_eq]

theorem col4_norm (g : Sp2) : om (col4 g) (jhat (col4 g)) = 1 := by
  rw [col4_eq, ← lin4_jhat, om_lin4]; simp [om, jhat]

theorem col4_mem {g : Sp2} (h : g ∈ U1Sp1) : col4 g = cz (g.1 0 0) • ![1, 0, 0, 0] := by
  obtain ⟨-, h2, h3, h4⟩ := h
  have e : cw (g.1 0 0) = 0 := Complex.ext h3 (by simp [cw, h4])
  refine funext4 ?_ ?_ ?_ ?_ <;> simp [col4, h2, e, cz_zero, cw_zero]

/-- An element whose first column is in the first axis is in the stabiliser. -/
theorem mem_of_col {g : Sp2} {a : ℂ} (h : col4 g = a • ![1, 0, 0, 0]) : g ∈ U1Sp1 := by
  have h1 : cw (g.1 0 0) = 0 := (congrFun h 1).trans (by simp)
  have h2 : cz (g.1 1 0) = 0 := (congrFun h 2).trans (by simp)
  have h3 : cw (g.1 1 0) = 0 := (congrFun h 3).trans (by simp)
  have e10 : g.1 1 0 = 0 := cc_ext (h2.trans cz_zero.symm) (h3.trans cw_zero.symm)
  have a0 := star_mul_entry g 0 0
  have a1 := star_mul_entry g 0 1
  rw [e10, star_zero, zero_mul, add_zero, if_pos rfl] at a0
  rw [e10, star_zero, zero_mul, add_zero, if_neg zero_ne_one] at a1
  have h5 := Complex.ext_iff.mp h1
  refine ⟨?_, e10, h5.1, neg_eq_zero.mp h5.2⟩
  refine (mul_eq_zero.mp a1).resolve_left fun h0 => ?_
  rw [h0, zero_mul] at a0
  exact zero_ne_one a0

/-- Two elements with proportional first columns are over one point. -/
theorem inv_mul_mem {g h : Sp2} {a : ℂ} (h0 : col4 h = a • col4 g) : g⁻¹ * h ∈ U1Sp1 := by
  refine mem_of_col (a := a) ?_
  rw [col4_mul, h0, map_smul, col4_eq g, lin4_inv]

theorem col4_mul_mem (g : Sp2) {t : Sp2} (ht : t ∈ U1Sp1) :
    col4 (g * t) = cz (t.1 0 0) • col4 g ∧ cz (t.1 0 0) * star (cz (t.1 0 0)) = 1 := by
  refine ⟨by rw [col4_mul, col4_mem ht, map_smul, ← col4_eq], ?_⟩
  have h := col4_norm t
  rw [col4_mem ht] at h
  simpa [om, jhat] using h

end QOU.Eightfold.ButruilleNK.Twistor
