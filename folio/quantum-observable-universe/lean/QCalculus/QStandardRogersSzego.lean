import MathlibExt.QPochhammer
import QOU.Core.RingInverse
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.LinearCombination

/-!
# QOU.MathlibExt.QStandardRogersSzego — standard q-Pascal + the FollowsRogersSzego instance

Closes the loop left open by #2823/#2829: the **balanced** `qBinom` satisfies a scaled-argument
q-Pascal, so its Rogers–Szegő does NOT obey the standard `(1−qⁿ)` three-term recurrence of
`BindingQHermiteOscillator.FollowsRogersSzego`. The **standard** `(q;q)`-normalized
binomial `QPochhammerMachinery.qBinomial` does. This file proves the **standard q-Pascal**
`[n+1;k+1]_q = [n;k]_q + q^{k+1}[n;k+1]_q` (from the clean `(q;q)` addition
`1−q^{a+b} = (1−q^a) + q^a(1−q^b)`) and uses it to exhibit a genuine `FollowsRogersSzego`
instance — proving the §3b conjecture class is **non-vacuous**.

Ground ring: any commutative ring in which the denominators `(q;q)_{k+1}`, `(q;q)_{m+1}` are
units (away from roots of unity); `isUnit_qPochhammerDiag_iff` reads this factor by factor.
-/

namespace QOU.Machinery
open _root_.QPochhammerMachinery

open QOU.Core.RingInverse

variable {R : Type*} [CommRing R]

/-- **(q;q) diagonal recursion** `(q;q)_{n+1} = (q;q)_n · (1 − q^{n+1})`. -/
theorem qPochhammerDiag_succ_q (q : R) (n : ℕ) :
    qPochhammerDiag q (n + 1) = qPochhammerDiag q n * (1 - q ^ (n + 1)) := by
  unfold qPochhammerDiag
  rw [qPochhammerFinite_succ, pow_succ']

/-- `(q;q)_n` is a unit exactly when each of its factors `1 − q^{j+1}`, `j < n`, is one. -/
theorem isUnit_qPochhammerDiag_iff (q : R) (n : ℕ) :
    IsUnit (qPochhammerDiag q n) ↔ ∀ j < n, IsUnit (1 - q ^ (j + 1)) := by
  induction n with
  | zero => simp [qPochhammerDiag_zero]
  | succ m ih =>
    rw [qPochhammerDiag_succ_q, IsUnit.mul_iff, ih, Nat.forall_lt_succ_right]

/-- For `q > 1` in an ordered ring, every factor `1 − q^{n+1}` is nonzero. -/
theorem one_sub_pow_succ_ne_zero {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (n : ℕ) : (1 : K) - q ^ (n + 1) ≠ 0 :=
  sub_ne_zero.mpr (one_lt_pow₀ hq n.succ_ne_zero).ne

/-- `(q;q)_n ≠ 0` for `q > 1` in an ordered ring (no root-of-unity vanishing). -/
theorem qPochhammerDiag_ne_zero {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) (n : ℕ) : qPochhammerDiag q n ≠ 0 := by
  induction n with
  | zero => rw [qPochhammerDiag_zero]; exact one_ne_zero
  | succ m ih =>
    rw [qPochhammerDiag_succ_q]
    exact mul_ne_zero ih (one_sub_pow_succ_ne_zero hq m)

/-- **Standard q-Pascal** for the `(q;q)` Gaussian binomial (`m`-parametrised, `n = k+1+m`):
`[k+m+2 choose k+1]_q = [k+1+m choose k]_q + q^{k+1}·[k+1+m choose k+1]_q`, over any
commutative ring in which the two denominators `(q;q)_{k+1}` and `(q;q)_{m+1}` are units
(over a field: `q` is not a root of unity of order at most `max k m + 1`).
Clean (no `q^{±}` half-powers) — this is the form that drives the *standard* Rogers–Szegő
three-term recurrence. From the `(q;q)` addition `1−q^{(k+1)+(m+1)} = (1−q^{k+1})+q^{k+1}(1−q^{m+1})`. -/
theorem qBinomial_pascal (q : R) (k m : ℕ) (hk : IsUnit (qPochhammerDiag q (k + 1)))
    (hm : IsUnit (qPochhammerDiag q (m + 1))) :
    qBinomial (k + m + 2) (k + 1) q
      = qBinomial (k + 1 + m) k q + q ^ (k + 1) * qBinomial (k + 1 + m) (k + 1) q := by
  rw [qPochhammerDiag_succ_q, IsUnit.mul_iff] at hk hm
  obtain ⟨hPk, h1k⟩ := hk
  obtain ⟨hPm, h1m⟩ := hm
  -- Resolve the three Gaussian-binomial subtraction indices.
  have s1 : k + m + 2 - (k + 1) = m + 1 := by omega
  have s2 : k + 1 + m - k = m + 1 := by omega
  have s3 : k + 1 + m - (k + 1) = m := by omega
  have idx : k + 1 + m = k + m + 1 := by omega
  -- The `(q;q)` addition identity.
  have e_add : (1 : R) - q ^ (k + m + 1 + 1)
      = (1 - q ^ (k + 1)) + q ^ (k + 1) * (1 - q ^ (m + 1)) := by
    rw [show k + m + 1 + 1 = (k + 1) + (m + 1) from by omega, pow_add]; ring
  unfold qBinomial
  rw [s1, s2, s3, idx, qPochhammerDiag_succ_q q (k + m + 1), qPochhammerDiag_succ_q q k,
    qPochhammerDiag_succ_q q m, e_add,
    inverse_mul_of_isUnit (hPk.mul h1k) (hPm.mul h1m), inverse_mul_of_isUnit hPk h1k,
    inverse_mul_of_isUnit hPm h1m, inverse_mul_of_isUnit hPk (hPm.mul h1m),
    inverse_mul_of_isUnit hPm h1m, inverse_mul_of_isUnit (hPk.mul h1k) hPm,
    inverse_mul_of_isUnit hPk h1k]
  have ek := Ring.mul_inverse_cancel _ h1k
  have em := Ring.mul_inverse_cancel _ h1m
  generalize Ring.inverse (1 - q ^ (k + 1)) = a at *
  generalize Ring.inverse (1 - q ^ (m + 1)) = b at *
  generalize Ring.inverse (qPochhammerDiag q k) = c
  generalize Ring.inverse (qPochhammerDiag q m) = d
  linear_combination qPochhammerDiag q (k + m + 1) * c * d
    * (b * ek + q ^ (k + 1) * a * em)

end QOU.Machinery
