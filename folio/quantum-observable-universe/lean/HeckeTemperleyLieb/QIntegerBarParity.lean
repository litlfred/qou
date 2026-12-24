/-
  Why the corpus's quantum integer is the BALANCED one: bar parity.

  The corpus carries two q-integer conventions (nine definitions across nine
  files at the time of writing, four geometric and five balanced):

      GEOMETRIC   `qIntPoly q n = ∑_{i<n} q^i`        (`QOU.Mass.QHookDimensionBalanced`)
      BALANCED    `qIntBal  q n = (q^n − q⁻¹^n)/(q − q⁻¹)`

  (Module reference corrected 2026-08-30: the geometric `qIntPoly` was in
  `QOU.Mass.QHookDimension` when this file was written and moved out in
  `1646b5d6d3`, which replaced it there with a *balanced* `qInt`. It survives
  verbatim — same `∑_{i<n} q^i`, over `CommRing` — in
  `QOU.Mass.QHookDimensionBalanced`, which this file already imports. The
  `open` was left pointing at the old home, so this file has not compiled
  since that commit.)
                                                      (`QOU.Mass.QHookDimensionBalanced`)

  `qIntBal_eq_twist` already relates them: `qIntBal q n = q⁻¹^(n−1) · qIntPoly (q^2) n`.
  So they are ONE object reparametrised, and a geometric site is *correct*
  precisely when its variable means `q^2`.

  THIS FILE PROVES THE SEPARATING PROPERTY — their behaviour under the bar
  involution `σ : q ↦ q⁻¹`, which is the involution the whole corpus runs on
  (the sinh/cosh split, bar-even vs bar-odd channels, the `c₃` parity
  bookkeeping, AGENTS.md §"Im(q) at fibre vs observable level"):

    * `qIntBal_bar_even`      — `[n]_{q⁻¹} = [n]_q`.  BAR-EVEN, an invariant.
    * `qIntPoly_bar_covariant` — `qIntPoly q⁻¹ n = q⁻¹^(n−1) · qIntPoly q n`.
      NOT invariant: it transforms with weight `−(n−1)`.

  WHY IT MATTERS, stated as the contrapositive that is actually usable:
  `qIntPoly_bar_even_forces_degenerate` shows the geometric form is bar-even
  *only* in degenerate cases (`n ≤ 1`, `q^(n−1) = 1`, or a vanishing sum).  So **any quantity required to be
  bar-even — every cosh-channel / mass-side object — must use the balanced
  form**; a geometric `[n]` inside one breaks the parity bookkeeping silently,
  because at a single anchor the two differ only by a monomial factor that no
  single-point check can see.

  This is the structural reason the balanced convention is FORCED rather than
  chosen.  It is independent of, and complementary to, the other two reasons
  recorded in the companion audit:
    * AGENTS.md §7a's Hecke relation `(σ−q)(σ+q⁻¹) = 0` has structure constant
      `q − q⁻¹`, the balanced denominator;
    * balanced `[n]_q` is the quantum dimension of the k-dimensional `U_q(sl₂)`
      irrep, i.e. the sum over a SYMMETRIC `sl₂` weight string.

  Base ring: generic `CommRing R` (§7c) — this is pure algebra, no ordering, no
  `Real.sqrt`, nothing archimedean.  `q` and `q^2 - 1` units are exactly the
  hypotheses under which the balanced form is defined at all (its denominator
  `q − q⁻¹` vanishes iff `q^2 = 1`).

  -- Ref: [leitner2026] docs/audits/2026-08-08-q-integer-convention-derived.md
  -- Ref: [leitner2026] AGENTS.md §7a (Hecke–Skein convention)
-/

import Mathlib.Tactic
import HeckeTemperleyLieb.QHookDimension
import HeckeTemperleyLieb.QHookDimensionBalanced

open QOU.Mass.QHookDimensionBalanced (qIntPoly)

namespace QOU.Mass.QIntegerBarParity

open QOU.Mass.QHookDimensionBalanced (qIntBal)

variable {R : Type*} [CommRing R]

/-- **The balanced quantum integer is BAR-EVEN.**

`[n]_{q⁻¹} = [n]_q` — the bar involution `σ : q ↦ q⁻¹` fixes it.

Both the numerator and the denominator change sign under `σ`, and the two signs
cancel.  This is the property that makes the balanced form the one compatible
with the corpus's bar-even / bar-odd channel decomposition.

