/-
  The bond rule beyond three particles: what holds for every chain length,
  and why the three-particle rule cannot extend.

  Setting (thread "Prove the bond rule for any number of particles").  A chain
  of `N` particles carries window words `V_i^{k_i}` and bond words `B_i^{m_i}`
  in the Hecke algebra `H_{3N}`; reading 3 of the confinement ILP asks that
  every two-row block character of the chain word be non-negative.  At three
  particles the feasible bond words are exactly those in which one of every
  adjacent pair `(m_i, m_{i+1})` equals `2` (`ChainLocalDP.bondPair`).

  This file proves the pieces of the three-particle argument that are valid
  for every `N`, and proves that no adjacent-pair rule at all can describe a
  feasible set containing three particular four-particle words.

  1. *Window correction.*  At `q = 1` a window with `k ≡ 0 (mod 3)` is the
     identity and its first `h²`-correction is proportional to
     `χ(c π) - χ(c² π)`, with `c` the window 3-cycle and `π` the bond
     permutation.  For any class function invariant under inversion this
     vanishes whenever `π` is an involution (`window_term_eq_of_involution`),
     so the correction is independent of `k ∈ {3, 6}`.  A product of pairwise
     commuting involutions is an involution (`list_prod_involution`), which
     covers bond words with no two adjacent odd bonds.
  2. *Sign at `q → 1⁺`.*  A polynomial in `x = h²` that vanishes at `0` with
     negative first coefficient is negative on some `(0, ε)`
     (`exists_neg_of_eval_zero_of_deriv_neg`); one that is positive at `0` is
     positive on some `[0, ε)` (`exists_pos_of_eval_pos`).
  3. *No adjacent-pair rule.*  If a set of bond words contains `[1,1,1]` and
     `[2,1,3]` but not `[1,1,3]`, it is not cut out by any site predicate and
     pair predicate (`not_twoLocal_of_witnesses`).  The four-particle feasible
     set at `q₀` has this shape: exact Laurent-polynomial characters give
     `[1,1,1]` positive in all seven two-row blocks of `H_{12}` and `[1,1,3]`
     negative in block `(8,4)`.  Those values are computed data, recorded in
     `/mnt/project-files/bond-rule-general-n-2026-11-29/`; they enter no proof
     here.  The theorem is about finite sets only.

  General mathematics only: no measured number enters any statement.

  Archimedean step: T2 exists_neg_of_eval_zero_of_deriv_neg

  Per-theorem strangler (shard S1-nuclear): items 1 and 3 are group and finite-set
  statements and live in `QOU.Core.BondRuleGeneralN`; this file keeps the sign of a real
  polynomial just above `0` (item 2).

  Ref: [leitner2026] thread "Prove the bond rule for any number of particles";
  builds on `QOU.Confinement.ChainLocalDP` (thread "Try polytope methods for
  three particles", PR #10243).
-/
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.MetricSpace.Pseudo.Defs
import QOU.Confinement.ChainLocalDP
import QOU.Core.BondRuleGeneralN

namespace QOU.Confinement.BondRuleGeneralN

open Polynomial

/-! Items 1 and 3 (window correction, no adjacent-pair rule) are in
`QOU.Core.BondRuleGeneralN` (same namespace). -/

section Sign

/-- **Sign just above `x = 0`, vanishing case.**  A real polynomial with
`p 0 = 0` and `p' 0 < 0` is negative on some interval `(0, ε)`. -/
theorem exists_neg_of_eval_zero_of_deriv_neg (p : ℝ[X]) (h0 : p.eval 0 = 0)
    (h1 : p.derivative.eval 0 < 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 < x → x < ε → p.eval x < 0 := by
  have hdvd : X ∣ p := by
    rw [X_dvd_iff, coeff_zero_eq_eval_zero, h0]
  obtain ⟨r, rfl⟩ := hdvd
  have hr0 : r.eval 0 < 0 := by
    simpa [derivative_mul] using h1
  have hev : ∀ᶠ x in nhds (0 : ℝ), r.eval x < 0 :=
    r.continuous.continuousAt.eventually_lt continuousAt_const hr0
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  refine ⟨ε, hε, fun x hx hxε => ?_⟩
  have hrx : r.eval x < 0 := hball (by rw [Real.dist_eq, sub_zero, abs_of_pos hx]; exact hxε)
  simpa [eval_mul] using mul_neg_of_pos_of_neg hx hrx

/-- **Sign just above `x = 0`, positive case.**  A real polynomial with `p 0 > 0`
is positive on some interval `[0, ε)`. -/
theorem exists_pos_of_eval_pos (p : ℝ[X]) (h0 : 0 < p.eval 0) :
    ∃ ε > 0, ∀ x : ℝ, 0 ≤ x → x < ε → 0 < p.eval x := by
  have hev : ∀ᶠ x in nhds (0 : ℝ), 0 < p.eval x :=
    continuousAt_const.eventually_lt p.continuous.continuousAt h0
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  exact ⟨ε, hε, fun x hx hxε =>
    hball (by rw [Real.dist_eq, sub_zero, abs_of_nonneg hx]; exact hxε)⟩

end Sign


end QOU.Confinement.BondRuleGeneralN
