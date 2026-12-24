import BraidKnotOctonion.GeneratedCertified
import BraidKnotOctonion.GeneratedCusp

/-!
# Shape fields of `4_1`, `5_2`, `6_1`, `7_2`: edge and cusp equations

Backing for `prop:hyperbolic-knot-shape-fields`.  Proved: at every complex root `t` of the
tabulated polynomial `P`, the shapes `z_j = Q_j(t)` avoid `0, 1` and satisfy every edge equation
and both cusp equations of the triangulation. A cusp equation is `∏ z_j^a (z_j')^b (z_j'')^c = 1`
with integer exponents, stated with integer powers (`SatisfiesCuspEquation`). NOT proved here:
that each `P` is irreducible over `ℚ`, and the discriminants.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/hyperbolic-knot-shape-fields.md
-/

set_option linter.unusedSimpArgs false

namespace QOU.MassTheory.Backing.HyperbolicKnotShapeFields

open QOU.Knot QOU.Knot.FlatTet

/-- The cusp (completeness) equation with integer exponent row `e`: `e j k` is the exponent of
the `k`-th edge parameter `z, z' = 1/(1-z), z'' = 1 - 1/z` of tetrahedron `j`. -/
def SatisfiesCuspEquation {n : ℕ} (T : ShapedTriangulation n) (e : Fin n → Fin 3 → ℤ) : Prop :=
  ∏ j, ∏ k, (T.tet j).param k ^ e j k = 1

theorem param_two_eq {z : ℂ} (h : z ≠ 0) : 1 - 1 / z = (z - 1) * z⁻¹ := by
  rw [sub_mul, mul_inv_cancel₀ h, one_mul, one_div]

theorem eq_one_of_cleared {A N D : ℂ} (hA : A = N * D⁻¹) (hD : D ≠ 0) (h : N = D) : A = 1 := by
  rw [hA, h, mul_inv_cancel₀ hD]

/-- **The two cusp equations of `4_1`**, at every root of the shape-field polynomial. -/
theorem cusp41 {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0) :
    SatisfiesCuspEquation (GeneratedCertified.Cert41.triangulation ht)
        ![![1, 0, 0], ![0, 0, -1]] ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert41.triangulation ht)
        ![![1, 1, 1], ![1, -1, -3]] := by
  have a0 := GeneratedGluing.K41.z0_ne_zero ht
  have b0 := GeneratedGluing.K41.one_sub_z0_ne_zero ht
  have c0 : GeneratedGluing.K41.z0 t - 1 ≠ 0 := fun h => b0 (by linear_combination -h)
  have a1 := GeneratedGluing.K41.z1_ne_zero ht
  have b1 := GeneratedGluing.K41.one_sub_z1_ne_zero ht
  have c1 : GeneratedGluing.K41.z1 t - 1 ≠ 0 := fun h => b1 (by linear_combination -h)
  constructor
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp41.cusp_0 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert41.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1]
      generalize 1 - GeneratedGluing.K41.z0 t = u0
      generalize GeneratedGluing.K41.z0 t - 1 = w0
      generalize GeneratedGluing.K41.z0 t = x0
      generalize 1 - GeneratedGluing.K41.z1 t = u1
      generalize GeneratedGluing.K41.z1 t - 1 = w1
      generalize GeneratedGluing.K41.z1 t = x1
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1]
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp41.cusp_1 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert41.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1]
      generalize 1 - GeneratedGluing.K41.z0 t = u0
      generalize GeneratedGluing.K41.z0 t - 1 = w0
      generalize GeneratedGluing.K41.z0 t = x0
      generalize 1 - GeneratedGluing.K41.z1 t = u1
      generalize GeneratedGluing.K41.z1 t - 1 = w1
      generalize GeneratedGluing.K41.z1 t = x1
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1]

