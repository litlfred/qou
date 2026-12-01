import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BraidsAndKnots.QBetaCategoricalPrecisionLadder

/-!
# Transcendental `ℝ` evaluation companion for `QBetaCategoricalPrecisionLadder`

Isolates `Real.sqrt` (`hoefsmitB`) and `Real.cos` (`N1_factor`) evaluations of the
`Q_β` categorical precision ladder behind `QOU/Transcendental/` (owner ruling
2026-11-27, Row 263, bean `qou-dk7p`), keeping
`QOU.BraidsAndKnots.QBetaCategoricalPrecisionLadder` and the `BraidKnot` barrel
100% untainted.

LaTeX label: `prop:q-beta-categorical-precision-ladder`
-/

namespace QOU.BraidKnot

/-- Hoefsmit off-diagonal coupling `b = √(q⁴ + q² + 1) / (q² + 1)`. -/
noncomputable def hoefsmitB (q : ℝ) : ℝ :=
  Real.sqrt (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1)

/-- The square of the coupling is the rational `hoefsmitBSq`. -/
theorem hoefsmitB_sq (q : ℝ) : hoefsmitB q ^ 2 = hoefsmitBSq q := by
  unfold hoefsmitB hoefsmitBSq
  rw [div_pow, Real.sq_sqrt (by positivity)]

/-- N=1 factor: `cos(α − b·ℏ_q²/2)` from Kashiwara `f̃_1` eigenphase shift. -/
noncomputable def N1_factor (q : ℝ) : ℝ :=
  Real.cos (alpha q - hoefsmitB q * (hbarQ q) ^ 2 / 2)

/-- N=2 factor: `1 − b² · ℏ_q^4` from Kashiwara `f̃_1†f̃_1`. -/
noncomputable def N2_factor (q : ℝ) : ℝ :=
  1 - (hoefsmitB q) ^ 2 * (hbarQ q) ^ 4

/-- N=3 factor: `1 + J_Hopf(q=1) · b³ · ℏ_q^6 = 1 − 2 b³ ℏ_q^6`. -/
noncomputable def N3_factor (q : ℝ) : ℝ :=
  1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6

/-- N=4 factor: `1 + c_4 · b⁴ · ℏ_q^8` with `c_4 = J_Hopf(q=1) · b⁴ = −2·b⁴`. -/
noncomputable def N4_factor (q : ℝ) : ℝ :=
  1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 4 * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8

/-- N=5 factor: `1 + c_5 · b⁵ · ℏ_q^10` with `c_5 = −(b² + 1/2)`. -/
noncomputable def N5_factor (q : ℝ) : ℝ :=
  1 + (-(hoefsmitB q) ^ 2 - 1 / 2) * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10

/-- The **Q_β categorical-derivation precision ladder** through N=5 over `ℝ`. -/
noncomputable def Q_beta_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * N4_factor q * N5_factor q

/-- `Q_beta_categorical` specialises the algebraic root-parameterised ladder
`Q_beta_categorical_alg` at `n1 = N1_factor q` and `b = hoefsmitB q`. -/
theorem Q_beta_categorical_eq_alg (q m_e : ℝ) :
    Q_beta_categorical q m_e =
      Q_beta_categorical_alg (Q_beta_form_A q m_e) (N1_factor q) (hoefsmitB q) (hbarQ q) := by
  unfold Q_beta_categorical Q_beta_categorical_alg
    N2_factor N3_factor N4_factor N5_factor
    N2_factor_alg N3_factor_alg N4_factor_alg N5_factor_alg jonesHopfClassicalLimit
  ring

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.2307/1971403
-- Ref: [wenzl1988] doi:10.1007/BF01239526
theorem hoefsmitB_bar_invariant (q : ℝ) (_hq : 0 < q) :
    hoefsmitB q⁻¹ = hoefsmitB q := by
  have _hq' : q ≠ 0 := ne_of_gt _hq
  unfold hoefsmitB
  have e1 : q⁻¹ ^ 4 + q⁻¹ ^ 2 + 1 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2) ^ 2 := by
    field_simp; ring
  have e2 : q⁻¹ ^ 2 + 1 = (q ^ 2 + 1) / q ^ 2 := by field_simp; ring
  rw [e1, e2, Real.sqrt_div (by positivity), Real.sqrt_sq (sq_nonneg q)]
  field_simp

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.2307/1971403
theorem q_beta_categorical_precision_ladder (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_categorical q m_e
      = Q_beta_form_A q m_e
        * Real.cos (alpha q - hoefsmitB q * (hbarQ q) ^ 2 / 2)
        * (1 - (hoefsmitB q) ^ 2 * (hbarQ q) ^ 4)
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6)
        * (1 + jonesHopfClassicalLimit
              * (hoefsmitB q) ^ 4 * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8)
        * (1 + (-(hoefsmitB q) ^ 2 - 1 / 2)
              * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10) := by
  unfold Q_beta_categorical N1_factor N2_factor N3_factor N4_factor N5_factor
  ring

/-- N=k factor under the categorical-coefficient class, for `k ≥ 2`. -/
noncomputable def Nk_factor [QBetaPrecisionLadderCoefficients] (k : ℕ) (q : ℝ) : ℝ :=
  Nk_factor_root k q (hoefsmitB q)

/-- Inductive precision-ladder export over `ℝ`. -/
noncomputable def Q_beta_precision_ladder
    [QBetaPrecisionLadderCoefficients]
    (N : ℕ) (q m_e : ℝ) : ℝ :=
  Q_beta_precision_ladder_root N q m_e (N1_factor q) (hoefsmitB q)

