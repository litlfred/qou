import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.QBetaCategoricalPrecisionLadder

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 5 of 13: `precision_ladder_N3_compat`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 precision_ladder_N3_compat
-/

namespace QOU.BraidKnot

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

end QOU.BraidKnot
