/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm
import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm.DeficitArcsin
import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm.HalfDeficitQPos
import QOU.Transcendental.MathlibExt.HyperbolicAngle
import QOU.Transcendental.MathlibExt.HyperbolicAngle.Napier
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Content-Block Formalisation: `prop:q-cell-fcc-deficit-closed-form`

One statement for the block, each conjunct discharged by the library lemma that proves it: the
dihedral cosines from the vertex-figure formulas (`tet_dihedral_cos_eq`, `oct_dihedral_cos_eq`,
over any commutative ring), `[2]_{q²} = [3]_q − 1` and `[3]_q − 3 = h²`
(`qInt2AtSq_eq_qInt3_sub_one`, `qInt3_sub_three`), the polynomial identity (`key_identity`), the
half-deficit as `π − θ_T − θ_O` (`halfDeficit_eq_pi_sub_dihedrals`, below), the deficit identity
(`one_sub_cos_half_deficit`, `one_sub_cos_half_deficit_q`), `D(3) = 32`
(`D_three`), positivity of the deficit (`halfDeficit_q_pos`) and its arcsine form
(`deficit_eq_four_arcsin`).

The dihedral angles are those of actual cells: `cells_dihedral` takes any regular tetrahedron and
octahedron of edge `ℓ = 2 log |q|` in hyperbolic three-space (hyperboloid model,
`MathlibExt.HyperbolicDihedral`), proves the two cosines from the vertices, and identifies
`halfDeficit` with `π − θ_T − θ_O`. `vertex_figure` gives the two formulas of the vertex figure
(`faceCos`, `regularPolygonAngleCos`) for a vertex with `n ≥ 3` faces. The cells exist
(`cells_exist`).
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
    qInt2AtSq_eq_qInt3_sub_one, Ring.inverse_eq_inv']
  have hneg : -1 * (qInt3 q)⁻¹ = -(1 / qInt3 q) := by ring
  have htet : (qInt3 q - 1) * (2 * qInt3 q)⁻¹ = (qInt3 q - 1) / (2 * qInt3 q) := by ring
  rw [hneg, htet, Real.arccos_neg, halfDeficit]
  ring

open Module MathlibExt.HyperbolicDihedral

