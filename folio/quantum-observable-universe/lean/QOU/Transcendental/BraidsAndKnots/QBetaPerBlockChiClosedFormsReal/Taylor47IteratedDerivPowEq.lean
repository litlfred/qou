import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMCanonicalExplicitHasQ2Minus1Factor

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 1 of 38: `Taylor47.iteratedDeriv_pow_eq`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.iteratedDeriv_pow_eq
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- helper 1: monomial iterated derivative (proved green earlier)
theorem Taylor47.iteratedDeriv_pow_eq (m : ℕ) :
    ∀ k : ℕ, iteratedDeriv k (fun x : ℝ => x ^ m)
      = fun x => (m.descFactorial k : ℝ) * x ^ (m - k) := by
  intro k
  induction k with
  | zero => simp [Nat.descFactorial]
  | succ j ih =>
    rw [iteratedDeriv_succ, ih]
    funext x
    rw [deriv_const_mul _ (by fun_prop), (hasDerivAt_pow (m - j) x).deriv]
    rw [show (m - j) - 1 = m - (j + 1) from by omega, Nat.descFactorial_succ]
    push_cast; ring
end QBetaTaylorOrders47
end QOU.BraidKnot
