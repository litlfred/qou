import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.GroupTheory.Divisible
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# The electrical braid relation for exponentials (Lam–Pylyavskyy, Theorem 4.1 and Remark 4.1)

Let `A` be an algebra over a commutative ring `k`, without additive torsion, and
`ε 0, …, ε (m-1)` elements of `A` with

* `ε i` and `ε j` commute for `|i - j| > 1`,
* `2 ε i ε j ε i = 2 t ε i + ε i² ε j + ε j ε i²` for `|i - j| = 1`.

For `t = 1` these are the relations `[eᵢ, eⱼ] = 0`, `[eᵢ, [eᵢ, eⱼ]] = -2 eᵢ` of the electrical Lie
algebra, for `t = 0` the Serre relations of type `A`.

The exponential is written with divided powers, so nothing is divided. `DivPow e` is a sequence
`e⁽⁰⁾, e⁽¹⁾, …` in `A` with `n! e⁽ⁿ⁾ = eⁿ` that is zero from some point on, and
`E.exp a = ∑ aⁿ e⁽ⁿ⁾`. A nilpotent element of an algebra with rational scalars has divided powers
(`DivPow.ofDivisible`), and so do the generators acting on a lattice that is stable under them.

Put `uᵢ(a) = (E i).exp a`. Then

1. `uᵢ(a) uᵢ(b) = uᵢ(a + b)` (`DivPow.exp_mul_exp`);
2. `uᵢ(a) uⱼ(b) = uⱼ(b) uᵢ(a)` for `|i - j| > 1` (`SerreFamily.commute_exp`);
3. `uᵢ(a) uⱼ(b) uᵢ(c) = uⱼ(bc/S) uᵢ(S) uⱼ(ab/S)`, `S = a + c + t abc`, for `|i - j| = 1`, whenever
   `S` is invertible (`SerreFamily.braid`).

Nothing else is assumed: `ε i ^ 2 = 0` is not needed, and `a`, `b`, `c` range over all of `k`, not
only over positive numbers. When `ε i ^ 2 = 0` the ring may have torsion
(`BraidFamily.electrical_braid_deformed`). The symplectic group is treated in
`ElectricalSymplectic`, and the exponential of real matrices in
`QOU.Transcendental.Electrical.ElectricalExpReal`.

## Method

The source checks relation (3) in `SL₂`. For a general `A` there is no map from `SL₂` to use, so
the relation is proved by differentiation. Along the formal path `a(X) = 1 + (a - 1) X`,
`c(X) = c X` both sides satisfy the same first-order equation (`core`) and agree at `X = 0`, and
`S(X)` is an invertible power series because its constant term is `1`. So they agree over `A⟦X⟧`.
After multiplication by `S ^ (2N)` both sides are polynomials in `X`, which can be evaluated at
`X = 1` (`cleared_eq_zero`); there only `S` itself has to be invertible.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Theorem 4.1 and Remark 4.1. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical.ExpBraid

open Finset
open scoped Nat

-- Lean v4.35 port: `DivisibleBy.div_cancel` now asks for `HasUniqueDiv`, which follows from
-- `IsAddTorsionFree` when addition is commutative.
local instance (priority := 100) instHasUniqueDivOfTorsionFree {A : Type*} [Ring A]
    [IsAddTorsionFree A] : HasUniqueDiv A :=
  ⟨fun _ hn a b h => ((AddCommute.all a b).nsmul_right_inj hn).mp h⟩

/-! ## Divided powers of one element -/

/-- Divided powers of `e`: a sequence with `n! e⁽ⁿ⁾ = eⁿ` that vanishes from `top` on. -/
structure DivPow {A : Type*} [Ring A] (e : A) where
  /-- The `n`-th divided power. -/
  pow : ℕ → A
  /-- A bound from which on the divided powers vanish. -/
  top : ℕ
  factorial_nsmul : ∀ n, n ! • pow n = e ^ n
  eq_zero : ∀ n, top ≤ n → pow n = 0

namespace DivPow

variable {A : Type*} [Ring A] {e f : A}

@[simp] theorem pow_zero (E : DivPow e) : E.pow 0 = 1 := by simpa using E.factorial_nsmul 0

@[simp] theorem pow_one (E : DivPow e) : E.pow 1 = e := by simpa using E.factorial_nsmul 1

/-- The image under a ring homomorphism. -/
def map {B : Type*} [Ring B] (η : A →+* B) (E : DivPow e) : DivPow (η e) where
  pow n := η (E.pow n)
  top := E.top
  factorial_nsmul n := by rw [← map_nsmul, E.factorial_nsmul, map_pow]
  eq_zero n hn := by rw [E.eq_zero n hn, map_zero]

/-- A nilpotent element has divided powers when `A` is a divisible group, for example when `A` is
an algebra over the rational numbers. -/
def ofDivisible [IsAddTorsionFree A] [DivisibleBy A ℕ] {N : ℕ} (he : e ^ N = 0) : DivPow e where
  pow n := DivisibleBy.div (e ^ n) (n !)
  top := N
  factorial_nsmul n := DivisibleBy.div_cancel _ n.factorial_ne_zero
  eq_zero n hn := by
    refine ((AddCommute.all _ _).nsmul_right_inj n.factorial_ne_zero).mp ?_
    simp only [DivisibleBy.div_cancel _ n.factorial_ne_zero, smul_zero]
    exact pow_eq_zero_of_le hn he

section Exp

variable {k : Type*} [CommRing k] [Algebra k A]

/-- The exponential `exp (x e) = ∑ xⁿ e⁽ⁿ⁾`. -/
def exp (E : DivPow e) (x : k) : A := ∑ i ∈ range E.top, x ^ i • E.pow i

