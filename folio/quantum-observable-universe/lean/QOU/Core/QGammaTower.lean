import Mathlib.Algebra.Ring.GeomSum
import HeckeTemperleyLieb.RingZpow
import Mathlib.RingTheory.Ideal.Span
import MathlibExt.SymmetricGroupPoincare
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.QGammaTower — the q-Gamma functional equations at integers, and the divided-power tower

The analytic `Γ_q` (Jackson 1905) and its continuation are in `QOU.Core.QGammaStep` and
`QOU.Core.QGammaAtlas`; this file is the **algebraic shadow** that holds over any commutative
ring `R` with `q : R`, no ordering and no `ℝ` (§7c). It states, with no `sorry`:

* `qInt`, `qFact`: `[n]_q = Σ_{i<n} qⁱ` and `[n]_q! = Π_{i<n} [i+1]_q`.
* `qInt_add`: `[a+b] = [a] + qᵃ [b]`; `qInt_mul`: `[mn]_q = [m]_q · [n]_{q^m}` (the discrete
  core of the multiplication formula: `q ↦ q^m` is the tower step).
* `qGammaNat`: `Γ_q(n+1) = [n]_q!`, and `qGammaNat_succ`: `Γ_q(n+2) = [n+1]_q Γ_q(n+1)`.
* `qPoch_eq`: `(q;q)_n = (1−q)ⁿ [n]_q!`, so `Γ_q(n+1) = (q;q)_n/(1−q)ⁿ`: this is the
  integer-point value that `QGammaStep.stage_at_q` gives from the infinite product.
* `qBinom` (Pascal recursion) with `qBinom_mul_fact`:
  `[k+m choose k]_q · [k]_q! · [m]_q! = [k+m]_q!`, i.e. the q-binomial is the ratio
  `Γ_q(k+m+1)/(Γ_q(k+1) Γ_q(m+1))`, stated division-free.
* `dpow`: the divided power `X^{(n)} = Xⁿ/[n]_q!` over a field, with
  `dpow_succ_mul`: `[n+1]_q · X^{(n+1)} = X · X^{(n)}`.