theorem precision_ladder_N3_compat
    [inst : QBetaPrecisionLadderCoefficients]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_precision_ladder 3 q m_e
      = Q_beta_form_A q m_e * N1_factor q *
        ((1 + inst.c_k_at_q 2 q * (hoefsmitB q) ^ 2 * (hbarQ q) ^ 4)
         * (1 + inst.c_k_at_q 3 q * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6)) :=
  precision_ladder_N3_compat_root q m_e (N1_factor q) (hoefsmitB q)

theorem precision_ladder_N5_canonical_compat (q m_e : ℝ) (_hq : 0 < q) :
    @Q_beta_precision_ladder qBetaPrecisionLadderCoeffsCanonical 5 q m_e
      = Q_beta_categorical q m_e := by
  unfold Q_beta_precision_ladder
  rw [precision_ladder_N5_canonical_compat_root q m_e (N1_factor q) (hoefsmitB q) (hoefsmitB_sq q),
      Q_beta_categorical_eq_alg]

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
noncomputable def Q_beta_n3_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q
    * (1 + qBetaC3Categorical q * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6)

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.2307/1971403
theorem q_beta_n3_structural_form
    [hC3 : QbetaC3StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n3_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 3 * (hbarQ q) ^ 6) := by
  unfold Q_beta_n3_categorical
  rw [hC3.c3_is_jones_hopf q _hq]

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
noncomputable def qBetaC4Categorical (q : ℝ) : ℝ := jonesHopfClassicalLimit * (hoefsmitB q) ^ 4

-- Ref: [leitner2026] prop:q-beta-categorical-precision-ladder
-- Ref: [jones1985] doi:10.2307/1971403
class QbetaC4StructuralFormClass : Prop where
  c4_is_jones_kashiwara :
    ∀ (q : ℝ), q > 0 →
      qBetaC4Categorical q = jonesHopfClassicalLimit * (hoefsmitB q) ^ 4 := by
    intro _q _hq; rfl

noncomputable def Q_beta_n4_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * (1 + qBetaC4Categorical q * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8)

theorem q_beta_n4_structural_form
    [hC4 : QbetaC4StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n4_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * (1 + jonesHopfClassicalLimit * (hoefsmitB q) ^ 4
              * (hoefsmitB q) ^ 4 * (hbarQ q) ^ 8) := by
  unfold Q_beta_n4_categorical
  rw [hC4.c4_is_jones_kashiwara q _hq]

noncomputable def qBetaC5Categorical (q : ℝ) : ℝ := -(hoefsmitB q) ^ 2 - 1 / 2

class QbetaC5StructuralFormClass : Prop where
  c5_is_kashiwara_offset :
    ∀ (q : ℝ), q > 0 →
      qBetaC5Categorical q = -(hoefsmitB q) ^ 2 - 1 / 2 := by
    intro _q _hq; rfl

noncomputable def Q_beta_n5_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q * N4_factor q
    * (1 + qBetaC5Categorical q * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10)

theorem q_beta_n5_structural_form
    [hC5 : QbetaC5StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n5_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q * N4_factor q
        * (1 + (-(hoefsmitB q) ^ 2 - 1 / 2)
              * (hoefsmitB q) ^ 5 * (hbarQ q) ^ 10) := by
  unfold Q_beta_n5_categorical
  rw [hC5.c5_is_kashiwara_offset q _hq]

noncomputable def qBetaC6Categorical (q : ℝ) : ℝ := jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2

class QbetaC6StructuralFormClass : Prop where
  c6_is_jones_sq_kashiwara :
    ∀ (q : ℝ), q > 0 →
      qBetaC6Categorical q = jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2 := by
    intro _q _hq; rfl

noncomputable def Q_beta_n6_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * N4_factor q * N5_factor q
    * (1 + qBetaC6Categorical q * (hoefsmitB q) ^ 6 * (hbarQ q) ^ 12)

theorem q_beta_n6_structural_form
    [hC6 : QbetaC6StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n6_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * N4_factor q * N5_factor q
        * (1 + jonesHopfClassicalLimit ^ 2 * (hoefsmitB q) ^ 2
              * (hoefsmitB q) ^ 6 * (hbarQ q) ^ 12) := by
  unfold Q_beta_n6_categorical
  rw [hC6.c6_is_jones_sq_kashiwara q _hq]

noncomputable def Q_beta_n7_categorical (q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
    * N4_factor q * N5_factor q
    * (1 + qBetaC7Categorical q * (hoefsmitB q) ^ 7 * (hbarQ q) ^ 14)

theorem q_beta_n7_structural_form
    [hC7 : QbetaC7StructuralFormClass]
    (q m_e : ℝ) (_hq : 0 < q) :
    Q_beta_n7_categorical q m_e
      = Q_beta_form_A q m_e * N1_factor q * N2_factor q * N3_factor q
        * N4_factor q * N5_factor q
        * (1 + jonesHopfClassicalLimit ^ 3
              * (hoefsmitB q) ^ 7 * (hbarQ q) ^ 14) := by
  unfold Q_beta_n7_categorical
  rw [hC7.c7_is_jones_cubed q _hq]

/-- Hoefsmit coupling at the classical point: `b(1) = √3/2`. -/
theorem hoefsmitB_one : hoefsmitB 1 = Real.sqrt 3 / 2 := by
  unfold hoefsmitB
  rw [show (1 : ℝ) ^ 4 + 1 ^ 2 + 1 = 3 by norm_num,
      show (1 : ℝ) ^ 2 + 1 = 2 by norm_num]

/-- `N1_factor 1 = cos 0 = 1`. -/
theorem N1_factor_one : N1_factor 1 = 1 := by
  unfold N1_factor
  rw [alpha_one, hbarQ_one]
  rw [show (0 : ℝ) - hoefsmitB 1 * 0 ^ 2 / 2 = 0 by ring, Real.cos_zero]

end QOU.BraidKnot