/-- **The two cusp equations of `5_2`**, at every root of the shape-field polynomial. -/
theorem cusp52 {t : ℂ} (ht : GeneratedGluing.K52.minpoly t = 0) :
    SatisfiesCuspEquation (GeneratedCertified.Cert52.triangulation ht)
        ![![-1, 0, 0], ![0, 0, 1], ![0, 0, 0]] ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert52.triangulation ht)
        ![![2, 0, -3], ![1, 0, -2], ![0, 0, 1]] := by
  have a0 := GeneratedGluing.K52.z0_ne_zero ht
  have b0 := GeneratedGluing.K52.one_sub_z0_ne_zero ht
  have c0 : GeneratedGluing.K52.z0 t - 1 ≠ 0 := fun h => b0 (by linear_combination -h)
  have a1 := GeneratedGluing.K52.z1_ne_zero ht
  have b1 := GeneratedGluing.K52.one_sub_z1_ne_zero ht
  have c1 : GeneratedGluing.K52.z1 t - 1 ≠ 0 := fun h => b1 (by linear_combination -h)
  have a2 := GeneratedGluing.K52.z2_ne_zero ht
  have b2 := GeneratedGluing.K52.one_sub_z2_ne_zero ht
  have c2 : GeneratedGluing.K52.z2 t - 1 ≠ 0 := fun h => b2 (by linear_combination -h)
  constructor
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp52.cusp_0 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert52.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2]
      generalize 1 - GeneratedGluing.K52.z0 t = u0
      generalize GeneratedGluing.K52.z0 t - 1 = w0
      generalize GeneratedGluing.K52.z0 t = x0
      generalize 1 - GeneratedGluing.K52.z1 t = u1
      generalize GeneratedGluing.K52.z1 t - 1 = w1
      generalize GeneratedGluing.K52.z1 t = x1
      generalize 1 - GeneratedGluing.K52.z2 t = u2
      generalize GeneratedGluing.K52.z2 t - 1 = w2
      generalize GeneratedGluing.K52.z2 t = x2
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2]
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp52.cusp_1 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert52.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2]
      generalize 1 - GeneratedGluing.K52.z0 t = u0
      generalize GeneratedGluing.K52.z0 t - 1 = w0
      generalize GeneratedGluing.K52.z0 t = x0
      generalize 1 - GeneratedGluing.K52.z1 t = u1
      generalize GeneratedGluing.K52.z1 t - 1 = w1
      generalize GeneratedGluing.K52.z1 t = x1
      generalize 1 - GeneratedGluing.K52.z2 t = u2
      generalize GeneratedGluing.K52.z2 t - 1 = w2
      generalize GeneratedGluing.K52.z2 t = x2
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2]