Not here (cited, not formalised): Bohr–Mollerup-type uniqueness of `Γ_q` (Askey 1978; Moak 1981),
the analytic multiplication formula, the classical limit `q → 1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.QGammaTower

open Finset

section CommRing
variable {R : Type*} [CommRing R] (q : R)

/-- `[n]_q = 1 + q + ⋯ + q^{n−1}`. -/
def qInt (n : ℕ) : R := ∑ i ∈ range n, q ^ i

/-- `[n]_q! = [1]_q [2]_q ⋯ [n]_q`. -/
def qFact : ℕ → R
  | 0 => 1
  | n + 1 => qFact n * qInt q (n + 1)

@[simp] theorem qInt_zero : qInt q 0 = 0 := by simp [qInt]
@[simp] theorem qInt_one : qInt q 1 = 1 := by simp [qInt]
@[simp] theorem qFact_zero : qFact q 0 = 1 := rfl
theorem qFact_succ (n : ℕ) : qFact q (n + 1) = qFact q n * qInt q (n + 1) := rfl

theorem qInt_succ (n : ℕ) : qInt q (n + 1) = qInt q n + q ^ n := by
  simp [qInt, Finset.sum_range_succ]

/-- `[a + b]_q = [a]_q + qᵃ [b]_q`. -/
theorem qInt_add (a b : ℕ) : qInt q (a + b) = qInt q a + q ^ a * qInt q b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [← add_assoc, qInt_succ, qInt_succ, ih]; ring

/-- `[m n]_q = [m]_q · [n]_{q^m}`: the multiplication step `q ↦ q^m`. -/
theorem qInt_mul (m n : ℕ) : qInt q (m * n) = qInt q m * qInt (q ^ m) n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, qInt_add, ih, qInt_succ (q ^ m) n, pow_mul]; ring

/-- **`Γ_q` at the positive integers**: `Γ_q(n+1) = [n]_q!`. -/
def qGammaNat (n : ℕ) : R := qFact q n

/-- **The q-functional equation at integers**: `Γ_q(n+2) = [n+1]_q Γ_q(n+1)`. -/
theorem qGammaNat_succ (n : ℕ) :
    qGammaNat q (n + 1) = qInt q (n + 1) * qGammaNat q n := by
  simp [qGammaNat, qFact_succ, mul_comm]

/-- `Γ_q(1) = 1`. -/
theorem qGammaNat_zero : qGammaNat q 0 = 1 := rfl

/-- `(q;q)_n = Π_{i<n} (1 − q^{i+1})`. -/
def qPoch (n : ℕ) : R := ∏ i ∈ range n, (1 - q ^ (i + 1))

theorem one_sub_pow_eq (n : ℕ) : 1 - q ^ n = (1 - q) * qInt q n := by
  rw [mul_comm]; exact (geom_sum_mul_neg q n).symm

/-- `(q;q)_n = (1 − q)ⁿ [n]_q!`: the infinite-product `Γ_q` at integers is the q-factorial. -/
theorem qPoch_eq (n : ℕ) : qPoch q n = (1 - q) ^ n * qFact q n := by
  induction n with
  | zero => simp [qPoch]
  | succ n ih =>
    have : qPoch q (n + 1) = qPoch q n * (1 - q ^ (n + 1)) := by simp [qPoch, Finset.prod_range_succ]
    rw [this, ih, one_sub_pow_eq, qFact_succ]; ring


/-- `[n]_q! = Π_{i<n} [i+1]_q` as a product. -/
theorem qFact_eq_prod (n : ℕ) : qFact q n = ∏ i ∈ range n, qInt q (i + 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [qFact_succ, ih, Finset.prod_range_succ]

/-- **Poincaré polynomial of `S_n`**: `Σ_{w ∈ S_n} q^{ℓ(w)} = [n]_q!`. -/
theorem sum_pow_length_eq_qFact (n : ℕ) :
    ∑ w : Equiv.Perm (Fin n), q ^ PermutationEnumeration.coxeterLength w = qFact q n := by
  rw [SymmetricGroupPoincare.sum_pow_length q n, qFact_eq_prod]; rfl

/-- **`Π_{m ≤ n} (1 − q^m) = (1 − q)ⁿ Σ_{w ∈ S_n} q^{ℓ(w)}`**: the Pochhammer product is the
length generating function of the symmetric group. -/
theorem qPoch_eq_sum_length (n : ℕ) :
    qPoch q n = (1 - q) ^ n * ∑ w : Equiv.Perm (Fin n), q ^ PermutationEnumeration.coxeterLength w := by
  rw [sum_pow_length_eq_qFact, qPoch_eq]

/-- The q-binomial `[k+m choose k]_q`, by the Pascal recursion
`B(k+1, m+1) = B(k, m+1) + q^{k+1} B(k+1, m)`. -/
def qBinom : ℕ → ℕ → R
  | 0, _ => 1
  | _ + 1, 0 => 1
  | k + 1, m + 1 => qBinom k (m + 1) + q ^ (k + 1) * qBinom (k + 1) m

/-- **q-binomial = ratio of q-Gammas** (division-free):
`[k+m choose k]_q · [k]_q! · [m]_q! = [k+m]_q!`. -/
theorem qBinom_mul_fact (k m : ℕ) :
    qBinom q k m * qFact q k * qFact q m = qFact q (k + m) := by
  induction k generalizing m with
  | zero => simp [qBinom]
  | succ k ihk =>
    induction m with
    | zero => simp [qBinom]
    | succ m ihm =>
      have h1 := ihk (m + 1)
      have hs : qInt q (k + 1 + (m + 1)) = qInt q (k + 1) + q ^ (k + 1) * qInt q (m + 1) :=
        qInt_add q (k + 1) (m + 1)
      have e1 : qFact q (k + 1 + (m + 1)) = qFact q (k + m + 1) * qInt q (k + 1 + (m + 1)) := by
        rw [show k + 1 + (m + 1) = (k + m + 1) + 1 by ring, qFact_succ]
      have e2 : qFact q (k + (m + 1)) = qFact q (k + m + 1) := by rw [show k + (m + 1) = k + m + 1 by ring]
      have e3 : qFact q (k + 1 + m) = qFact q (k + m + 1) := by rw [show k + 1 + m = k + m + 1 by ring]
      rw [e2] at h1
      rw [e3] at ihm
      rw [e1, hs, qBinom, qFact_succ q k, qFact_succ q m]
      rw [qFact_succ q m] at h1
      rw [qFact_succ q k] at ihm
      linear_combination (qInt q (k + 1)) * h1 + (q ^ (k + 1) * qInt q (m + 1)) * ihm


/-! ## The sheet ideals (division-free)

`cPoch q a j = Π_{i<j} (1 − a qⁱ)` is the denominator `c_j` of sheet `j` of `G_q`
(`QGammaAtlas.c`, over `ℚ`). Here it is stated over any commutative ring, so `a` may be the
variable of `R[a]`. The chain `(c_0) ⊇ (c_1) ⊇ ⋯` of principal ideals and its vanishing loci are
the algebraic data of the continuation; this is a statement about `c_j` only and says nothing
about how it relates to other continuation formalisms. -/

/-- `c_j(a) = Π_{i<j} (1 − a qⁱ)`. -/
def cPoch (a : R) (j : ℕ) : R := ∏ i ∈ range j, (1 - a * q ^ i)

@[simp] theorem cPoch_zero (a : R) : cPoch q a 0 = 1 := by simp [cPoch]

theorem cPoch_succ (a : R) (j : ℕ) : cPoch q a (j + 1) = cPoch q a j * (1 - a * q ^ j) := by
  simp [cPoch, Finset.prod_range_succ]

theorem cPoch_dvd (a : R) {j k : ℕ} (h : j ≤ k) : cPoch q a j ∣ cPoch q a k := by
  induction k, h using Nat.le_induction with
  | base => exact dvd_rfl
  | succ k _ ih => rw [cPoch_succ]; exact ih.mul_right _

/-- **The chain of sheet ideals**: `(c_0) ⊇ (c_1) ⊇ ⋯`. -/
theorem sheetIdeal_antitone (a : R) :
    Antitone fun j => Ideal.span ({cPoch q a j} : Set R) := by
  intro j k h
  exact (Ideal.span_singleton_le_span_singleton).mpr (cPoch_dvd q a h)

/-- `(c_0) = ⊤`: sheet `0` has no denominator. -/
theorem sheetIdeal_zero (a : R) : Ideal.span ({cPoch q a 0} : Set R) = ⊤ := by
  simp

/-- **Regions decrease**: if `c_k(a)` is a unit (the point lies on sheet `k`), so is every
`c_j(a)` with `j ≤ k`. -/
theorem isUnit_cPoch_of_le (a : R) {j k : ℕ} (h : j ≤ k) (hk : IsUnit (cPoch q a k)) :
    IsUnit (cPoch q a j) :=
  isUnit_of_dvd_unit (cPoch_dvd q a h) hk

/-- **Poles**: over a domain, `c_j(a) = 0` iff `a qⁱ = 1` for some `i < j`
(the excluded points `x = −i` of `Γ_q`). -/
theorem cPoch_eq_zero_iff [IsDomain R] (a : R) (j : ℕ) :
    cPoch q a j = 0 ↔ ∃ i < j, a * q ^ i = 1 := by
  unfold cPoch
  rw [Finset.prod_eq_zero_iff]
  simp only [Finset.mem_range]
  refine exists_congr fun i => and_congr_right fun _ => ?_
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

end CommRing

section Units
variable {K : Type*} [CommRing K] (q : K)

/-! Divided powers, the integer-point beta function and the finite theta function over a
commutative ring: every denominator is inverted through `Ring.inverse`, and each statement
assumes only that the denominators it inverts are units (over a field: nonzero). Base-ring
strangler, milestone `qou-ifwe`, owner ruling 2026-12-07 ("No fractions"). -/

/-- The divided power `X^{(n)} = Xⁿ / [n]_q!` (through the ring inverse). -/
noncomputable def dpow (X : K) (n : ℕ) : K := X ^ n * Ring.inverse (qFact q n)

/-- **Divided-power recursion**: `[n+1]_q · X^{(n+1)} = X · X^{(n)}` (when `[n+1]_q!` is a unit). -/
theorem dpow_succ_mul (X : K) (n : ℕ) (h : IsUnit (qFact q (n + 1))) :
    qInt q (n + 1) * dpow q X (n + 1) = X * dpow q X n := by
  rw [qFact_succ] at h
  have hn : IsUnit (qFact q n) := isUnit_of_mul_isUnit_left h
  have hi : IsUnit (qInt q (n + 1)) := isUnit_of_mul_isUnit_right h
  have e1 := Ring.mul_inverse_cancel _ hn
  have e2 := Ring.mul_inverse_cancel _ hi
  unfold dpow
  rw [qFact_succ, Ring.mul_inverse_rev]
  grind

/-- `X^{(n)} · [n]_q! = Xⁿ`. -/
theorem dpow_mul_fact (X : K) (n : ℕ) (h : IsUnit (qFact q n)) :
    dpow q X n * qFact q n = X ^ n := by
  unfold dpow; rw [mul_assoc, Ring.inverse_mul_cancel _ h, mul_one]

/-- **Symmetry of the q-binomial**: `[k+m choose k] = [k+m choose m]`, when `[k+m]_q!` is a unit. -/
theorem qBinom_comm (k m : ℕ) (h : IsUnit (qFact q (k + m))) : qBinom q k m = qBinom q m k := by
  have h1 := qBinom_mul_fact q k m
  have h2 := qBinom_mul_fact q m k
  rw [add_comm m k] at h2
  have hkm : IsUnit (qFact q k * qFact q m) := by
    rw [← h1, mul_assoc] at h; exact isUnit_of_mul_isUnit_right h
  have : (qBinom q k m - qBinom q m k) * (qFact q k * qFact q m) = 0 := by
    linear_combination h1 - h2
  exact sub_eq_zero.mp ((hkm.mul_left_eq_zero).mp this)

/-- **Bar involution** (`q ↦ q⁻¹`): `q^{n} [n+1]_{q⁻¹} = [n+1]_q`, i.e.
`[m]_{q⁻¹} = q^{−(m−1)} [m]_q`. -/
theorem qInt_inv (hq : IsUnit q) (n : ℕ) :
    q ^ n * qInt (Ring.inverse q) (n + 1) = qInt q (n + 1) := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  induction n with
  | zero => simp [qInt]
  | succ n ih =>
    have e : qInt (Ring.inverse q) (n + 1 + 1) = 1 + Ring.inverse q * qInt (Ring.inverse q) (n + 1) := by
      rw [show n + 1 + 1 = 1 + (n + 1) by ring, qInt_add]; simp [qInt]
    rw [e, qInt_succ q (n + 1), ← ih]
    grind

/-- The integer-point beta function `B_q(m, n) = [m]!·[n]!/[m+n]!`
(`= Γ_q(m+1)Γ_q(n+1)/Γ_q(m+n+2)` up to the shift; it is `1/qBinom` by `qBinom_mul_fact`). -/
noncomputable def qBeta (m n : ℕ) : K := qFact q m * qFact q n * Ring.inverse (qFact q (m + n))

/-- **Cocycle identity** at integers: `B(x,y)·B(x+y,z) = B(y,z)·B(x,y+z)`, when the
q-factorials inverted are units. -/
theorem qBeta_cocycle (x y z : ℕ) (hxy : IsUnit (qFact q (x + y)))
    (hyz : IsUnit (qFact q (y + z))) :
    qBeta q x y * qBeta q (x + y) z = qBeta q y z * qBeta q x (y + z) := by
  unfold qBeta
  rw [show x + (y + z) = x + y + z by ring]
  have e1 := Ring.mul_inverse_cancel _ hxy
  have e2 := Ring.mul_inverse_cancel _ hyz
  grind

/-- **Stage identity, division-free form**: `Pₙ(a)·c_n(a) = (q;q)_n` for the factors
`(1 − q^{k+1})/(1 − a q^k)` of `G_q`, when `c_n(a)` is a unit. -/
theorem stage_mul_cPoch (a : K) (n : ℕ) (hc : IsUnit (cPoch q a n)) :
    (∏ k ∈ range n, ((1 - q ^ (k + 1)) * Ring.inverse (1 - a * q ^ k))) * cPoch q a n =
      qPoch q n := by
  unfold cPoch qPoch at *
  rw [Finset.prod_mul_distrib, ← QOU.QInteger.inverse_prod, mul_assoc,
    Ring.inverse_mul_cancel _ hc, mul_one]

/-- The finite theta function `θₙ(a) = Π_{i<n} (1 − a qⁱ)(1 − q^{i+1}/a)`, truncation of the
Jacobi triple-product theta `(a;q)_∞ (q/a;q)_∞`. -/
noncomputable def theta (n : ℕ) (a : K) : K :=
  ∏ i ∈ range n, ((1 - a * q ^ i) * (1 - q ^ (i + 1) * Ring.inverse a))

/-- **Reflection `θ(q/a) = θ(a)`, exact at every finite `n`** (no boundary term). -/
theorem theta_reflect (hq : IsUnit q) (a : K) (ha : IsUnit a) (n : ℕ) :
    theta q n (q * Ring.inverse a) = theta q n a := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hai : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a ha
  have hinv : Ring.inverse (q * Ring.inverse a) = Ring.inverse q * a := by
    obtain ⟨u, rfl⟩ := ha
    rw [Ring.mul_inverse_rev, Ring.inverse_unit, Ring.inverse_unit, inv_inv, mul_comm]
  unfold theta
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [hinv]
  grind

/-- **Quasi-periodicity with explicit boundary terms**:
`θₙ(qa)·(1 − qⁿ/a) = −a⁻¹ (1 − a qⁿ)·θₙ(a)`. As `n → ∞` with `0<q<1`, `qⁿ → 0` gives the
infinite-product law `θ(qa) = −a⁻¹ θ(a)`, which is stated, not proved, here. -/
theorem theta_shift (hq : IsUnit q) (a : K) (ha : IsUnit a) (n : ℕ) :
    theta q n (q * a) * (1 - q ^ n * Ring.inverse a) =
      -(Ring.inverse a) * (1 - a * q ^ n) * theta q n a := by
  have hqi : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have hai : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a ha
  have hinv : Ring.inverse (q * a) = Ring.inverse q * Ring.inverse a := by
    rw [Ring.mul_inverse_rev, mul_comm]
  induction n with
  | zero => unfold theta; simp; grind
  | succ n ih =>
    unfold theta at *
    rw [Finset.prod_range_succ, Finset.prod_range_succ, hinv]
    rw [hinv] at ih
    grind

end Units

end QOU.Core.QGammaTower
