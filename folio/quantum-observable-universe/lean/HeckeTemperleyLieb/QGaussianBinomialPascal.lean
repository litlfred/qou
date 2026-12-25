import HeckeTemperleyLieb.QPartitionCombinatorics
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# QOU.MathlibExt.QGaussianBinomialPascal — q-Pascal + concrete Rogers–Szegő

Companion to `QPartitionCombinatorics` (bean `5ldf`, epic `08a2`). Supplies the **q-Pascal
recurrence** for the Gaussian binomial `qBinom`, the primitive that #2807's `qBinom` shipped
without, derived from the `qBracket_add` addition identity (#2817), and the **concrete
balanced Rogers–Szegő polynomial** `H_n(t;q) = Σ_k [n choose k]_q tᵏ`.

The q-Pascal rule is stated in the **`m`-parametrised** form (`n = k+1+m`) so every index is a
sum, never a `Nat` subtraction — the cleanest shape for downstream rewriting.

## Normalization caveat — balanced `H_n` does NOT instantiate `FollowsRogersSzego`

`BindingQHermiteOscillator.FollowsRogersSzego` (#2800) encodes the **standard**
three-term recurrence `H_{m+2} = (1+t)H_{m+1} − (1−q^{m+1})·t·H_m`. That holds for the
**standard** `(q;q)`-normalized Rogers–Szegő (`QOU.Machinery.QPochhammer.qBinomial`). The
`qBinom` here is the **balanced** `(qⁿ−q⁻ⁿ)/(q−q⁻¹)` binomial, whose q-Pascal carries `q^{±}`
factors; feeding it through the same derivation gives a **scaled-argument** q-difference
relation (mixing `H_n(t)` and `H_n(t/q)`), not the clean `(1−qⁿ)` 3-term. So the concrete
balanced `H_n` below is a faithful object with verified low-order values, but instantiating
the *standard* class needs the *standard* q-Pascal — a separate follow-on (bean `5ldf`).
-/

namespace QOU.MathlibExt.QPartitionCombinatorics

/-- **q-Pascal rule** for the Gaussian binomial over a commutative ring (`m`-parametrised,
`n = k+1+m`), wherever `[k+1]_q!` and `[m+1]_q!` are units:
`[k+m+2 choose k+1]_q = q^{m+1}·[k+1+m choose k]_q + q^{-(k+1)}·[k+1+m choose k+1]_q`.
Split the top bracket by `qBracket_add_inverse`; each half cancels one bracket below. -/
theorem qBinom_pascal_of_isUnit {R : Type*} [CommRing R] {q : R} (k m : ℕ)
    (hk : IsUnit (qFactorial q (k + 1))) (hm : IsUnit (qFactorial q (m + 1))) :
    qBinom q (k + m + 2) (k + 1)
      = q ^ (m + 1) * qBinom q (k + 1 + m) k
        + Ring.inverse q ^ (k + 1) * qBinom q (k + 1 + m) (k + 1) := by
  rw [qFactorial_succ, IsUnit.mul_iff] at hk hm
  have s1 : k + m + 2 - (k + 1) = m + 1 := by omega
  have s2 : k + 1 + m - k = m + 1 := by omega
  have s3 : k + 1 + m - (k + 1) = m := by omega
  have e : qFactorial q (k + m + 2)
      = (q ^ (m + 1) * qBracket q (k + 1) + Ring.inverse q ^ (k + 1) * qBracket q (m + 1))
        * qFactorial q (k + 1 + m) := by
    rw [← qBracket_add_inverse, show k + m + 2 = (k + 1 + m) + 1 by omega, qFactorial_succ,
      show k + 1 + m + 1 = k + 1 + (m + 1) by omega]
  have a := Ring.mul_inverse_cancel _ hk.1
  have b := Ring.mul_inverse_cancel _ hm.1
  simp only [qBinom, s1, s2, s3, e, qFactorial_succ q k, qFactorial_succ q m, Ring.mul_inverse_rev]
  linear_combination
    (q ^ (m + 1) * qFactorial q (k + 1 + m) * Ring.inverse (qFactorial q k)
        * Ring.inverse (qFactorial q m) * Ring.inverse (qBracket q (m + 1))) * a
      + (Ring.inverse q ^ (k + 1) * qFactorial q (k + 1 + m) * Ring.inverse (qFactorial q k)
        * Ring.inverse (qFactorial q m) * Ring.inverse (qBracket q (k + 1))) * b

/-- The q-Pascal rule for real `q > 1`, where every factorial is a unit. -/
theorem qBinom_pascal {q : ℝ} (hq : 1 < q) (k m : ℕ) :
    qBinom q (k + m + 2) (k + 1)
      = q ^ (m + 1) * qBinom q (k + 1 + m) k
        + q ^ (-((k : ℤ) + 1)) * qBinom q (k + 1 + m) (k + 1) := by
  rw [qBinom_pascal_of_isUnit k m (qFactorial_ne_zero hq _).isUnit (qFactorial_ne_zero hq _).isUnit,
    Ring.inverse_eq_inv', inv_pow, zpow_neg, ← Nat.cast_succ, zpow_natCast]

open scoped BigOperators

section RogersSzego

variable {R : Type*} [CommRing R]

/-- The **(balanced) Rogers–Szegő polynomial** value
`H_n(t;q) = Σ_{k=0}^n [n choose k]_q · tᵏ`, in the balanced `qBinom`. The q-oscillator /
continuous q-Hermite generating polynomial (balanced normalization — see the file's
normalization caveat). -/
noncomputable def rogersSzego (q t : R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range (n + 1), qBinom q n k * t ^ k

/-- `H_0(t;q) = 1`. -/
theorem rogersSzego_zero (q t : R) : rogersSzego q t 0 = 1 := by
  simp [rogersSzego, qBinom]

/-- `H_1(t;q) = 1 + t` when `q − q⁻¹` is a unit (the boundary value the even/odd-vanishing
argument needs — at `t = −1`, `H_1 = 0`). -/
theorem rogersSzego_one (q t : R) (h : IsUnit (q - Ring.inverse q)) :
    rogersSzego q t 1 = 1 + t := by
  simp [rogersSzego, Finset.sum_range_succ, qBinom, qFactorial_succ, qBracket_one_of_isUnit h]

/-- `H_2(t;q) = 1 + [2]_q·t + t²` with `[2]_q = q + q⁻¹` (balanced), when `q − q⁻¹` and
`q + q⁻¹` are units. The middle coefficient is the first place where the balanced and standard
normalizations differ (`q+q⁻¹` here, `1+q` for the standard `(q;q)` Rogers–Szegő). -/
theorem rogersSzego_two (q t : R) (h : IsUnit (q - Ring.inverse q))
    (h' : IsUnit (q + Ring.inverse q)) :
    rogersSzego q t 2 = 1 + (q + Ring.inverse q) * t + t ^ 2 := by
  simp [rogersSzego, Finset.sum_range_succ, qBinom, qFactorial_succ, qBracket_one_of_isUnit h,
    qBracket_two_of_isUnit h, Ring.mul_inverse_cancel _ h']

end RogersSzego

end QOU.MathlibExt.QPartitionCombinatorics
