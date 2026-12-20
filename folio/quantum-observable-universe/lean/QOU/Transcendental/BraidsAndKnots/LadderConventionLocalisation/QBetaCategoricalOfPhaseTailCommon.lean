import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.QBetaCategoricalEqOfPhase
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 2 of 8: `Q_beta_categorical_ofPhase_tail_common`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 Q_beta_categorical_ofPhase_tail_common
-/

namespace QOU.BraidKnot

/-- **The N=2..5 tail is phase-independent**, hence Markov-convention-blind:
    two phases `φ₁`, `φ₂` yield ladders differing only by their `cos` factors,
    with `ckTail` — and so every categorical `c_k`, `k ≥ 2` — common. Stated in
    the division-free cross-multiplied form. -/
theorem Q_beta_categorical_ofPhase_tail_common (φ₁ φ₂ q m_e : ℝ) :
    Q_beta_categorical_ofPhase φ₁ q m_e
        * Real.cos (φ₂ - hoefsmitB q * (hbarQ q) ^ 2 / 2)
      = Q_beta_categorical_ofPhase φ₂ q m_e
        * Real.cos (φ₁ - hoefsmitB q * (hbarQ q) ^ 2 / 2) := by
  unfold Q_beta_categorical_ofPhase
  ring
end QOU.BraidKnot