/-- **The two cusp equations of `6_1`**, at every root of the shape-field polynomial. -/
theorem cusp61 {t : ℂ} (ht : GeneratedGluing.K61.minpoly t = 0) :
    SatisfiesCuspEquation (GeneratedCertified.Cert61.triangulation ht)
        ![![-1, 0, 0], ![0, 0, 1], ![0, 0, 0], ![0, 0, 0]] ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert61.triangulation ht)
        ![![-1, 1, 0], ![0, 1, 1], ![0, -1, 0], ![0, 0, -2]] := by
  have a0 := GeneratedGluing.K61.z0_ne_zero ht
  have b0 := GeneratedGluing.K61.one_sub_z0_ne_zero ht
  have c0 : GeneratedGluing.K61.z0 t - 1 ≠ 0 := fun h => b0 (by linear_combination -h)
  have a1 := GeneratedGluing.K61.z1_ne_zero ht
  have b1 := GeneratedGluing.K61.one_sub_z1_ne_zero ht
  have c1 : GeneratedGluing.K61.z1 t - 1 ≠ 0 := fun h => b1 (by linear_combination -h)
  have a2 := GeneratedGluing.K61.z2_ne_zero ht
  have b2 := GeneratedGluing.K61.one_sub_z2_ne_zero ht
  have c2 : GeneratedGluing.K61.z2 t - 1 ≠ 0 := fun h => b2 (by linear_combination -h)
  have a3 := GeneratedGluing.K61.z3_ne_zero ht
  have b3 := GeneratedGluing.K61.one_sub_z3_ne_zero ht
  have c3 : GeneratedGluing.K61.z3 t - 1 ≠ 0 := fun h => b3 (by linear_combination -h)
  constructor
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp61.cusp_0 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert61.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2, param_two_eq a3]
      generalize 1 - GeneratedGluing.K61.z0 t = u0
      generalize GeneratedGluing.K61.z0 t - 1 = w0
      generalize GeneratedGluing.K61.z0 t = x0
      generalize 1 - GeneratedGluing.K61.z1 t = u1
      generalize GeneratedGluing.K61.z1 t - 1 = w1
      generalize GeneratedGluing.K61.z1 t = x1
      generalize 1 - GeneratedGluing.K61.z2 t = u2
      generalize GeneratedGluing.K61.z2 t - 1 = w2
      generalize GeneratedGluing.K61.z2 t = x2
      generalize 1 - GeneratedGluing.K61.z3 t = u3
      generalize GeneratedGluing.K61.z3 t - 1 = w3
      generalize GeneratedGluing.K61.z3 t = x3
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2, a3, b3, c3]
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp61.cusp_1 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert61.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2, param_two_eq a3]
      generalize 1 - GeneratedGluing.K61.z0 t = u0
      generalize GeneratedGluing.K61.z0 t - 1 = w0
      generalize GeneratedGluing.K61.z0 t = x0
      generalize 1 - GeneratedGluing.K61.z1 t = u1
      generalize GeneratedGluing.K61.z1 t - 1 = w1
      generalize GeneratedGluing.K61.z1 t = x1
      generalize 1 - GeneratedGluing.K61.z2 t = u2
      generalize GeneratedGluing.K61.z2 t - 1 = w2
      generalize GeneratedGluing.K61.z2 t = x2
      generalize 1 - GeneratedGluing.K61.z3 t = u3
      generalize GeneratedGluing.K61.z3 t - 1 = w3
      generalize GeneratedGluing.K61.z3 t = x3
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2, a3, b3, c3]

