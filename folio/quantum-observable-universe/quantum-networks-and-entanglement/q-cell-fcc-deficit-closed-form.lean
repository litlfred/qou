/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm

/-!
# Content-Block Formalisation: `prop:q-cell-fcc-deficit-closed-form`

One statement for the block, each conjunct discharged by the library lemma that proves it: the
dihedral cosines from the vertex-figure formulas (`tet_dihedral_cos_eq`, `oct_dihedral_cos_eq`,
over any commutative ring), `[2]_{q²} = [3]_q − 1` and `[3]_q − 3 = h²`
(`qInt2Sq_eq_qInt3_sub_one`, `qInt3_sub_three`), the polynomial identity (`key_identity`), the
half-deficit as `π − θ_T − θ_O` (`halfDeficit_eq_pi_sub_dihedrals`, below), the deficit identity
(`one_sub_cos_half_deficit`, `one_sub_cos_half_deficit_q`), `D(3) = 32`
(`D_three`) and positivity of the deficit (`halfDeficit_q_pos`).

The vertex-figure formulas (hyperbolic law of cosines, `faceCos`; Napier's rule,
`regularPolygonAngleCos`) are cited inputs \cite{ratcliffe}, encoded as definitions. The library
defines `halfDeficit x = arccos(1/x) − arccos((x − 1)/(2x))`; `halfDeficit_eq_pi_sub_dihedrals` proves
that at `x = [3]_q` it is `π − θ_T − θ_O` for the two dihedral angles, i.e. `δ/2`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.QTetFccDeficitClosedForm

open Real

/-- The half-deficit `arccos(1/x) − arccos((x − 1)/(2x))` at `x = [3]_q` is `π − θ_T − θ_O`, where
`θ_T` and `θ_O` are the arccosines of the dihedral cosines of the vertex-figure formulas: the octahedral
cosine is `−1/x`, and `arccos(−y) = π − arccos y`. -/
theorem halfDeficit_eq_pi_sub_dihedrals (q : ℝ) (hq : q ≠ 0) :
    halfDeficit (qInt3 q) = π - arccos (tetDihedralCos (faceCos (coshEdge q)))
      - arccos (octDihedralCos (faceCos (coshEdge q))) := by
  have hu : IsUnit q := hq.isUnit
  have h2 : IsUnit (2 : ℝ) := (two_ne_zero).isUnit
  have hq1 : IsUnit (q ^ 2 + 1) := (by positivity : q ^ 2 + 1 ≠ 0).isUnit
  have h3 : IsUnit (q ^ 4 + q ^ 2 + 1) := (by positivity : q ^ 4 + q ^ 2 + 1 ≠ 0).isUnit
  rw [tet_dihedral_cos_eq q hu h2 hq1 h3, oct_dihedral_cos_eq q hu h2 hq1 h3,
    qInt2Sq_eq_qInt3_sub_one, Ring.inverse_eq_inv']
  have hneg : -1 * (qInt3 q)⁻¹ = -(1 / qInt3 q) := by ring
  have htet : (qInt3 q - 1) * (2 * qInt3 q)⁻¹ = (qInt3 q - 1) / (2 * qInt3 q) := by ring
  rw [hneg, htet, Real.arccos_neg, halfDeficit]
  ring

/-- **Closed form for the FCC edge deficit (`prop:q-cell-fcc-deficit-closed-form`).** -/
theorem q_cell_fcc_deficit_closed_form_full :
    -- The dihedral cosines, from the cited vertex-figure formulas, over any commutative ring.
    (∀ {R : Type*} [CommRing R] (q : R), IsUnit q → IsUnit (2 : R) → IsUnit (q ^ 2 + 1) →
      IsUnit (q ^ 4 + q ^ 2 + 1) →
        tetDihedralCos (faceCos (coshEdge q)) = qInt2Sq q * Ring.inverse (2 * qInt3 q) ∧
        octDihedralCos (faceCos (coshEdge q)) = -1 * Ring.inverse (qInt3 q)) ∧
    (∀ {R : Type*} [CommRing R] (q : R), IsUnit q →
      qInt2Sq q = qInt3 q - 1 ∧ qInt3 q - 3 = (q - Ring.inverse q) ^ 2) ∧
    (∀ {R : Type*} [CommRing R] (x : R),
      (2 * x ^ 2 - x + 1) ^ 2 - (x + 1) ^ 2 * ((x - 1) * (3 * x - 1)) = x ^ 2 * (x - 3) ^ 2) ∧
    -- The half-deficit is `π − θ_T − θ_O`, with `θ_T`, `θ_O` the arccosines of the
    -- dihedral cosines above, for real `q ≠ 0`.
    (∀ q : ℝ, q ≠ 0 →
      halfDeficit (qInt3 q) = π - arccos (tetDihedralCos (faceCos (coshEdge q)))
        - arccos (octDihedralCos (faceCos (coshEdge q)))) ∧
    -- The deficit identity, in `x` and in `q`.
    (∀ x : ℝ, 1 ≤ x → 1 - cos (halfDeficit x) = (x - 3) ^ 2 / (2 * D x)) ∧
    (∀ q : ℝ, q ≠ 0 →
      1 - cos (halfDeficit (qInt3 q)) = (q - q⁻¹) ^ 4 / (2 * D (qInt3 q))) ∧
    D 3 = 32 ∧
    -- The deficit is positive away from `q = ±1`.
    (∀ q : ℝ, q ≠ 0 → q ^ 2 ≠ 1 → 0 < halfDeficit (qInt3 q)) :=
  ⟨fun q hq h2 hq1 h3 => ⟨tet_dihedral_cos_eq q hq h2 hq1 h3, oct_dihedral_cos_eq q hq h2 hq1 h3⟩,
    fun q hq => ⟨qInt2Sq_eq_qInt3_sub_one q, qInt3_sub_three q hq⟩,
    fun x => key_identity x,
    fun q hq => halfDeficit_eq_pi_sub_dihedrals q hq,
    fun x hx => one_sub_cos_half_deficit x hx,
    fun q hq => one_sub_cos_half_deficit_q q hq,
    D_three,
    fun q hq hq1 => halfDeficit_q_pos q hq hq1⟩

end QOU.Nuclear.QTetFccDeficitClosedForm
