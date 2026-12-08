import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.PrecisionLadderN3Compat

/-!
# `QBetaCategoricalPrecisionLadderReal`, step 6 of 13: `precision_ladder_N5_canonical_compat`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaCategoricalPrecisionLadderReal.lean`.

Archimedean step: T3 precision_ladder_N5_canonical_compat
-/

namespace QOU.BraidKnot

theorem precision_ladder_N5_canonical_compat (q m_e : ℝ) (_hq : 0 < q) :
    @Q_beta_precision_ladder qBetaPrecisionLadderCoeffsCanonical 5 q m_e
      = Q_beta_categorical q m_e := by
  unfold Q_beta_precision_ladder
  rw [precision_ladder_N5_canonical_compat_root q m_e (N1_factor q) (hoefsmitB q) (hoefsmitB_sq q),
      Q_beta_categorical_eq_alg]

end QOU.BraidKnot