/-- `cosh (2 log |q|) = (q² + q⁻²)/2`. -/
theorem cosh_edge {q : ℝ} (hq : q ≠ 0) : Real.cosh (2 * Real.log |q|) = coshEdge q := by
  have h : 0 < |q| := abs_pos.2 hq
  have e : Real.exp (2 * Real.log |q|) = q ^ 2 := by
    rw [two_mul, Real.exp_add, Real.exp_log h, ← sq, sq_abs]
  rw [Real.cosh_eq, Real.exp_neg, e, coshEdge, Ring.inverse_eq_inv']
  rw [inv_pow]; ring

/-- `2 cosh ℓ + 1 = [3]_q`. -/
theorem two_coshEdge_add_one (q : ℝ) : 2 * coshEdge q + 1 = qInt3 q := by
  rw [coshEdge, qInt3, Ring.inverse_eq_inv']; ring

/-- **The vertex figure.** At a vertex `P` of a polyhedron with `n ≥ 3` faces, let the neighbours of
`P` form a regular `n`-gon about an axis `A` through `P`, at distance `ℓ` from `P`; `X₀`, `X₁`, `X₂`
are three consecutive ones. Then the face angle `α` and the dihedral angle `θ` along `P X₁` satisfy
`cos θ = 1 - 4k/(1 + cos α)`, `k = cos²(π/n)`, and `cos (α/2) sin (θ/2) = cos (π/n)`. When the faces
are triangles, `cos α = C/(C+1)` with `C = cosh ℓ`. -/
theorem vertex_figure {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {n : ℕ}
    (hn : 3 ≤ n) {P A u v : E × ℝ} {ℓ ρ : ℝ} (hP : IsPoint P) (hu : lor u u = ρ)
    (hv : lor v v = ρ) (huv : lor u v = 0) (hAu : lor A u = 0) (hAv : lor A v = 0)
    (hA : lor A A = -1 - ρ) (hPu : lor P u = 0) (hPv : lor P v = 0)
    (hPA : lor P A = -Real.cosh ℓ) (hℓ : ℓ ≠ 0) (hρ : 0 < ρ) :
    let c := cos (2 * π / n)
    let s := sin (2 * π / n)
    let X₀ := A + u
    let X₁ := A + c • u + s • v
    let X₂ := A + (c ^ 2 - s ^ 2) • u + (2 * c * s) • v
    let α := faceAngle lor P X₀ X₁
    let θ := dihedralAngle lor P X₁ X₀ X₂
    cos θ = regularPolygonAngleCos (cos (π / n) ^ 2) (cos α) ∧
      cos (α / 2) * sin (θ / 2) = cos (π / n) ∧
      (lor X₀ X₁ = -Real.cosh ℓ → cos α = faceCos (Real.cosh ℓ)) := by
  intro c s X₀ X₁ X₂ α θ
  have hC : 1 < Real.cosh ℓ := Real.one_lt_cosh.2 hℓ
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hpi := Real.pi_pos
  have hx0 : 0 < 2 * π / n := by positivity
  have hx1 : 2 * π / n < π := by rw [div_lt_iff₀ hn0]; nlinarith
  have hc1 : c < 1 := by simpa using cos_lt_cos_of_nonneg_of_le_pi le_rfl hx1.le hx0
  have hc2 : -1 < c := by simpa using cos_lt_cos_of_nonneg_of_le_pi hx0.le le_rfl hx1
  have hcs : c ^ 2 + s ^ 2 = 1 := cos_sq_add_sin_sq _
  have hax := tang_nonneg hP A
  rw [tang_apply lor_symm hP.1, hA, hPA] at hax
  obtain ⟨t, ht, t1, t2, hN, b1, b2⟩ := star_bounds hC hρ (by linarith) hc2 hc1
  have ht0 : 1 + t ≠ 0 := by linarith
  obtain ⟨hf, hd⟩ := dihedral_star lor_symm hcs hu hv huv hAu hAv hA hP.1 hPA hPu hPv ht
    two_ne_zero.isUnit ht0.isUnit
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hd
  have eα : α = arccos t := ang_eq_arccos hf (by nlinarith)
  have eθ : θ = arccos (1 - 2 * (1 + c) / (1 + t)) := ang_eq_arccos hd hN
  have cα : cos α = t := by rw [eα, cos_arccos (by linarith) t2.le]
  have cθ : cos θ = 1 - 2 * (1 + c) / (1 + cos α) := by rw [cα, eθ, cos_arccos b1 b2]
  have hk : c = 2 * cos (π / n) ^ 2 - 1 := by
    change cos (2 * π / n) = _
    rw [← cos_two_mul, mul_div_assoc]
  refine ⟨?_, napier (by omega) (by rw [eα]; exact arccos_nonneg _) (by rw [eα]; exact arccos_le_pi _)
    (by rw [eθ]; exact arccos_nonneg _) (by rw [eθ]; exact arccos_le_pi _) (by rwa [cα]) cθ, ?_⟩
  · rw [cθ, hk, regularPolygonAngleCos, Ring.inverse_eq_inv', ← div_eq_mul_inv]
    ring
  · intro h01
    obtain ⟨-, -, -, q01, -, -⟩ := polygon_chord lor_symm hcs hu hv huv hAu hAv hA
    have e : -Real.cosh ℓ = -(1 + ρ * (1 - c)) := h01.symm.trans q01
    have hs : Real.cosh ℓ ^ 2 - 1 ≠ 0 := by nlinarith
    have h5 : Real.cosh ℓ + 1 ≠ 0 := by linarith
    rw [cα, faceCos, Ring.inverse_eq_inv', ← div_eq_mul_inv, eq_div_iff h5]
    refine mul_left_cancel₀ (by linarith : Real.cosh ℓ - 1 ≠ 0) ?_
    linear_combination -ht - e

/-- **The dihedral angles of the cells and the deficit.** For real `q ≠ 0` with `q² ≠ 1`, a regular
tetrahedron `T` and a regular octahedron `V` of edge `ℓ = 2 log |q|` in hyperbolic three-space have
`cos θ_T = [2]_{q²}/(2[3]_q)` and `cos θ_O = -1/[3]_q` along every edge, and
`halfDeficit [3]_q = π − θ_T − θ_O`. -/
theorem cells_dihedral {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hE : finrank ℝ E = 3) {q : ℝ} (hq : q ≠ 0) (hq1 : q ^ 2 ≠ 1)
    {T : Fin 4 → E × ℝ} (hT : IsTetrahedron T (Real.cosh (2 * Real.log |q|)))
    {V : Fin 3 → Bool → E × ℝ} (hV : IsOctahedron V (Real.cosh (2 * Real.log |q|)))
    {i j k l : Fin 4} (hij : i ≠ j) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k)
    (hjl : j ≠ l) (hkl : k ≠ l) {i' j' k' : Fin 3} (hij' : i' ≠ j') (hik' : i' ≠ k')
    (hjk' : j' ≠ k') (ε δ : Bool) :
    cos (dihedralAngle lor (T i) (T j) (T k) (T l)) = qInt2AtSq q / (2 * qInt3 q) ∧
      cos (dihedralAngle lor (V i' ε) (V j' δ) (V k' true) (V k' false)) = -1 / qInt3 q ∧
      halfDeficit (qInt3 q) = π - dihedralAngle lor (T i) (T j) (T k) (T l)
        - dihedralAngle lor (V i' ε) (V j' δ) (V k' true) (V k' false) := by
  have hℓ : 2 * Real.log |q| ≠ 0 := by
    refine mul_ne_zero two_ne_zero fun h => hq1 ?_
    have : |q| = 1 := by
      rw [← Real.exp_log (abs_pos.2 hq), h, Real.exp_zero]
    rw [← sq_abs, this, one_pow]
  have h2 : qInt2AtSq q = 2 * coshEdge q := by
    rw [coshEdge, qInt2AtSq, Ring.inverse_eq_inv']; ring
  have hpos : 0 < qInt3 q := by unfold qInt3; positivity
  have hC : 1 < Real.cosh (2 * Real.log |q|) := Real.one_lt_cosh.2 hℓ
  have eT : dihedralAngle lor (T i) (T j) (T k) (T l) = arccos (qInt2AtSq q / (2 * qInt3 q)) := by
    refine (ang_eq_arccos (hT.dihedral hC hij hik hil hjk hjl hkl) (norm_pos hC)).trans ?_
    rw [cosh_edge hq, two_coshEdge_add_one, h2, mul_div_mul_left _ _ (two_ne_zero' ℝ)]
  have eO : dihedralAngle lor (V i' ε) (V j' δ) (V k' true) (V k' false)
      = arccos (-1 / qInt3 q) := by
    refine (ang_eq_arccos (hV.dihedral hE hC hij' hik' hjk' ε δ) (norm_pos hC)).trans ?_
    rw [cosh_edge hq, two_coshEdge_add_one]
  have hx : 3 ≤ qInt3 q := by
    have := qInt3_sub_three q hq.isUnit
    nlinarith [sq_nonneg (q - Ring.inverse q)]
  have h4 : qInt2AtSq q = qInt3 q - 1 := qInt2AtSq_eq_qInt3_sub_one q
  refine ⟨?_, ?_, ?_⟩
  · rw [eT, cos_arccos]
    · rw [le_div_iff₀ (by linarith)]; linarith
    · rw [div_le_one (by linarith)]; linarith
  · rw [eO, cos_arccos]
    · rw [le_div_iff₀ hpos]; linarith
    · rw [div_le_one hpos]; linarith
  · rw [eT, eO, show -1 / qInt3 q = -(1 / qInt3 q) by ring, Real.arccos_neg, halfDeficit, h4]
    ring

/-- The cells exist for every real `q ≠ 0` with `q² ≠ 1`. -/
theorem cells_exist {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hE : finrank ℝ E = 3) {q : ℝ} (hq : q ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    (∃ T : Fin 4 → E × ℝ, IsTetrahedron T (Real.cosh (2 * Real.log |q|))) ∧
      ∃ V : Fin 3 → Bool → E × ℝ, IsOctahedron V (Real.cosh (2 * Real.log |q|)) := by
  refine ⟨exists_isTetrahedron hE (Real.one_le_cosh _),
    exists_isOctahedron hE (Real.one_lt_cosh.2 ?_)⟩
  refine mul_ne_zero two_ne_zero fun h => hq1 ?_
  have : |q| = 1 := by rw [← Real.exp_log (abs_pos.2 hq), h, Real.exp_zero]
  rw [← sq_abs, this, one_pow]

/-- **Closed form for the FCC edge deficit (`prop:q-cell-fcc-deficit-closed-form`).** -/
theorem q_cell_fcc_deficit_closed_form_full :
    -- The cells: the dihedral angles of any regular tetrahedron and octahedron of edge `2 log |q|`.
    (∀ {q : ℝ}, q ≠ 0 → q ^ 2 ≠ 1 →
      ((∃ T : Fin 4 → EuclideanSpace ℝ (Fin 3) × ℝ, IsTetrahedron T (Real.cosh (2 * Real.log |q|))) ∧
        ∃ V : Fin 3 → Bool → EuclideanSpace ℝ (Fin 3) × ℝ, IsOctahedron V (Real.cosh (2 * Real.log |q|))) ∧
      ∀ (T : Fin 4 → EuclideanSpace ℝ (Fin 3) × ℝ)
        (V : Fin 3 → Bool → EuclideanSpace ℝ (Fin 3) × ℝ), IsTetrahedron T (Real.cosh (2 * Real.log |q|)) →
        IsOctahedron V (Real.cosh (2 * Real.log |q|)) →
        ∀ {i j k l : Fin 4}, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
        ∀ {i' j' k' : Fin 3}, i' ≠ j' → i' ≠ k' → j' ≠ k' → ∀ ε δ : Bool,
          cos (dihedralAngle lor (T i) (T j) (T k) (T l)) = qInt2AtSq q / (2 * qInt3 q) ∧
          cos (dihedralAngle lor (V i' ε) (V j' δ) (V k' true) (V k' false)) = -1 / qInt3 q ∧
          halfDeficit (qInt3 q) = π - dihedralAngle lor (T i) (T j) (T k) (T l)
            - dihedralAngle lor (V i' ε) (V j' δ) (V k' true) (V k' false)) ∧
    -- The dihedral cosines from the vertex-figure formulas, over any commutative ring.
    (∀ {R : Type*} [CommRing R] (q : R), IsUnit q → IsUnit (2 : R) → IsUnit (q ^ 2 + 1) →
      IsUnit (q ^ 4 + q ^ 2 + 1) →
        tetDihedralCos (faceCos (coshEdge q)) = qInt2AtSq q * Ring.inverse (2 * qInt3 q) ∧
        octDihedralCos (faceCos (coshEdge q)) = -1 * Ring.inverse (qInt3 q)) ∧
    (∀ {R : Type*} [CommRing R] (q : R), IsUnit q →
      qInt2AtSq q = qInt3 q - 1 ∧ qInt3 q - 3 = (q - Ring.inverse q) ^ 2) ∧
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
    (∀ q : ℝ, q ≠ 0 → q ^ 2 ≠ 1 → 0 < halfDeficit (qInt3 q)) ∧
    -- The deficit `δ = 2 · halfDeficit` as an arcsine.
    (∀ q : ℝ, q ≠ 0 →
      2 * halfDeficit (qInt3 q) = 4 * arcsin ((q - q⁻¹) ^ 2 / (2 * √(D (qInt3 q))))) :=
  ⟨fun hq hq1 => ⟨cells_exist finrank_euclideanSpace_fin hq hq1,
      fun _ _ hT hV _ _ _ _ a b c d e f _ _ _ a' b' c' ε δ =>
        cells_dihedral finrank_euclideanSpace_fin hq hq1 hT hV a b c d e f a' b' c' ε δ⟩,
    fun q hq h2 hq1 h3 => ⟨tet_dihedral_cos_eq q hq h2 hq1 h3, oct_dihedral_cos_eq q hq h2 hq1 h3⟩,
    fun q hq => ⟨qInt2AtSq_eq_qInt3_sub_one q, qInt3_sub_three q hq⟩,
    fun x => key_identity x,
    fun q hq => halfDeficit_eq_pi_sub_dihedrals q hq,
    fun x hx => one_sub_cos_half_deficit x hx,
    fun q hq => one_sub_cos_half_deficit_q q hq,
    D_three,
    fun q hq hq1 => halfDeficit_q_pos q hq hq1,
    fun q hq => deficit_eq_four_arcsin q hq⟩

end QOU.Nuclear.QTetFccDeficitClosedForm
