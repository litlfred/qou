import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical
import HeckeTemperleyLieb.QHookDimensionBalanced

/-!
# QOU.Eightfold.OcneanuTwoThreeNotProportional — the `N=2` and `N=3` weight ratios differ

Bean `qou-bhfg`. Companion to
`docs/audits/2026-08-25-n3-exclusion-provenance-audit.md` (route 3).

## What this closes

One of the seven `N = 3` exclusions is *"re-tune the Ocneanu parameter to
`N = 3`"*, excluded because **the `N=2` and `N=3` traces are not proportional**.
Its source
(`docs/audits/2026-08-07-two-row-projection-is-the-pairwise-cap.md`) supplies the
closed form

    y_{(2,1)} / y_{(3)}  =  q [2]_q [N−1]_q / [N+2]_q

and then concludes non-proportionality because the ratio *"differs at every `q`
tested"*. **The formula is symbolic; that last step was sampling.** A provenance
audit that reports the row as resting on exact algebra should not leave the
inference resting on a finite sample, so it is proved here instead.

## The identity

At `N = 2` the ratio is `q [2]_q [1]_q / [4]_q`; at `N = 3` it is
`q [2]_q [2]_q / [5]_q`. Cancelling the common nonzero `q [2]_q`, they agree iff
`[1]_q [5]_q = [2]_q [4]_q`. And there is an exact identity:

    [2]_q [4]_q  −  [1]_q [5]_q  =  [3]_q

(an instance of `[a][b] − [a−1][b+1] = [b−a+1]`). So the two ratios agree **iff
`[3]_q = 0`** — a single, checkable condition, rather than a sample.

`qb_three_eq` gives `[3]_q = q² + 1 + q⁻²`, so over an ordered field the
condition fails outright; that discharge is `QOU.Archimedean.OcneanuTwoThreeSubstrate`,
kept separate per §7c. Everything here holds over any commutative ring in which
the denominators are units.

## Scope

This is an identity about `q`-brackets and the quoted ratio formula. It does
**not** re-derive the ratio formula itself from the Hecke weights — that is the
source audit's, consumed here as the definition of what is being compared. It
therefore strengthens the exclusion's *stated reason* from sampled to proved,
and claims nothing further about `N = 3`.

-- Ref: [kassel1995] Ch. VI (`q`-integers and their product identities).
-/

namespace QOU.Eightfold.OcneanuTwoThreeNotProportional

variable {R : Type*} [CommRing R]

/-- The balanced `q`-integer `[n]_q = (qⁿ − q⁻ⁿ)/(q − Ring.inverse q)`, the convention in
which `[2]_q = q + Ring.inverse q` (AGENTS.md §7aa).

> **This duplicates the canonical `QOU.QInteger.qIntBal`** and is kept only so
> the proofs below can `simp [qb]` down to the literal body, exactly as
> `QOU.BraidKnot.AJTrefoil.qInt` is kept for the same reason. The consolidation
> is the equation `qb_eq_canonical` immediately below: same function, one
> canonical meaning, no proof touched. Flagged on PR #5746 by the agent working
> bean `qou-qint`, which is actively bridging duplicate `q`-integer definitions
> — this file was written without checking for one, and would otherwise have
> been another. -/
noncomputable def qb (q : R) (n : ℕ) : R :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

/-- **The consolidation.** `qb` is the canonical balanced `q`-integer. The two
bodies differ only by `Ring.inverse q ^ n` written out. -/
theorem qb_eq_canonical (q : R) (n : ℕ) : qb q n = QOU.QInteger.qIntBal q n := rfl

