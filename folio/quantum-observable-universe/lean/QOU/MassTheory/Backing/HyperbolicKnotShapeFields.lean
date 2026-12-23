import BraidKnotOctonion.GeneratedCertified

/-!
# Shape fields of `4_1`, `5_2`, `6_1`, `7_2`: edge equations and the `4_1` cusp

PARTIAL backing for `prop:hyperbolic-knot-shape-fields`.  Proved: at every complex root `t` of
the tabulated polynomial `P`, the shapes `z_j = Q_j(t)` avoid `0, 1` and satisfy every edge
equation of the triangulation; for `4_1` both cusp equations hold in product form (with the
negative exponents as inverses).  NOT proved here: that each `P` is irreducible over `ℚ`
(the "minimal polynomial" column) and the discriminants.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/hyperbolic-knot-shape-fields.md
-/

namespace QOU.MassTheory.Backing.HyperbolicKnotShapeFields

open QOU.Knot QOU.Knot.FlatTet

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
polynomial, the edge equations of `4_1`, `5_2`, `6_1`, `7_2` hold, and both `4_1` cusp equations
hold. -/
theorem hyperbolic_knot_shape_fields :
    ((∀ {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0),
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
        GeneratedCertified.Cert72.gluing))
    ∧ (∀ {t : ℂ} (ht : GeneratedGluing.K41.minpoly t = 0),
      let T := GeneratedCertified.Cert41.triangulation ht
      (T.tet 0).param 0 * ((T.tet 1).param 2)⁻¹ = 1
      ∧ (T.tet 0).param 0 * (T.tet 0).param 1 * (T.tet 0).param 2 * (T.tet 1).param 0
          * ((T.tet 1).param 1)⁻¹ * ((T.tet 1).param 2 ^ 3)⁻¹ = 1) :=
  ⟨hyperbolic_knot_shape_fields_edges, fun ht => fig8_cusp ht⟩

end QOU.MassTheory.Backing.HyperbolicKnotShapeFields