/-- **The two cusp equations of `7_2`**, at every root of the shape-field polynomial. -/
theorem cusp72 {t : ℂ} (ht : GeneratedGluing.K72.minpoly t = 0) :
    SatisfiesCuspEquation (GeneratedCertified.Cert72.triangulation ht)
        ![![0, 0, 0], ![-1, 0, 0], ![0, 1, 0], ![0, 0, 0]] ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert72.triangulation ht)
        ![![0, -2, -1], ![-2, 2, 2], ![0, 3, -2], ![0, 0, 0]] := by
  have a0 := GeneratedGluing.K72.z0_ne_zero ht
  have b0 := GeneratedGluing.K72.one_sub_z0_ne_zero ht
  have c0 : GeneratedGluing.K72.z0 t - 1 ≠ 0 := fun h => b0 (by linear_combination -h)
  have a1 := GeneratedGluing.K72.z1_ne_zero ht
  have b1 := GeneratedGluing.K72.one_sub_z1_ne_zero ht
  have c1 : GeneratedGluing.K72.z1 t - 1 ≠ 0 := fun h => b1 (by linear_combination -h)
  have a2 := GeneratedGluing.K72.z2_ne_zero ht
  have b2 := GeneratedGluing.K72.one_sub_z2_ne_zero ht
  have c2 : GeneratedGluing.K72.z2 t - 1 ≠ 0 := fun h => b2 (by linear_combination -h)
  have a3 := GeneratedGluing.K72.z3_ne_zero ht
  have b3 := GeneratedGluing.K72.one_sub_z3_ne_zero ht
  have c3 : GeneratedGluing.K72.z3 t - 1 ≠ 0 := fun h => b3 (by linear_combination -h)
  constructor
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp72.cusp_0 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert72.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2, param_two_eq a3]
      generalize 1 - GeneratedGluing.K72.z0 t = u0
      generalize GeneratedGluing.K72.z0 t - 1 = w0
      generalize GeneratedGluing.K72.z0 t = x0
      generalize 1 - GeneratedGluing.K72.z1 t = u1
      generalize GeneratedGluing.K72.z1 t - 1 = w1
      generalize GeneratedGluing.K72.z1 t = x1
      generalize 1 - GeneratedGluing.K72.z2 t = u2
      generalize GeneratedGluing.K72.z2 t - 1 = w2
      generalize GeneratedGluing.K72.z2 t = x2
      generalize 1 - GeneratedGluing.K72.z3 t = u3
      generalize GeneratedGluing.K72.z3 t - 1 = w3
      generalize GeneratedGluing.K72.z3 t = x3
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2, a3, b3, c3]
  · refine eq_one_of_cleared ?_ ?_ (GeneratedCusp.Cusp72.cusp_1 ht)
    · simp only [SatisfiesCuspEquation, GeneratedCertified.Cert72.triangulation, Shape.param,
        Fin.prod_univ_succ, Fin.prod_univ_zero, Matrix.cons_val_zero, Matrix.cons_val_succ,
        Fin.succ_zero_eq_one, Fin.succ_one_eq_two, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.head_cons, param_two_eq a0, param_two_eq a1, param_two_eq a2, param_two_eq a3]
      generalize 1 - GeneratedGluing.K72.z0 t = u0
      generalize GeneratedGluing.K72.z0 t - 1 = w0
      generalize GeneratedGluing.K72.z0 t = x0
      generalize 1 - GeneratedGluing.K72.z1 t = u1
      generalize GeneratedGluing.K72.z1 t - 1 = w1
      generalize GeneratedGluing.K72.z1 t = x1
      generalize 1 - GeneratedGluing.K72.z2 t = u2
      generalize GeneratedGluing.K72.z2 t - 1 = w2
      generalize GeneratedGluing.K72.z2 t = x2
      generalize 1 - GeneratedGluing.K72.z3 t = u3
      generalize GeneratedGluing.K72.z3 t - 1 = w3
      generalize GeneratedGluing.K72.z3 t = x3
      simp only [zpow_neg, zpow_zero, zpow_one, zpow_ofNat, one_mul, mul_one, one_div, mul_pow,
        mul_inv, inv_pow, inv_inv, inv_one]
      ring
    · simp [a0, b0, c0, a1, b1, c1, a2, b2, c2, a3, b3, c3]

/-- The `4_1` cusp equations, exponent rows `[1,0,0, 0,0,-1]` and `[1,1,1, 1,-1,-3]`. -/
theorem fig8_cusp {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0) :
    let T := GeneratedCertified.Cert41.triangulation ht
    (T.tet 0).param 0 * ((T.tet 1).param 2)⁻¹ = 1
    ∧ (T.tet 0).param 0 * (T.tet 0).param 1 * (T.tet 0).param 2 * (T.tet 1).param 0
        * ((T.tet 1).param 1)⁻¹ * ((T.tet 1).param 2 ^ 3)⁻¹ = 1 := by
  intro T
  have h0 : t ≠ 0 := by
    have := GeneratedGluing.K41.z0_ne_zero ht; simpa [GeneratedGluing.K41.z0] using this
  have hp : t ^ 2 - t + 1 = 0 := by
    simp only [GeneratedGluing.K41.minpoly] at ht; linear_combination ht
  simp only [T, GeneratedCertified.Cert41.triangulation, Shape.param_zero, Shape.param_one,
    Shape.param_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    GeneratedGluing.K41.z0, GeneratedGluing.K41.z1, one_mul]
  have i1 : 1 / t = 1 - t := by
    rw [one_div]; exact inv_eq_of_mul_eq_one_right (by linear_combination -hp)
  have i2 : 1 / (1 - t) = t := by
    rw [one_div]; exact inv_eq_of_mul_eq_one_right (by linear_combination -hp)
  have i3 : (1 : ℂ) - (1 - t) = t := by ring
  have e : t * t⁻¹ = 1 := mul_inv_cancel₀ h0
  rw [i1, i2, i3, ← inv_pow]
  exact ⟨e, by linear_combination (t ^ 3 * t⁻¹ ^ 3 + t ^ 2 * t⁻¹ ^ 2 + t * t⁻¹ + 1) * e⟩

