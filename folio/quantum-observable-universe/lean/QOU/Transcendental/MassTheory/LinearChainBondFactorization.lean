import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.LinearChainBondFactorization

/-!
# LinearChainBondFactorization: the archimedean step

The algebraic part of this module lives in `QOU.Core.LinearChainBondFactorization` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: the logarithm turns the chain-ratio factorisation into a sum, one step per added neutron. The factorisation itself is algebraic and lives in Core.

Archimedean step: T2 log_chainRatio_succ_neutron
-/
namespace QOU.Mass.LinearChainBond

variable {M : Type*} [CommMonoid M]

/-- Adding one neutron adds exactly `Real.log f_nn` to the log-ratio. -/
theorem log_chainRatio_succ_neutron (Z N : ℕ) (hZ : 1 ≤ Z) (hN : 1 ≤ N)
    (fpp fpn fnn : ℝ) (hnn : fnn ≠ 0)
    (hchain : chainRatio Z N fpp fpn fnn ≠ 0) :
    Real.log (chainRatio Z (N + 1) fpp fpn fnn)
      = Real.log (chainRatio Z N fpp fpn fnn) + Real.log fnn := by
  rw [chainRatio_succ_neutron Z N hZ hN, Real.log_mul hchain hnn]

end QOU.Mass.LinearChainBond