No hypothesis at all: this is an identity of the *definition*, not a statement about a
regular `q`.  (If `q` is not a unit both sides are `0`.) -/
theorem qIntBal_bar_even (q : R) (n : ℕ) :
    qIntBal (Ring.inverse q) n = qIntBal q n := by
  unfold QOU.Mass.QHookDimensionBalanced.qIntBal
  by_cases hq : IsUnit q
  · obtain ⟨u, rfl⟩ := hq
    have hneg (x : R) : Ring.inverse (-x) = -Ring.inverse x := by
      have h : Ring.inverse (-1 : R) = -1 := by simpa using Ring.inverse_unit (-1 : Rˣ)
      rw [← neg_one_mul, Ring.mul_inverse_rev, h, mul_neg_one]
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv,
      ← neg_sub (u : R) ((u⁻¹ : Rˣ) : R), hneg]
    ring
  · rw [Ring.inverse_non_unit q hq, Ring.inverse_zero, sub_zero, sub_self, sub_zero,
      Ring.inverse_non_unit q hq, Ring.inverse_zero, mul_zero, mul_zero]

/-- **The geometric quantum integer is NOT bar-even — it is bar-COVARIANT**,
transforming with weight `−(n−1)`:

`qIntPoly q⁻¹ n = q⁻¹^(n−1) · qIntPoly q n`.

Proof: `∑_{i<n} q^{−i}` is the same sum read backwards (`Finset.sum_range_reflect`),
and backwards it is `∑_{i<n} q^{i−(n−1)}`, i.e. the forward sum scaled by
`q^{−(n−1)}`.  Only `q p = 1` is needed — no `q ≠ 1`, and nothing archimedean. -/
theorem qIntPoly_bar_covariant {q p : R} (hqp : q * p = 1) (n : ℕ) :
    qIntPoly p n = p ^ (n - 1) * qIntPoly q n := by
  unfold qIntPoly
  rw [Finset.mul_sum]
  conv_lhs => rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun j hj => ?_
  simp only [Finset.mem_range] at hj
  have hsplit : p ^ (n - 1) = p ^ (n - 1 - j) * p ^ j := by
    rw [← pow_add]; congr 1; omega
  rw [hsplit, mul_assoc, ← mul_pow, mul_comm p, hqp, one_pow, mul_one]

/-- **The separating statement, in usable contrapositive form.**

If the geometric form were bar-even at `n` — i.e. `qIntPoly q⁻¹ n = qIntPoly q n`
— then the covariance factor `q⁻¹^(n−1)` must act trivially on it.  Combined with
`qIntPoly_bar_covariant`, bar-evenness of the geometric form forces

    `(q⁻¹^(n−1) − 1) · qIntPoly q n = 0`,

so it holds only in the degenerate cases: `n ≤ 1` (where the sum is `0` or `1`),
`q^(n−1) = 1`, or `qIntPoly q n = 0`.  Away from those, the geometric form is
genuinely not bar-even, so it cannot carry a bar-even quantity. -/
theorem qIntPoly_bar_even_forces_degenerate {q p : R} (hqp : q * p = 1) (n : ℕ)
    (hbar : qIntPoly p n = qIntPoly q n) :
    (p ^ (n - 1) - 1) * qIntPoly q n = 0 := by
  have h := qIntPoly_bar_covariant hqp n
  rw [hbar] at h
  -- `qIntPoly q n = q⁻¹^(n-1) * qIntPoly q n`, so the bracket annihilates it.
  rw [sub_mul, one_mul, ← h, sub_self]

/-- **The two forms are not interchangeable under bar.**  Concretely at `n = 2`:
balanced is fixed by `σ`, geometric is scaled by `q⁻¹`.  Recorded as the smallest
witness that the distinction is real rather than formal. -/
theorem bar_distinguishes_at_two {q : R} (hq : IsUnit q) :
    qIntBal (Ring.inverse q) 2 = qIntBal q 2 ∧
      qIntPoly (Ring.inverse q) 2 = Ring.inverse q * qIntPoly q 2 := by
  refine ⟨qIntBal_bar_even q 2, ?_⟩
  have h := qIntPoly_bar_covariant (Ring.mul_inverse_cancel q hq) 2
  simpa using h

/-! ### Axiom audit — these must depend on nothing but Lean's own axioms. -/

-- #print axioms qIntBal_bar_even
-- #print axioms qIntPoly_bar_covariant
-- #print axioms qIntPoly_bar_even_forces_degenerate
-- #print axioms bar_distinguishes_at_two

end QOU.Mass.QIntegerBarParity