/-- Edge equations for the four tabulated knots, at every root. -/
theorem hyperbolic_knot_shape_fields_edges :
    (∀ {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0),
      (GeneratedCertified.Cert41.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert41.gluing)
    ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K52.minpoly t = 0),
      (GeneratedCertified.Cert52.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert52.gluing)
    ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K61.minpoly t = 0),
      (GeneratedCertified.Cert61.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert61.gluing)
    ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K72.minpoly t = 0),
      (GeneratedCertified.Cert72.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert72.gluing) :=
  ⟨fun ht => GeneratedCertified.Cert41.satisfiesEdgeEquations ht,
    fun ht => GeneratedCertified.Cert52.satisfiesEdgeEquations ht,
    fun ht => GeneratedCertified.Cert61.satisfiesEdgeEquations ht,
    fun ht => GeneratedCertified.Cert72.satisfiesEdgeEquations ht⟩

/-- **`prop:hyperbolic-knot-shape-fields`** as stated: at every complex root of the tabulated
polynomial, all edge equations and both cusp equations of `4_1`, `5_2`, `6_1`, `7_2` hold. -/
theorem hyperbolic_knot_shape_fields :
    (∀ {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0),
      (GeneratedCertified.Cert41.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert41.gluing ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert41.triangulation ht)
          ![![1, 0, 0], ![0, 0, -1]] ∧
        SatisfiesCuspEquation (GeneratedCertified.Cert41.triangulation ht)
          ![![1, 1, 1], ![1, -1, -3]]) ∧
    (∀ {t : ℂ} (ht : GeneratedGluing.K52.minpoly t = 0),
      (GeneratedCertified.Cert52.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert52.gluing ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert52.triangulation ht)
          ![![-1, 0, 0], ![0, 0, 1], ![0, 0, 0]] ∧
        SatisfiesCuspEquation (GeneratedCertified.Cert52.triangulation ht)
          ![![2, 0, -3], ![1, 0, -2], ![0, 0, 1]]) ∧
    (∀ {t : ℂ} (ht : GeneratedGluing.K61.minpoly t = 0),
      (GeneratedCertified.Cert61.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert61.gluing ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert61.triangulation ht)
          ![![-1, 0, 0], ![0, 0, 1], ![0, 0, 0], ![0, 0, 0]] ∧
        SatisfiesCuspEquation (GeneratedCertified.Cert61.triangulation ht)
          ![![-1, 1, 0], ![0, 1, 1], ![0, -1, 0], ![0, 0, -2]]) ∧
    (∀ {t : ℂ} (ht : GeneratedGluing.K72.minpoly t = 0),
      (GeneratedCertified.Cert72.triangulation ht).SatisfiesEdgeEquations
        GeneratedCertified.Cert72.gluing ∧
      SatisfiesCuspEquation (GeneratedCertified.Cert72.triangulation ht)
          ![![0, 0, 0], ![-1, 0, 0], ![0, 1, 0], ![0, 0, 0]] ∧
        SatisfiesCuspEquation (GeneratedCertified.Cert72.triangulation ht)
          ![![0, -2, -1], ![-2, 2, 2], ![0, 3, -2], ![0, 0, 0]]) :=
  ⟨fun ht => ⟨GeneratedCertified.Cert41.satisfiesEdgeEquations ht, cusp41 ht⟩,
    fun ht => ⟨GeneratedCertified.Cert52.satisfiesEdgeEquations ht, cusp52 ht⟩,
    fun ht => ⟨GeneratedCertified.Cert61.satisfiesEdgeEquations ht, cusp61 ht⟩,
    fun ht => ⟨GeneratedCertified.Cert72.satisfiesEdgeEquations ht, cusp72 ht⟩⟩

end QOU.MassTheory.Backing.HyperbolicKnotShapeFields
