/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `μ_s/μ_d` from the generation words is not `2[3]_q[4]_q − 1`

Bean `qou-mk34`, route "derive `μ_s/μ_d` independently" (standing pick, 2026-12-11).

Every `m_K/m_π` route so far reduces to one statement: in the isospin limit
`m_K²/m_π² = [3]_q[4]_q` holds iff `μ_s/μ_d = 2[3]_q[4]_q − 1`
(`MesonThreeByFourCharacterization.gmor_isospin_quark_ratio_iff`,
`MesonGammaGammaRatioEquivalence.isospin_strange_ratio_at_one`).

The corpus reading of a quark (`QOU.StandardModel.QuarkWords`): a quark of generation
`k` is a word part `m_k` (descending from the lepton link `T(2,2k)`) times a weight part
on its Cartan line `K = q^{2T₃}`. The strange and down quarks sit on the **same**
weight line, so `μ_s/μ_d = m_2/m_1`, possibly times a jet-level weight `ℏ_q^j`,
`ℏ_q = 1 − q⁻¹ = (q − 1)/q` (generations as jet levels).

The word part is the ring mass of the closure of `σ₁ⁿ`
(`QOU.Observations.RingMassLinkingNumber.ringMass2_eq`):
`m(σ₁ⁿ) = [3]q⁻ⁿ + (−1)ⁿq^{−3n}`. Clearing powers of `q`, its numerator is
`ringNum n = (X⁴ + X² + 1)·X^{2n} + (−1)ⁿ·X²`, with value `3 + (−1)ⁿ ∈ {2, 4}` at `q = 1`.
The target, cleared the same way, is `target = 2(X⁴+X²+1)(X⁶+X⁴+X²+1) − X⁵`, with value
`23` at `q = 1`.

What this file proves, as identities of Laurent polynomials written with
`X`-powers and `(X − 1)`-powers cleared to both sides:

* `no_ring_ratio_eq_target`: for every pair of two-strand closures, no identity
  `ringNum a · X^b = target · ringNum c · X^d` holds. At `q = 1` the ring-mass ratio
  is `1/2`, `1` or `2`, never `23`.
* `no_ring_ratio_jet_up`, `no_ring_ratio_jet_down`: the same with any net nonzero
  power of `(X − 1)` on either side, so no jet-level weight `ℏ_q^j` repairs it.

So on the corpus's generation-word reading, `μ_s/μ_d` does not come out as
`2[3][4] − 1`, and the row stays **Selected**. Scope (a): a different word part
(for example a quark word not descending from `T(2,2k)`) is not excluded.
Generic `ℤ[X]` algebra; no `q₀`, no measured value.

-- Ref: [leitner2026] docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.StrangeDownRatioFromGenerationWords

open Polynomial

/-- Cleared numerator of the two-strand ring mass of `σ₁ⁿ`. -/
noncomputable def ringNum (n : ℕ) : ℤ[X] :=
  (X ^ 4 + X ^ 2 + 1) * X ^ (2 * n) + C ((-1 : ℤ) ^ n) * X ^ 2

/-- Cleared target `q⁵(2[3][4] − 1)`. -/
noncomputable def target : ℤ[X] :=
  2 * (X ^ 4 + X ^ 2 + 1) * (X ^ 6 + X ^ 4 + X ^ 2 + 1) - X ^ 5

theorem ringNum_eval_one (n : ℕ) : (ringNum n).eval 1 = 3 + (-1) ^ n := by
  simp [ringNum]

theorem target_eval_one : target.eval 1 = 23 := by
  simp [target]

theorem ringNum_eval_one_ne_zero (n : ℕ) : (ringNum n).eval 1 ≠ 0 := by
  rw [ringNum_eval_one]
  rcases neg_one_pow_eq_or ℤ n with h | h <;> rw [h] <;> norm_num

/-- **No ratio of two-strand ring masses is `2[3][4] − 1`.** -/
theorem no_ring_ratio_eq_target (a c b d : ℕ) :
    ringNum a * X ^ b ≠ target * ringNum c * X ^ d := by
  intro h
  have h1 := congrArg (Polynomial.eval (1 : ℤ)) h
  simp only [eval_mul, eval_pow, eval_X, one_pow, mul_one] at h1
  rw [ringNum_eval_one, ringNum_eval_one, target_eval_one] at h1
  rcases neg_one_pow_eq_or ℤ a with ha | ha <;>
    rcases neg_one_pow_eq_or ℤ c with hc | hc <;> rw [ha, hc] at h1 <;> norm_num at h1

/-- A net positive jet weight on the ratio side does not repair it. -/
theorem no_ring_ratio_jet_up (a c b d j : ℕ) :
    ringNum a * (X - 1) ^ (j + 1) * X ^ b ≠ target * ringNum c * X ^ d := by
  intro h
  have h1 := congrArg (Polynomial.eval (1 : ℤ)) h
  simp only [eval_mul, eval_pow, eval_X, eval_sub, eval_one, sub_self, one_pow, mul_one,
    zero_pow (Nat.succ_ne_zero j), mul_zero] at h1
  rw [target_eval_one] at h1
  exact (mul_ne_zero (by norm_num) (ringNum_eval_one_ne_zero c)) h1.symm

/-- A net positive jet weight on the target side does not repair it. -/
theorem no_ring_ratio_jet_down (a c b d j : ℕ) :
    ringNum a * X ^ b ≠ target * ringNum c * (X - 1) ^ (j + 1) * X ^ d := by
  intro h
  have h1 := congrArg (Polynomial.eval (1 : ℤ)) h
  simp only [eval_mul, eval_pow, eval_X, eval_sub, eval_one, sub_self, one_pow, mul_one,
    zero_pow (Nat.succ_ne_zero j), mul_zero] at h1
  exact ringNum_eval_one_ne_zero a h1

end QOU.EightfoldWay.StrangeDownRatioFromGenerationWords
