import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal.HoefsmitBOne

/-!
# Transcendental `ℝ` evaluation companion for `QBetaCategoricalPrecisionLadder`

Isolates `Real.sqrt` (`hoefsmitB`) and `Real.cos` (`N1_factor`) evaluations of the
`Q_β` categorical precision ladder behind `QOU/Transcendental/` (owner ruling
2026-11-27, Row 263, bean `qou-dk7p`), keeping
`QOU.BraidsAndKnots.QBetaCategoricalPrecisionLadder` and the `BraidKnot` barrel
100% untainted.

LaTeX label: `rem:q-beta-categorical-precision-ladder`

The earlier steps of this file are a chain of modules under `QBetaCategoricalPrecisionLadderReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 N1_factor_one
-/

namespace QOU.BraidKnot

/-- `N1_factor 1 = cos 0 = 1`. -/
theorem N1_factor_one : N1_factor 1 = 1 := by
  unfold N1_factor
  rw [alpha_one, hbarQ_one]
  rw [show (0 : ℝ) - hoefsmitB 1 * 0 ^ 2 / 2 = 0 by ring, Real.cos_zero]

end QOU.BraidKnot