theorem exp_eq_sum (E : DivPow e) (x : k) {N : ℕ} (h : E.top ≤ N) :
    E.exp x = ∑ i ∈ range N, x ^ i • E.pow i := by
  refine sum_subset (range_subset_range.mpr h) fun i _ hi => ?_
  rw [E.eq_zero i (not_lt.mp fun h => hi (mem_range.mpr h)), smul_zero]

@[simp] theorem exp_zero (E : DivPow e) : E.exp (0 : k) = 1 := by
  rw [E.exp_eq_sum 0 (Nat.le_succ _), sum_range_succ', sum_eq_zero fun i _ => by simp]
  simp

end Exp

variable [IsAddTorsionFree A]

theorem nsmul_cancel {n : ℕ} (hn : n ≠ 0) {x y : A} (h : n • x = n • y) : x = y :=
  ((AddCommute.all x y).nsmul_right_inj hn).mp h

theorem succ_nsmul (E : DivPow e) (n : ℕ) : (n + 1) • E.pow (n + 1) = E.pow n * e := by
  apply nsmul_cancel n.factorial_ne_zero
  rw [smul_smul, mul_comm, ← Nat.factorial_succ, E.factorial_nsmul, ← smul_mul_assoc,
    E.factorial_nsmul, pow_succ]

theorem pow_mul_pow (E : DivPow e) (i j : ℕ) :
    E.pow i * E.pow j = (i + j).choose i • E.pow (i + j) := by
  apply nsmul_cancel (mul_ne_zero i.factorial_ne_zero j.factorial_ne_zero)
  rw [← smul_mul_smul_comm, E.factorial_nsmul, E.factorial_nsmul, smul_smul, ← pow_add,
    ← E.factorial_nsmul, ← Nat.add_choose_mul_factorial_mul_factorial]
  rw [Nat.choose_symm_add]
  congr 1; ring

theorem commute_pow (E : DivPow e) (F : DivPow f) (h : Commute e f) (i j : ℕ) :
    Commute (E.pow i) (F.pow j) := by
  apply nsmul_cancel (mul_ne_zero i.factorial_ne_zero j.factorial_ne_zero)
  rw [← smul_mul_smul_comm, E.factorial_nsmul, F.factorial_nsmul, mul_comm (i !),
    ← smul_mul_smul_comm, E.factorial_nsmul, F.factorial_nsmul, (h.pow_pow i j).eq]

/-- An element that commutes with `e` commutes with its divided powers. -/
theorem mul_pow_comm (E : DivPow e) {v : A} (h : v * e = e * v) (n : ℕ) :
    v * E.pow n = E.pow n * v := by
  apply nsmul_cancel n.factorial_ne_zero
  rw [← mul_smul_comm, ← smul_mul_assoc, E.factorial_nsmul]
  exact ((show Commute v e from h).pow_right n).eq

/-- Moving `z` past a divided power when the second commutator commutes with `e`. -/
theorem mul_pow_add_two (E : DivPow e) {z w v : A} (hw : z * e = e * z + w)
    (hv : w * e = e * w + (v + v)) (hy : v * e = e * v) (n : ℕ) :
    z * E.pow (n + 2) = E.pow (n + 2) * z + E.pow (n + 1) * w + E.pow n * v := by
  have hvp : ∀ n, v * e ^ n = e ^ n * v := fun n => ((show Commute v e from hy).pow_right n).eq
  have hwp : ∀ n : ℕ, w * e ^ (n + 1) = e ^ (n + 1) * w + (2 * (n + 1)) • (e ^ n * v) := by
    intro n
    induction n with
    | zero => simp only [zero_add, _root_.pow_one, hv, _root_.pow_zero, one_mul]; module
    | succ n ih =>
      rw [pow_succ, ← mul_assoc, ih, add_mul, mul_assoc _ w, hv, mul_add, smul_mul_assoc,
        mul_assoc _ v, hy, ← mul_assoc _ e v, ← pow_succ, ← mul_assoc _ e w,
        ← pow_succ, mul_add]
      module
  have hzp : ∀ n : ℕ, z * e ^ (n + 2) = e ^ (n + 2) * z + (n + 2) • (e ^ (n + 1) * w)
      + ((n + 2) * (n + 1)) • (e ^ n * v) := by
    intro n
    induction n with
    | zero =>
      rw [zero_add, pow_two, ← mul_assoc, hw, add_mul, mul_assoc e z, hw, hv, mul_add]
      simp only [_root_.pow_one, _root_.pow_zero, one_mul, zero_add, mul_assoc]
      module
    | succ n ih =>
      rw [pow_succ e (n + 2), ← mul_assoc, ih, add_mul, add_mul, mul_assoc _ z, hw, mul_add,
        smul_mul_assoc, mul_assoc _ w, hv, smul_mul_assoc, mul_assoc _ v, hy, mul_add,
        mul_add _ v v, ← mul_assoc _ e z, ← mul_assoc _ e w, ← mul_assoc _ e v, ← pow_succ,
        ← pow_succ, ← pow_succ]
      module
  apply nsmul_cancel (n + 2).factorial_ne_zero
  have f1 : (n + 2) ! = (n + 2) * (n + 1) ! := Nat.factorial_succ _
  have f2 : (n + 2) ! = (n + 2) * (n + 1) * n ! := by rw [f1, Nat.factorial_succ]; ring
  have g1 : (n + 2) ! • (E.pow (n + 1) * w) = (n + 2) • (e ^ (n + 1) * w) := by
    rw [f1, mul_smul, ← smul_mul_assoc, E.factorial_nsmul]
  have g2 : (n + 2) ! • (E.pow n * v) = ((n + 2) * (n + 1)) • (e ^ n * v) := by
    rw [f2, mul_smul, ← smul_mul_assoc, E.factorial_nsmul]
  have g0 : (n + 2) ! • (E.pow (n + 2) * z) = e ^ (n + 2) * z := by
    rw [← smul_mul_assoc, E.factorial_nsmul]
  rw [← mul_smul_comm, E.factorial_nsmul, hzp, smul_add, smul_add, g0, g1, g2]

section Exp

variable {k : Type*} [CommRing k] [Algebra k A]

/-- Conjugation by an exponential when the second commutator commutes with `e`. -/
theorem mul_exp (E : DivPow e) {z w v : A} (hw : z * e = e * z + w)
    (hv : w * e = e * w + (v + v)) (hy : v * e = e * v) (x : k) :
    z * E.exp x = E.exp x * (z + x • w + x ^ 2 • v) := by
  have key : ∀ i : ℕ, z * (x ^ (i + 2) • E.pow (i + 2)) = x ^ (i + 2) • E.pow (i + 2) * z
      + x ^ (i + 1) • E.pow (i + 1) * x • w + x ^ i • E.pow i * x ^ 2 • v := by
    intro i
    rw [mul_smul_comm, E.mul_pow_add_two hw hv hy]
    simp only [smul_mul_assoc, mul_smul_comm, smul_add, smul_smul]
    congr 2 <;> ring_nf
  calc z * E.exp x = z * ∑ i ∈ range (E.top + 2), x ^ i • E.pow i := by
        rw [← E.exp_eq_sum x (by omega)]
    _ = (∑ i ∈ range (E.top + 2), x ^ i • E.pow i) * z
        + (∑ i ∈ range (E.top + 1), x ^ i • E.pow i) * x • w
        + (∑ i ∈ range E.top, x ^ i • E.pow i) * x ^ 2 • v := by
      rw [sum_range_succ' _ (E.top + 1), sum_range_succ' _ E.top, mul_add, mul_add, mul_sum,
        sum_congr rfl fun i _ => key i, sum_add_distrib, sum_add_distrib,
        sum_range_succ' (fun i => x ^ i • E.pow i) E.top]
      simp only [add_mul, sum_mul]
      simp [hw]
      abel
    _ = E.exp x * (z + x • w + x ^ 2 • v) := by
      rw [← E.exp_eq_sum x (by omega), ← E.exp_eq_sum x (by omega), ← E.exp_eq_sum x le_rfl,
        mul_add, mul_add]

/-- **Lam–Pylyavskyy, Theorem 4.1 (1).** `u(a) u(b) = u(a + b)`.
Ref: [lam-pylyavskyy2015] Theorem 4.1. -/
theorem exp_mul_exp (E : DivPow e) (x y : k) : E.exp x * E.exp y = E.exp (x + y) := by
  let P : k → Polynomial A := fun x => ∑ i ∈ range E.top, Polynomial.monomial i (x ^ i • E.pow i)
  let ev : Polynomial A →+* A :=
    Polynomial.eval₂RingHom' (RingHom.id A) 1 fun x => Commute.one_right x
  have hev : ∀ x, ev (P x) = E.exp x := fun x => by
    simp [ev, P, Polynomial.eval₂RingHom', exp]
  have hc : ∀ x n, (P x).coeff n = x ^ n • E.pow n := fun x n => by
    simp only [P, Polynomial.finset_sum_coeff, Polynomial.coeff_monomial]
    rw [sum_ite_eq']
    split_ifs with h
    · rfl
    · rw [E.eq_zero n (not_lt.mp fun h' => h (mem_range.mpr h')), smul_zero]
  rw [← hev, ← hev, ← hev, ← map_mul]
  congr 1
  ext n
  rw [Polynomial.coeff_mul, hc, (Commute.all x y).add_pow', sum_smul]
  refine sum_congr rfl fun p hp => ?_
  rw [hc, hc, smul_mul_smul_comm, E.pow_mul_pow, mem_antidiagonal.mp hp, smul_comm, smul_assoc]

theorem exp_mul_exp_neg (E : DivPow e) (x : k) : E.exp x * E.exp (-x) = 1 := by
  rw [exp_mul_exp, add_neg_cancel, exp_zero]

theorem exp_neg_mul_exp (E : DivPow e) (x : k) : E.exp (-x) * E.exp x = 1 := by
  rw [exp_mul_exp, neg_add_cancel, exp_zero]

theorem e_mul_exp (E : DivPow e) (x : k) : e * E.exp x = E.exp x * e := by
  have := E.mul_exp (z := e) (w := 0) (v := 0) (by simp) (by simp) (by simp) x
  simpa using this

/-- Exponentials of commuting elements commute. -/
theorem commute_exp (E : DivPow e) (F : DivPow f) (h : Commute e f) (x y : k) :
    Commute (E.exp x) (F.exp y) :=
  Commute.sum_left _ _ _ fun i _ => Commute.sum_right _ _ _ fun j _ =>
    ((E.commute_pow F h i j).smul_left _).smul_right _

end Exp

end DivPow

theorem deriv_one {B : Type*} [Ring B] {δ : B →+ B}
    (hδ : ∀ x y, δ (x * y) = δ x * y + x * δ y) : δ 1 = 0 := by
  have h := hδ 1 1
  simpa using h

/-- The deformed electrical Serre relations for a pair of elements: `e f e = t e + (e² f + f e²)/2`
and the same with `e`, `f` exchanged, with the factor `2` cleared.
`t = 0`: Serre relations of type `A₂`; `t = 1`: the electrical Lie algebra. -/
structure SerrePair {K B : Type*} [CommRing K] [Ring B] [Algebra K B] (t : K) (e f : B) : Prop where
  left : 2 * (e * f * e) = (2 * t) • e + (e * e * f + f * e * e)
  right : 2 * (f * e * f) = (2 * t) • f + (f * f * e + e * f * f)

section Core

variable {K B : Type*} [CommRing K] [Ring B] [Algebra K B] {t : K} {e f : B}

theorem SerrePair.symm (h : SerrePair t e f) : SerrePair t f e := ⟨h.right, h.left⟩

/-- Moving `h = e f - f e` past `e`. -/
theorem SerrePair.h_mul (h : SerrePair t e f) :
    (e * f - f * e) * e = e * (e * f - f * e) + (2 * t) • e := by
  rw [← sub_eq_iff_eq_add.mpr h.left]; noncomm_ring

/-- The commutator with a power. -/
theorem SerrePair.comm_pow (h : SerrePair t e f) (n : ℕ) :
    (e * f - f * e) * e ^ n - e ^ n * (e * f - f * e) = (2 * t * n) • e ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h2 := sub_eq_iff_eq_add.mp ih
    rw [pow_succ, ← mul_assoc, h2, add_mul, mul_assoc _ _ e, h.h_mul, mul_add, smul_mul_assoc,
      mul_smul_comm, ← mul_assoc]
    push_cast
    module

variable [IsAddTorsionFree B]

/-- Moving `f` past `exp (x e)`, with `h = e f - f e`. -/
theorem SerrePair.f_mul_exp (h : SerrePair t e f) (E : DivPow e) (x : K) :
    f * E.exp x = E.exp x * (f + (-x) • (e * f - f * e) + (-(t * x ^ 2)) • e) := by
  rw [E.mul_exp (z := f) (w := -(e * f - f * e)) (v := (-t) • e) (by abel)
    (by rw [neg_mul, h.h_mul, mul_neg]; module) (by rw [smul_mul_assoc, mul_smul_comm]) x]
  congr 1; module

/-- Moving `h = e f - f e` past `exp (x e)`. -/
theorem SerrePair.h_mul_exp (h : SerrePair t e f) (E : DivPow e) (x : K) :
    (e * f - f * e) * E.exp x = E.exp x * ((e * f - f * e) + (2 * t * x) • e) := by
  rw [E.mul_exp (z := e * f - f * e) (w := (2 * t) • e) (v := 0) h.h_mul
    (by rw [smul_mul_assoc, mul_smul_comm]; simp) (by simp) x]
  congr 1; module

/-- The two sides of the braid relation have the same logarithmic derivative. -/
theorem core (h : SerrePair t e f) (E : DivPow e) (F : DivPow f)
    {δ : B →+ B} (hδ : ∀ x y, δ (x * y) = δ x * y + x * δ y) (D : K →+ K)
    (hDm : ∀ x y, D (x * y) = D x * y + x * D y)
    (hD : ∀ x : K, δ (algebraMap K B x) = algebraMap K B (D x)) (hδe : ∀ n, δ (E.pow n) = 0) (hδf : ∀ n, δ (F.pow n) = 0)
    {a b c S α β : K} (hDt : D t = 0) (hDb : D b = 0) (hS : S = a + c + t * a * b * c)
    (hu : IsUnit S) (hβ : S * β = b * c) (hα : S * α = a * b) :
    ∃ U : B, δ (E.exp a * F.exp b * E.exp c)
        = E.exp a * F.exp b * E.exp c * U ∧
      δ (F.exp β * E.exp S * F.exp α)
        = F.exp β * E.exp S * F.exp α * U := by
  have hsm : ∀ (x : K) {z : B}, δ z = 0 → δ (x • z) = D x • z := by
    intro x z hz
    rw [Algebra.smul_def, hδ, hD, hz, mul_zero, add_zero, Algebra.smul_def]
  have hDp : ∀ (x : K) (n : ℕ), D (x ^ (n + 1)) = (n + 1) • (x ^ n * D x) := by
    intro x n
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, hDm, ih]; simp only [nsmul_eq_mul]; push_cast; ring
  have hE : ∀ (x : K) {z : B} (Z : DivPow z), (∀ n, δ (Z.pow n) = 0) →
      δ (Z.exp x) = Z.exp x * D x • z := by
    intro x z Z hz
    have h1 : δ (Z.exp x) = δ (∑ i ∈ range (Z.top + 1), x ^ i • Z.pow i) := by
      rw [← Z.exp_eq_sum x (Nat.le_succ _)]
    rw [h1, sum_range_succ', map_add, map_sum, hsm _ (hz 0),
      pow_zero, show D 1 = 0 by simpa using hDm 1 1, zero_smul, add_zero, DivPow.exp,
      sum_mul]
    refine sum_congr rfl fun i _ => ?_
    rw [hsm _ (hz _), hDp, smul_mul_smul_comm, ← Z.succ_nsmul, smul_comm _ (i + 1), smul_assoc]
  -- the scalar identities
  have dS : D S = D a + D c + t * b * (D a * c + a * D c) := by
    rw [hS]; simp only [map_add, hDm, hDt, hDb]; ring
  have dβ : S * D β + β * D S = b * D c := by
    have := congrArg D hβ
    simp only [hDm, hDb] at this; linear_combination this
  have dα : S * D α + α * D S = b * D a := by
    have := congrArg D hα
    simp only [hDm, hDb] at this; linear_combination this
  have hb : β + α + t * β * S * α = b := by
    apply hu.mul_left_cancel
    linear_combination (1 + t * S * α) * hβ + (1 + t * b * c) * hα - b * hS
  have db : D β * (1 + t * S * α) + D α + t * β * b * D a = 0 := by
    apply hu.mul_left_cancel
    linear_combination (1 + t * S * α) * dβ + dα + t * b * D a * hβ - D S * hb
      + t * b * D c * hα - b * dS
  have E1 : D S - D β * t * S ^ 2 = D a * (1 + t * b * c) ^ 2 + D c := by
    linear_combination (-(t * S)) * dβ + t * D S * hβ + (1 + t * b * c) * dS - t * b * D c * hS
  have E2 : D S * α - D β * S - D β * t * S ^ 2 * α = D a * (b + t * b ^ 2 * c) := by
    linear_combination (-(1 + t * S * α)) * dβ + D S * hb - t * b * D c * hα + b * dS
  have E3 : D β * (1 + t * S * α) ^ 2 - D S * t * α ^ 2 + D α = -(t * D a * b ^ 2) := by
    linear_combination (1 + t * S * α) * db - t * α * dα - t * b * D a * hb
  have hh : f * e - e * f = (-1 : K) • (e * f - f * e) := by module
  -- moving things to the right
  have eF : ∀ x : K, e * F.exp x
      = F.exp x * (e + x • (e * f - f * e) + (-(t * x ^ 2)) • f) := by
    intro x; rw [h.symm.f_mul_exp F x, hh]; congr 2; module
  have hF : ∀ x : K, (e * f - f * e) * F.exp x
      = F.exp x * ((e * f - f * e) + (-(2 * t * x)) • f) := by
    intro x
    have := h.symm.h_mul_exp F x
    rw [hh, smul_mul_assoc] at this
    have h2 := congrArg (fun z => (-1 : K) • z) this
    simp only [smul_smul] at h2
    rw [show (-1 : K) * -1 = 1 by ring, one_smul] at h2
    rw [h2, ← mul_smul_comm]; congr 1; module
  refine ⟨(D a * (1 + t * b * c) ^ 2 + D c) • e + (D a * (b + t * b ^ 2 * c)) • (e * f - f * e)
    + (-(t * D a * b ^ 2)) • f, ?_, ?_⟩
  · rw [hδ, hδ, hE a E hδe, hE b F hδf, hE c E hδe, hDb, zero_smul, mul_zero, mul_zero,
      add_zero]
    have h1 : D a • e * F.exp b * E.exp c = F.exp b * (E.exp c *
        (D a • e + (D a * b) • ((e * f - f * e) + (2 * t * c) • e)
          + (-(t * D a * b ^ 2)) • (f + (-c) • (e * f - f * e) + (-(t * c ^ 2)) • e))) := by
      rw [smul_mul_assoc, eF b, smul_mul_assoc, mul_assoc, add_mul, add_mul, E.e_mul_exp,
        smul_mul_assoc b, h.h_mul_exp E, smul_mul_assoc _ f, h.f_mul_exp E]
      simp only [mul_add, mul_sub, mul_smul_comm, smul_add, smul_sub]
      module
    have h2 : E.exp a * D a • e * F.exp b * E.exp c
        = E.exp a * (D a • e * F.exp b * E.exp c) := by simp only [mul_assoc]
    rw [h2, h1]
    simp only [mul_add, mul_sub, mul_smul_comm, smul_add, smul_sub, mul_assoc]
    module
  · rw [← E1, ← E2, ← E3, hδ, hδ, hE β F hδf, hE S E hδe, hE α F hδf]
    have h1 : D S • e * F.exp α = F.exp α *
        (D S • (e + α • (e * f - f * e) + (-(t * α ^ 2)) • f)) := by
      rw [smul_mul_assoc, eF α, mul_smul_comm]
    have h2 : D β • f * E.exp S * F.exp α = E.exp S * (F.exp α *
        (D β • f + (-(D β * S)) • ((e * f - f * e) + (-(2 * t * α)) • f)
          + (-(t * D β * S ^ 2)) • (e + α • (e * f - f * e) + (-(t * α ^ 2)) • f))) := by
      rw [smul_mul_assoc, h.f_mul_exp E, smul_mul_assoc, mul_assoc, add_mul, add_mul,
        F.e_mul_exp, smul_mul_assoc _ (e * f - f * e), hF, smul_mul_assoc _ e, eF]
      simp only [mul_add, mul_sub, mul_smul_comm, smul_add, smul_sub]
      module
    have h3 : (F.exp β * D β • f * E.exp S + F.exp β * (E.exp S * D S • e))
          * F.exp α + F.exp β * E.exp S * (F.exp α * D α • f)
        = F.exp β * (D β • f * E.exp S * F.exp α)
          + F.exp β * (E.exp S * (D S • e * F.exp α))
          + F.exp β * (E.exp S * (F.exp α * D α • f)) := by
      simp only [mul_assoc, add_mul]
    rw [h3, h2, h1]
    simp only [mul_add, mul_sub, mul_smul_comm, smul_add, smul_sub, mul_assoc]
    module

omit [IsAddTorsionFree B] in
/-- If moreover the constants of `δ` are detected by a ring homomorphism that identifies the two
sides, the two sides agree. -/
theorem eq_of_core {δ : B →+ B} (hδ : ∀ x y, δ (x * y) = δ x * y + x * δ y) {L R U V : B}
    (hL : δ L = L * U) (hR : δ R = R * U) (hRV : R * V = 1) (hVR : V * R = 1)
    (hc : δ (L * V) = 0 → L * V = 1) : L = R := by
  have hV : δ V = -(U * V) := by
    have h1 := congrArg δ hRV
    rw [hδ, hR, deriv_one hδ] at h1
    have h2 := congrArg (V * ·) h1
    simp only [mul_add, mul_zero, ← mul_assoc, hVR, one_mul] at h2
    exact eq_neg_of_add_eq_zero_right h2
  have := hc (by rw [hδ, hL, hV]; noncomm_ring)
  rw [← mul_one L, ← hVR, ← mul_assoc, this, one_mul]

end Core

/-! ## Clearing the denominator -/

section Cleared

variable {B B' : Type*} [Ring B] [Ring B']

/-- The exponential series with divided powers `E`, cut off at `N`. -/
def cut (E : ℕ → B) (N : ℕ) (x : B) : B := ∑ i ∈ range N, x ^ i * E i

/-- `s ^ N * exp ((x / s) f)` without the division. -/
def cutScaled (F : ℕ → B) (N : ℕ) (s x : B) : B := ∑ i ∈ range N, s ^ (N - i) * x ^ i * F i

/-- `S ^ (2N)` times the difference of the two sides of the braid relation, without division. -/
def cleared (E F : ℕ → B) (N : ℕ) (a b c t : B) : B :=
  (a + c + t * a * b * c) ^ (N + N) * (cut E N a * cut F N b * cut E N c)
    - cutScaled F N (a + c + t * a * b * c) (b * c) * cut E N (a + c + t * a * b * c)
      * cutScaled F N (a + c + t * a * b * c) (a * b)

theorem map_cleared (η : B →+* B') (E F : ℕ → B) (N : ℕ) (a b c t : B) :
    η (cleared E F N a b c t)
      = cleared (fun n => η (E n)) (fun n => η (F n)) N (η a) (η b) (η c) (η t) := by
  simp [cleared, cut, cutScaled, map_sum]

variable {K : Type*} [CommRing K] [Algebra K B] {e f : B}

theorem cutScaled_eq (F : DivPow f) {N : ℕ} (hN : F.top ≤ N) {S Si : K} (hS : S * Si = 1) (x : K) :
    cutScaled F.pow N (algebraMap K B S) (algebraMap K B x) = S ^ N • F.exp (x * Si) := by
  rw [F.exp_eq_sum _ hN, smul_sum, cutScaled]
  refine sum_congr rfl fun i hi => ?_
  have hi' : N - i + i = N := Nat.sub_add_cancel (mem_range.mp hi).le
  have e1 : S ^ N * (x * Si) ^ i = S ^ (N - i) * x ^ i := by
    calc S ^ N * (x * Si) ^ i = S ^ (N - i + i) * (x * Si) ^ i := by rw [hi']
      _ = S ^ (N - i) * x ^ i * (S * Si) ^ i := by ring
      _ = _ := by rw [hS, one_pow, mul_one]
  rw [smul_smul, e1, ← map_pow, ← map_pow, ← map_mul, Algebra.smul_def]

theorem cleared_eq (E : DivPow e) (F : DivPow f) {N : ℕ} (hE : E.top ≤ N) (hF : F.top ≤ N)
    (a b c t : K) {Si : K} (hS : (a + c + t * a * b * c) * Si = 1) :
    cleared E.pow F.pow N (algebraMap K B a) (algebraMap K B b) (algebraMap K B c)
        (algebraMap K B t)
      = (a + c + t * a * b * c) ^ (N + N) • (E.exp a * F.exp b * E.exp c
        - F.exp (b * c * Si) * E.exp (a + c + t * a * b * c) * F.exp (a * b * Si)) := by
  have hcut : ∀ (x : K) {z : B} (Z : DivPow z), Z.top ≤ N →
      cut Z.pow N (algebraMap K B x) = Z.exp x := by
    intro x z Z hz
    rw [Z.exp_eq_sum x hz, cut]
    exact sum_congr rfl fun i _ => by rw [← map_pow, Algebra.smul_def]
  unfold cleared
  simp only [← map_mul, ← map_add, ← map_pow]
  rw [hcut a E hE, hcut b F hF, hcut c E hE, hcut _ E hE, cutScaled_eq F hF hS,
    cutScaled_eq F hF hS, smul_sub, ← Algebra.smul_def, smul_mul_assoc, smul_mul_assoc,
    mul_smul_comm, smul_smul, ← pow_add]

end Cleared

/-! ## The formal path from the trivial case -/

section Path

open PowerSeries

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- The derivative of power series over a ring that need not be commutative. -/
noncomputable def pder : A⟦X⟧ →+ A⟦X⟧ where
  toFun g := PowerSeries.mk fun n => (n + 1) • coeff (n + 1) g
  map_zero' := by ext n; simp
  map_add' g h := by ext n; simp

theorem coeff_pder (g : A⟦X⟧) (n : ℕ) : coeff n (pder g) = (n + 1) • coeff (n + 1) g := by
  simp [pder]

theorem pder_mul (g h : A⟦X⟧) : pder (g * h) = pder g * h + g * pder h := by
  ext n
  have e1 : (n + 1) • ∑ p ∈ antidiagonal (n + 1), coeff p.1 g * coeff p.2 h
      = ∑ p ∈ antidiagonal (n + 1), p.1 • (coeff p.1 g * coeff p.2 h)
        + ∑ p ∈ antidiagonal (n + 1), p.2 • (coeff p.1 g * coeff p.2 h) := by
    rw [smul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun p hp => ?_
    rw [← add_smul, mem_antidiagonal.mp hp]
  rw [coeff_pder, map_add, coeff_mul, coeff_mul, coeff_mul, e1,
    Finset.Nat.sum_antidiagonal_succ, Finset.Nat.sum_antidiagonal_succ']
  simp only [zero_smul, zero_add, coeff_pder, smul_mul_assoc, mul_smul_comm]

theorem pder_C (x : A) : pder (C x) = 0 := by
  ext n; simp [coeff_pder]

theorem isAddTorsionFree_series [IsAddTorsionFree A] : IsAddTorsionFree A⟦X⟧ where
  eq_of_nsmul_eq_nsmul_of_addCommute n hn g h _ hgh := by
    ext m
    refine ((AddCommute.all _ _).nsmul_right_inj hn).mp ?_
    simpa only [map_nsmul] using congrArg (coeff m) hgh

theorem eq_one_of_pder_eq_zero [IsAddTorsionFree A] {g : A⟦X⟧} (hg : pder g = 0)
    (h0 : constantCoeff g = 1) : g = 1 := by
  ext n
  cases n with
  | zero => simpa using h0
  | succ n =>
    have h := congrArg (coeff n) hg
    rw [coeff_pder, map_zero] at h
    have : coeff (n + 1) g = 0 :=
      eq_of_nsmul_eq_nsmul_of_addCommute (Nat.succ_ne_zero n) (AddCommute.all (coeff (n + 1) g) 0)
        (by simpa using h)
    rw [this, coeff_one, if_neg (Nat.succ_ne_zero n)]

theorem mul_inv_three {B : Type*} [Ring B] {x x' y y' z z' : B} (hx : x * x' = 1)
    (hy : y * y' = 1) (hz : z * z' = 1) : x * y * z * (z' * y' * x') = 1 := by
  calc x * y * z * (z' * y' * x') = x * (y * (z * z') * y') * x' := by simp only [mul_assoc]
    _ = 1 := by rw [hz, mul_one, hy, mul_one, hx]

/-- Power series over `A` as an algebra over power series over `k`. -/
@[reducible] noncomputable def seriesAlgebra : Algebra k⟦X⟧ A⟦X⟧ :=
  (PowerSeries.map (algebraMap k A)).toAlgebra' fun x g => by
    ext n
    rw [coeff_mul, coeff_mul, ← Finset.Nat.sum_antidiagonal_swap]
    exact sum_congr rfl fun p _ => by simp [Algebra.commutes]

variable [IsAddTorsionFree A]

theorem cleared_eq_zero {t : k} {e f : A} (h : SerrePair t e f) (E : DivPow e) (F : DivPow f)
    {N : ℕ} (hE : E.top ≤ N) (hF : F.top ≤ N) (a b c : k) :
    cleared E.pow F.pow N (algebraMap k A a) (algebraMap k A b) (algebraMap k A c)
      (algebraMap k A t) = 0 := by
  -- the path `a(X) = 1 + (a - 1) X`, `c(X) = c X`, along which `S` is invertible
  let η := algebraMap k A
  let p : Polynomial A := cleared (fun n => Polynomial.C (E.pow n))
    (fun n => Polynomial.C (F.pow n)) N (1 + Polynomial.C (η (a - 1)) * Polynomial.X)
    (Polynomial.C (η b)) (Polynomial.C (η c) * Polynomial.X) (Polynomial.C (η t))
  let ev : Polynomial A →+* A :=
    Polynomial.eval₂RingHom' (RingHom.id A) 1 fun x => Commute.one_right x
  have hev : ev p = cleared E.pow F.pow N (η a) (η b) (η c) (η t) := by
    rw [map_cleared]
    simp [ev, Polynomial.eval₂RingHom']
  suffices hp : p = 0 by
    rw [show algebraMap k A = η from rfl, ← hev, hp, map_zero]
  have hinj : Function.Injective (Polynomial.coeToPowerSeries.ringHom (R := A)) :=
    Polynomial.coe_injective A
  apply hinj
  rw [map_zero, map_cleared]
  letI : Algebra k⟦X⟧ A⟦X⟧ := seriesAlgebra
  have hal : ∀ x : k⟦X⟧, algebraMap k⟦X⟧ A⟦X⟧ x = PowerSeries.map η x := fun _ => rfl
  let a' : k⟦X⟧ := 1 + C (a - 1) * X
  let c' : k⟦X⟧ := C c * X
  let S : k⟦X⟧ := a' + c' + C t * a' * C b * c'
  have hS0 : constantCoeff S = 1 := by simp [S, a', c']
  have hu : IsUnit S := isUnit_iff_constantCoeff.mpr (hS0 ▸ isUnit_one)
  obtain ⟨Si, hSi⟩ := hu.exists_right_inv
  have hSi0 : constantCoeff Si = 1 := by
    have := congrArg constantCoeff hSi
    rwa [map_mul, hS0, one_mul, map_one] at this
  haveI : IsAddTorsionFree A⟦X⟧ := isAddTorsionFree_series
  let E' : DivPow (C e : A⟦X⟧) := E.map C
  let F' : DivPow (C f : A⟦X⟧) := F.map C
  have hCsmul : ∀ (x : k) (z : A), (C x : k⟦X⟧) • (C z : A⟦X⟧) = C (x • z) := by
    intro x z
    rw [Algebra.smul_def, hal, map_C, ← map_mul, Algebra.smul_def]
  have hP : SerrePair (C t : k⟦X⟧) (C e : A⟦X⟧) (C f) := by
    have h2 : (2 : k⟦X⟧) * C t = C (2 * t) := by rw [map_mul]; congr 1
    have h2' : (2 : A⟦X⟧) = C 2 := by rfl
    constructor
    · rw [h2, hCsmul, h2']; simp only [← map_mul, ← map_add]; rw [h.left]
    · rw [h2, hCsmul, h2']; simp only [← map_mul, ← map_add]; rw [h.right]
  have hβ : S * (C b * c' * Si) = C b * c' := by linear_combination C b * c' * hSi
  have hα : S * (a' * C b * Si) = a' * C b := by linear_combination a' * C b * hSi
  have key : E'.exp a' * F'.exp (C b : k⟦X⟧) * E'.exp c'
      = F'.exp (C b * c' * Si) * E'.exp S * F'.exp (a' * C b * Si) := by
    obtain ⟨U, hL, hR⟩ := core hP E' F' (δ := pder) pder_mul
      ((PowerSeries.derivative (R := k))).toLinearMap.toAddMonoidHom
      (fun x y => by
        have := ((PowerSeries.derivative (R := k))).leibniz x y
        simp only [smul_eq_mul] at this
        change (PowerSeries.derivative (R := k)) (x * y) = (PowerSeries.derivative (R := k)) x * y + x * (PowerSeries.derivative (R := k)) y
        rw [this]; ring)
      (fun x => by
        ext n
        change _ = coeff n (PowerSeries.map η ((PowerSeries.derivative (R := k)) x))
        rw [hal, coeff_pder, PowerSeries.coeff_map, PowerSeries.coeff_map, coeff_derivative,
          map_mul, nsmul_eq_mul, map_add, map_natCast, map_one, ← Nat.cast_succ,
          (Nat.cast_commute (n + 1) _).eq])
      (fun n => pder_C _) (fun n => pder_C _) derivative_C derivative_C (a := a') (b := C b) (c := c') (S := S) rfl hu
      hβ hα
    refine eq_of_core pder_mul hL hR (V := F'.exp (-(a' * C b * Si)) * E'.exp (-S)
      * F'.exp (-(C b * c' * Si))) ?_ ?_ ?_
    · exact mul_inv_three (F'.exp_mul_exp_neg _) (E'.exp_mul_exp_neg _) (F'.exp_mul_exp_neg _)
    · exact mul_inv_three (F'.exp_neg_mul_exp _) (E'.exp_neg_mul_exp _) (F'.exp_neg_mul_exp _)
    · intro hd
      apply eq_one_of_pder_eq_zero hd
      have hcs : ∀ (x : k⟦X⟧) {z : A} (Z : DivPow z),
          constantCoeff ((Z.map C : DivPow (C z : A⟦X⟧)).exp x) = Z.exp (constantCoeff x) := by
        intro x z Z
        rw [DivPow.exp, map_sum]
        refine sum_congr rfl fun i _ => ?_
        rw [Algebra.smul_def, hal, map_mul, ← map_pow, Algebra.smul_def]
        change _ * constantCoeff (C (Z.pow i)) = _
        rw [constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
          coeff_zero_eq_constantCoeff_apply]
      simp only [map_mul, E', F', hcs, map_neg]
      simp only [hS0, hSi0, a', c', map_add, map_mul, map_one, constantCoeff_C, constantCoeff_X,
        mul_zero, add_zero, mul_one, one_mul, neg_zero, DivPow.exp_zero]
      rw [mul_assoc, ← mul_assoc (F.exp b), F.exp_mul_exp_neg, one_mul, E.exp_mul_exp_neg]
  have := cleared_eq (B := A⟦X⟧) E' F' hE hF a' (C b) c' (C t) hSi
  rw [key, sub_self, smul_zero] at this
  rw [← this]
  simp [hal, a', c', η, -map_sub]
  rfl

/-- **Lam–Pylyavskyy, Theorem 4.1 (3) and Remark 4.1**, for one pair of generators. -/
theorem exp_braid {t : k} {e f : A} (h : SerrePair t e f) (E : DivPow e) (F : DivPow f)
    (a b c : k) {Si : k} (hS : (a + c + t * a * b * c) * Si = 1) :
    E.exp a * F.exp b * E.exp c
      = F.exp (b * c * Si) * E.exp (a + c + t * a * b * c) * F.exp (a * b * Si) := by
  have hE : E.top ≤ E.top + F.top := Nat.le_add_right _ _
  have hF : F.top ≤ E.top + F.top := Nat.le_add_left _ _
  have h1 := cleared_eq E F hE hF a b c t hS
  rw [cleared_eq_zero h E F hE hF] at h1
  have h2 := congrArg (Si ^ (E.top + F.top + (E.top + F.top)) • ·) h1
  simp only [smul_zero, smul_smul] at h2
  rw [← mul_pow, mul_comm Si, hS, one_pow, one_smul] at h2
  exact sub_eq_zero.mp h2.symm

end Path

/-! ## Relations (2) and (3) for a family -/

section Group

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- The deformed electrical Serre relations for a family `ε 0, …, ε (m-1)`: the presentation of
`U_t(el)` in Remark 4.1; for `t = 1` that of the electrical Lie algebra. -/
structure SerreFamily (t : k) {m : ℕ} (ε : Fin m → A) : Prop where
  far : ∀ i j : Fin m, (i : ℕ) + 1 < j → Commute (ε i) (ε j)
  near : ∀ i j : Fin m, (i : ℕ) + 1 = j → SerrePair t (ε i) (ε j)

variable [IsAddTorsionFree A] {t : k} {m : ℕ} {ε : Fin m → A}

/-- **Lam–Pylyavskyy, Theorem 4.1 (2).** `uᵢ(a) uⱼ(b) = uⱼ(b) uᵢ(a)` when `|i - j| > 1`.
Ref: [lam-pylyavskyy2015] Theorem 4.1. -/
theorem SerreFamily.commute_exp (h : SerreFamily t ε) (E : ∀ i, DivPow (ε i)) {i j : Fin m}
    (hij : (i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) (a b : k) :
    (E i).exp a * (E j).exp b = (E j).exp b * (E i).exp a :=
  ((E i).commute_exp (E j)
    (hij.elim (h.far i j) fun hj => (h.far j i hj).symm) a b).eq

/-- **Lam–Pylyavskyy, Theorem 4.1 (3)** (`t = 1`) and **Remark 4.1** (every `t`):
`uᵢ(a) uⱼ(b) uᵢ(c) = uⱼ(bc/S) uᵢ(S) uⱼ(ab/S)` with `S = a + c + t a b c`, when `|i - j| = 1`.
Ref: [lam-pylyavskyy2015] Theorem 4.1, Remark 4.1.
Cited result: arxiv-1103.3475v3#theorem:4.1
Cited result: arxiv-1103.3475v3#remark:4.1 -/
theorem SerreFamily.braid (h : SerreFamily t ε) (E : ∀ i, DivPow (ε i)) {i j : Fin m}
    (hij : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) (a b c : k) {Si : k}
    (hS : (a + c + t * a * b * c) * Si = 1) :
    (E i).exp a * (E j).exp b * (E i).exp c
      = (E j).exp (b * c * Si) * (E i).exp (a + c + t * a * b * c) * (E j).exp (a * b * Si) :=
  exp_braid (hij.elim (h.near i j) fun hj => (h.near j i hj).symm) (E i) (E j) a b c hS

end Group

end MathlibExt.Electrical.ExpBraid
