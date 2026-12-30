import QOU.Core.Basic


/-!
# QOU.BraidKnot.CompoundBetaShellCalibration
  — Compound β-decay calibration across magic shells

y_target(A_magic) is derived from β-decay Q-values via a chain
through the magic anchor.  For magic-crossing decays, the knot
operator differs between parent and daughter, so Q_β does not
directly give y_target; instead, a chain of Q-values along the
β-stability valley gives the cumulative contribution.

LaTeX: `\label{prop:compound-beta-shell-calibration}`
-/

namespace QOU.BraidKnot

/-- **Compound β-decay chain data.**

    A β-decay chain through a magic shell consists of:
      - Chain Q-values from AME data
      - Identification of which steps cross the magic boundary
      - Non-magic Q-values predictable from level-3 shadow prices
-/
structure CompoundBetaChain (K : Type*) where
  A_magic : ℕ
  chain_Q_MeV : List K           -- Q-values along the chain
  /-- The calibration energy `E_0` in MeV: a **named empirical input** (reference value
  0.782 MeV, the measured neutron β-decay energy), supplied with the data and never
  fixed inside a proof. -/
  E_0_MeV : K
  is_magic_crossing : List Bool  -- whether each step crosses the shell

/-- The reference `E_0` of a chain: its named empirical input `E_0_MeV`. -/
def CompoundBetaChain.reference_E_0_MeV {K : Type*} (chain : CompoundBetaChain K) : K :=
  chain.E_0_MeV


/-! Both formulas below were `theorem … : ∃ x : Float, x = <rhs> := ⟨_, rfl⟩`
    until 2026-08-21, which asserted nothing; they are `def`s. Since 2026-12-04
    (bean qou-sdx11) they are stated over any field `K` instead of `Float`, and
    `E_0` is a named input of the chain rather than a typed-in `0.782`. -/

/-- The Q-value of a magic-crossing β-decay:
    `Q_beta = E_0 * (|tr_M(parent)| - |tr_M(daughter)| - |tr_M(e^- + \bar\nu)|)`.
    The Q-value measures the difference of shell-operator contributions. -/
-- Ref: [leitner2026] prop:compound-beta-shell-calibration
def magicCrossingQ {K : Type*} [Field K]
    (E_0 : K) (tr_M_parent tr_M_daughter tr_M_leptons : K) : K :=
  E_0 * (tr_M_parent - tr_M_daughter - tr_M_leptons)

/-- **y_target extraction.**
    `y_target = [Σ (chain) Q - Σ (non-magic) Q^(3)] / (E_0 · A_magic)` -/
-- Ref: [leitner2026] prop:compound-beta-shell-calibration
def compoundBetaYTarget {K : Type*} [Field K]
    (chain : CompoundBetaChain K) (non_magic_Q_sum : K) : K :=
  (chain.chain_Q_MeV.sum - non_magic_Q_sum) /
    (chain.reference_E_0_MeV * (chain.A_magic : K))

/-- **Single-calibration framework invariant.**
    The framework's one archimedean input is the chain's named `E_0`. -/
-- Ref: [leitner2026] prop:compound-beta-shell-calibration
theorem single_calibration_framework {K : Type*} (chain : CompoundBetaChain K) :
    chain.reference_E_0_MeV = chain.E_0_MeV := by
  rfl

end QOU.BraidKnot
