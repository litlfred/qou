import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.HoefsmitBSq

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 2 of 13: `Q_beta_categorical_eq_alg`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T1 Q_beta_categorical_eq_alg
-/

namespace QOU.BraidKnot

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
  rw [Ring.inverse_eq_inv']
  ring

end QOU.BraidKnot