/-- The `q`-bracket denominator is nonzero exactly when `q² ≠ 1` — which is, by
`QOU.Eightfold.HeckeBraidingNonSymmetric.double_braiding_eq_one_iff`, exactly
the condition that the braiding is **not** symmetric. The `q`-integers are
well-defined precisely on the non-symmetric locus. -/
theorem isUnit_sub_inverse (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    IsUnit (q - Ring.inverse q) :=
  QOU.Mass.QHookDimensionBalanced.sub_inverse_isUnit hq hq2

/-- `[2]_q = q + Ring.inverse q` — the convention-fixing case (AGENTS.md §7aa). -/
theorem qb_two_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qb q 2 = q + Ring.inverse q := by
  rw [qb, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (isUnit_sub_inverse q hq hq2)]
  ring

/-- `[3]_q = q² + 1 + q⁻²`. This is the quantity the whole comparison reduces
to, so it is worth having in expanded form. -/
theorem qb_three_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qb q 3 = q ^ 2 + 1 + Ring.inverse q ^ 2 := by
  rw [qb, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (isUnit_sub_inverse q hq hq2)]
  linear_combination -((q - Ring.inverse q) * (Ring.mul_inverse_cancel _ hq))

/-- `[4]_q = q³ + q + Ring.inverse q + q⁻³`. -/
theorem qb_four_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qb q 4 = q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3 := by
  rw [qb, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (isUnit_sub_inverse q hq hq2)]
  linear_combination -(((q - Ring.inverse q)*(q + Ring.inverse q)) * (Ring.mul_inverse_cancel _ hq))

/-- `[5]_q = q⁴ + q² + 1 + q⁻² + q⁻⁴`. -/
theorem qb_five_eq (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qb q 5 = q ^ 4 + q ^ 2 + 1 + Ring.inverse q ^ 2 + Ring.inverse q ^ 4 := by
  rw [qb, eq_comm, Ring.eq_mul_inverse_iff_mul_eq _ _ _ (isUnit_sub_inverse q hq hq2)]
  linear_combination -(((q - Ring.inverse q)*(q^2 + q*Ring.inverse q + Ring.inverse q^2 + 1)) * (Ring.mul_inverse_cancel _ hq))

/-- **The general shift identity.** `[n+1]_q [n+3]_q − [n]_q [n+4]_q = [3]_q`
for **every** `n` — the right-hand side does not depend on `n`.

This is the statement the exclusion actually wants. Comparing the Ocneanu weight
ratio at `N` and at `N+1` reduces to this cross-product difference, and it is
`[3]_q` at every `N`. So re-tuning does not fail to reproduce the `N = 2`
weighting *only* at `N = 3`: **every** adjacent pair of `N` re-weights, and
always by the same amount. -/
theorem qb_shift_identity (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (n : ℕ) :
    qb q (n + 1) * qb q (n + 3) - qb q n * qb q (n + 4) = qb q 3 := by
  have ed : (q - Ring.inverse q) * Ring.inverse (q - Ring.inverse q) = 1 := Ring.mul_inverse_cancel _ (isUnit_sub_inverse q hq hq2)
  have eX : q ^ n * Ring.inverse q ^ n = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel _ hq, one_pow]
  simp only [qb, pow_add]
  linear_combination (q ^ 3 - Ring.inverse q ^ 3) * Ring.inverse (q - Ring.inverse q) * (q ^ n * Ring.inverse q ^ n) * ed
    + (q ^ 3 - Ring.inverse q ^ 3) * Ring.inverse (q - Ring.inverse q) * eX

/-- **The identity.** `[2]_q [4]_q − [1]_q [5]_q = [3]_q`.

This is what replaces *"differs at every `q` tested"*: the discrepancy between
the two weight ratios is not merely nonzero on a sample, it is exactly `[3]_q`. -/
theorem qb_two_four_sub_one_five (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qb q 2 * qb q 4 - qb q 1 * qb q 5 = qb q 3 :=
  qb_shift_identity q hq hq2 1

/-- **The gate.** The `N=2` and `N=3` Ocneanu weight ratios are equal **iff**
`[3]_q = 0`.

Stated as an `iff` deliberately: it says exactly what would have to happen for
the two traces to be proportional, rather than asserting they are not. The
archimedean file rules the right-hand side out. -/
theorem ratio_eq_iff_qb_three_eq_zero (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (h2 : IsUnit (qb q 2)) (h4 : IsUnit (qb q 4)) (h5 : IsUnit (qb q 5)) :
    q * qb q 2 * qb q 1 * Ring.inverse (qb q 4) = q * qb q 2 * qb q 2 * Ring.inverse (qb q 5) ↔
      qb q 3 = 0 := by
  have hid := qb_two_four_sub_one_five q hq hq2
  rw [Ring.eq_mul_inverse_iff_mul_eq _ _ _ h5, mul_right_comm, eq_comm,
    Ring.eq_mul_inverse_iff_mul_eq _ _ _ h4]
  constructor
  · intro h
    have hc : qb q 2 * qb q 4 - qb q 1 * qb q 5 = 0 := by
      refine (hq.mul h2).mul_left_cancel ?_
      linear_combination h
    linear_combination hc - hid
  · intro h3
    linear_combination q * qb q 2 * hid + q * qb q 2 * h3

end QOU.Eightfold.OcneanuTwoThreeNotProportional
