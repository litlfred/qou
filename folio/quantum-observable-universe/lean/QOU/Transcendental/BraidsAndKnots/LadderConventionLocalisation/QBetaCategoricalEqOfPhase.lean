import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 1 of 8: `Q_beta_categorical_eq_ofPhase`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 Q_beta_categorical_eq_ofPhase
-/

namespace QOU.BraidKnot

/-- The N=2..5 tail of the categorical ladder — the product of the rungs whose
    coefficients are the `c_k` (`k ≥ 2`). Each factor is a closed form in `q`
    through `hoefsmitB` and `hbarQ'` alone; none reads the Markov parameter. -/
noncomputable def ckTail (q : ℝ) : ℝ :=
  N2_factor q * N3_factor q * N4_factor q * N5_factor q

/-- The categorical ladder with the single-wrap eigenphase supplied as an
    explicit parameter `φ`. The C-frame instance is `φ = alpha q`; convention D
    supplies the mirror-covariant `alpha_D − h²/4`. Every other input is
    convention-blind. -/
noncomputable def Q_beta_categorical_ofPhase (φ q m_e : ℝ) : ℝ :=
  Q_beta_form_A q m_e * Real.cos (φ - hoefsmitB q * (hbarQ q) ^ 2 / 2) * ckTail q

/-- **The Markov-parameter convention enters the categorical ladder only through
    the N=1 eigenphase.** `Q_beta_categorical` is exactly the `φ = alpha q`
    instance of `Q_beta_categorical_ofPhase`, whose `ckTail` (rungs N=2..5,
    carrying `c₂ = −1`, `c₃ = −2`, `c₄`, `c₅`) is a factor independent of `φ`. -/
theorem Q_beta_categorical_eq_ofPhase (q m_e : ℝ) :
    Q_beta_categorical q m_e = Q_beta_categorical_ofPhase (alpha q) q m_e := by
  unfold Q_beta_categorical Q_beta_categorical_ofPhase ckTail N1_factor
  ring
end QOU.BraidKnot
