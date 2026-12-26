import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Data.Rat.Floor
import Mathlib.SetTheory.Ordinal.Arithmetic
import Mathlib.SetTheory.Ordinal.NaturalOps
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `QOU.AppendixSurreals.GenuineDyadicBirthday` — `ℝ`-Free Constructive Birthday Spine

Beans `bday` (`qou-6qbv`) and `cj1b7` (`qou-3kkl` / `qou-s028`).

## Why an `ℝ`-free `[CommRing R]` birthday spine is needed

`QOU.Observations.Basic` ties its birthday classes (`BirthdayField`, `SurrealField`) to
`SurrealBase`, which extends `Field K` and carries an archimedean embedding
`ofReal : ℝ →+* K`. Two structural problems follow (`bday`):

1. **Upper-bound vacuity.** The five algebraic birthday axioms (`birthday_zero`,
   `birthday_one`, `birthday_neg`, `birthday_add_le`, and the midpoint bound) admit the
   two-valued model `ringFlatBirthday x := if x = 0 then 0 else 1` over *every* nontrivial
   commutative ring `R` (`ringBirthdayFlat` below — no ultraproduct or `ℝ*` needed).
2. **`NaturalBirthdayFaithful` (`birthday (n : R) = n`) is still blind to dyadic precision.**
   On `ℚ`, the ceiling day `ratCeilBirthday q := ⌈|q|⌉₊` satisfies all five upper-bound
   axioms *and* `birthday (n : ℚ) = n` for every `n : ℕ`, yet assigns day `1` to every pure
   dyadic fraction `1 / 2^k` (`k ≥ 1`), collapsing arbitrary binary precision inside `(0, 1]`
   to a single birthday (`naturalFaithful_not_imp_dyadicLowerBound_rat`).

## The constructive cure (zero `ℝ`, zero `Field` binders, zero division tactics)

Over any `[CommRing R]`, this module defines:

1. **`RingBirthday R`** — the division-free, `ℝ`-free upper-bound birthday structure, where
   the Conway midpoint bound is phrased multiplicatively (`m * 2 = x + y → birthday m ≤
   birthday x ♯ birthday y + 1`).
2. **`NaturalBirthdayFaithful R`** (`birthday (n : R) = n`) and
   **`DyadicBirthdayLowerBound R`** (`Odd m → y * 2^k = m → k ≤ birthday y`), combined into
   **`GenuineBirthday R`**.
3. **Unit-halving arithmetic inside `R`** (`dyadicElem u2 m k := m · (u2^k)⁻¹` for any unit
   `u2 : Rˣ` with `(u2 : R) = 2`):
   - `dyadicElem_one_birthday_sandwich`: `k ≤ birthday (2⁻ᵏ) ≤ k + 1` for all `k : ℕ`;
   - `ringFlatBirthday_not_naturalFaithful` and `ringFlatBirthday_not_dyadicLowerBound`:
     `ringFlatBirthday` is **refuted** independently on `ℕ` (`n = 2`) and on dyadics
     (`k = 2, m = 1`);
   - `dyadicLowerBound_two_pow_injective`: `DyadicBirthdayLowerBound` with `2 ∈ Rˣ` forces
     the powers `2^k` to be pairwise distinct (ruling out positive-characteristic torsion).
4. **Constructive `ℝ`-free non-vacuity witness on `ℚ` (`ratConwayRingBirthday`,
   `ratConwayGenuineBirthday`)**: `⌈|q|⌉₊ + ratDyExp q` on dyadic rationals in `ℚ` (`ω` off
   the dyadics) satisfies `RingBirthday ℚ` and `GenuineBirthday ℚ` (with the sharper bound
   `k + 1 ≤ birthday q` for every odd-numerator dyadic `q * 2^k = m`), proved purely over `ℚ`
   with `def` (never a global `instance`) so downstream hypotheses are never silently closed.
-/

namespace QOU.AppendixSurreals

universe u

/-! ## §1 — Division-free, `ℝ`-free `RingBirthday` over `[CommRing R]` -/

/-- **`RingBirthday R`**: an ordinal-valued birthday on a commutative ring `R`, constrained
from above by zero, one, symmetry, natural-sum subadditivity, and the multiplicative Conway
midpoint rule `m * 2 = x + y → birthday m ≤ birthday x ♯ birthday y + 1` for `x`, `y` with
finite birthdays (without this condition Conway's birthday fails it at `0`, `ω`).

Requires neither `[Field R]` nor `ofReal : ℝ →+* R` (§7c base-ring & transcendental-boundary
discipline). -/
class RingBirthday (R : Type u) [CommRing R] where
  /-- Ordinal birthday of an element of `R`. -/
  birthday : R → Ordinal.{u}
  /-- Zero is born on day `0`. -/
  birthday_zero : birthday 0 = 0
  /-- One is born on day `1`. -/
  birthday_one : birthday 1 = 1
  /-- Negation preserves birthday. -/
  birthday_neg : ∀ x : R, birthday (-x) = birthday x
  /-- Addition is bounded by the Hessenberg ordinal natural sum `♯`. -/
  birthday_add_le : ∀ x y : R,
    birthday (x + y) ≤ Ordinal.nadd (birthday x) (birthday y)
  /-- Multiplicative Conway midpoint bound: if `x` and `y` have finite birthdays, any midpoint
      `m` solving `m * 2 = x + y` is born at most one day after the natural sum of these. -/
  birthday_midpoint_le : ∀ m x y : R, birthday x < Ordinal.omega0 →
    birthday y < Ordinal.omega0 → m * 2 = x + y →
    birthday m ≤ Ordinal.nadd (birthday x) (birthday y) + 1

section RingUpperBounds

variable {R : Type u} [CommRing R] [RingBirthday R]

/-- From the upper-bound axioms alone, `birthday (n : R) ≤ n` for every `n : ℕ`. -/
theorem ringBirthday_natCast_le : ∀ n : ℕ, RingBirthday.birthday ((n : ℕ) : R) ≤ (n : Ordinal)
  | 0 => by simpa using le_of_eq (RingBirthday.birthday_zero (R := R))
  | n + 1 => by
      have hstep : RingBirthday.birthday (((n : ℕ) : R) + 1)
          ≤ Ordinal.nadd (RingBirthday.birthday ((n : ℕ) : R)) (RingBirthday.birthday (1 : R)) :=
        RingBirthday.birthday_add_le _ _
      rw [RingBirthday.birthday_one, Ordinal.nadd_one] at hstep
      have hmono : Order.succ (RingBirthday.birthday ((n : ℕ) : R)) ≤ Order.succ (n : Ordinal) :=
        Order.succ_le_succ (ringBirthday_natCast_le n)
      have hle : RingBirthday.birthday (((n : ℕ) : R) + 1) ≤ Order.succ (n : Ordinal) :=
        hstep.trans hmono
      simpa [Ordinal.natCast_succ] using hle

/-- From the upper-bound axioms alone, `birthday (z : R) ≤ |z|` for every `z : ℤ`. -/
theorem ringBirthday_intCast_le (z : ℤ) :
    RingBirthday.birthday ((z : ℤ) : R) ≤ (z.natAbs : Ordinal) := by
  rcases Int.natAbs_eq z with hz | hz
  · have hcast : ((z : ℤ) : R) = ((z.natAbs : ℕ) : R) := by
      conv_lhs => rw [hz]
      simp
    rw [hcast]
    exact ringBirthday_natCast_le z.natAbs
  · have hcast : ((z : ℤ) : R) = -((z.natAbs : ℕ) : R) := by
      conv_lhs => rw [hz]
      simp
    rw [hcast, RingBirthday.birthday_neg]
    exact ringBirthday_natCast_le z.natAbs

end RingUpperBounds

/-! ## §2 — The ring-generic two-valued flat model (`ringFlatBirthday`) -/

section FlatRingModel

open scoped Classical

/-- The two-valued flat birthday on any commutative ring `R`: `0` at `0`, `1` everywhere else. -/
noncomputable def ringFlatBirthday {R : Type u} [CommRing R] (x : R) : Ordinal.{u} :=
  if x = 0 then 0 else 1

theorem ringFlatBirthday_le_one {R : Type u} [CommRing R] (x : R) :
    ringFlatBirthday x ≤ 1 := by
  unfold ringFlatBirthday
  split
  · exact Ordinal.zero_le 1
  · exact le_rfl

theorem ringFlatBirthday_zero {R : Type u} [CommRing R] :
    ringFlatBirthday (0 : R) = 0 := by
  simp [ringFlatBirthday]

theorem ringFlatBirthday_one {R : Type u} [CommRing R] [Nontrivial R] :
    ringFlatBirthday (1 : R) = 1 := by
  simp [ringFlatBirthday, one_ne_zero]

theorem ringFlatBirthday_neg {R : Type u} [CommRing R] (x : R) :
    ringFlatBirthday (-x) = ringFlatBirthday x := by
  simp [ringFlatBirthday, neg_eq_zero]

theorem ringFlatBirthday_add_le {R : Type u} [CommRing R] (x y : R) :
    ringFlatBirthday (x + y) ≤ Ordinal.nadd (ringFlatBirthday x) (ringFlatBirthday y) := by
  by_cases hxy : x + y = 0
  · rw [hxy, ringFlatBirthday_zero]
    exact Ordinal.zero_le _
  · have hne : x ≠ 0 ∨ y ≠ 0 := by
      by_contra hc
      push_neg at hc
      exact hxy (by rw [hc.1, hc.2, add_zero])
    refine (ringFlatBirthday_le_one _).trans ?_
    rcases hne with hx | hy
    · have hx1 : ringFlatBirthday x = 1 := by simp [ringFlatBirthday, hx]
      calc (1 : Ordinal.{u}) = ringFlatBirthday x := hx1.symm
        _ ≤ Ordinal.nadd (ringFlatBirthday x) (ringFlatBirthday y) := Ordinal.le_self_nadd
    · have hy1 : ringFlatBirthday y = 1 := by simp [ringFlatBirthday, hy]
      calc (1 : Ordinal.{u}) = ringFlatBirthday y := hy1.symm
        _ ≤ Ordinal.nadd (ringFlatBirthday y) (ringFlatBirthday x) := Ordinal.le_self_nadd
        _ = Ordinal.nadd (ringFlatBirthday x) (ringFlatBirthday y) := Ordinal.nadd_comm _ _

/-- The midpoint axiom holds **vacuously** for `ringFlatBirthday`: for *any* `m, x, y`
(even without using `m * 2 = x + y`!), `ringFlatBirthday m ≤ 1 ≤ nadd _ _ + 1`. -/
theorem ringFlatBirthday_midpoint_le_vacuous {R : Type u} [CommRing R] (m x y : R) :
    ringFlatBirthday m ≤ Ordinal.nadd (ringFlatBirthday x) (ringFlatBirthday y) + 1 := by
  refine (ringFlatBirthday_le_one m).trans ?_
  calc (1 : Ordinal.{u}) = 0 + 1 := (zero_add 1).symm
    _ ≤ Ordinal.nadd (ringFlatBirthday x) (ringFlatBirthday y) + 1 :=
        add_le_add_right (Ordinal.zero_le _) 1

/-- Every nontrivial commutative ring admits the two-valued `RingBirthday` model (`def`, never
a global `instance`). -/
noncomputable def ringBirthdayFlat (R : Type u) [CommRing R] [Nontrivial R] : RingBirthday R where
  birthday := ringFlatBirthday
  birthday_zero := ringFlatBirthday_zero
  birthday_one := ringFlatBirthday_one
  birthday_neg := ringFlatBirthday_neg
  birthday_add_le := ringFlatBirthday_add_le
  birthday_midpoint_le m x y _ _ _ := ringFlatBirthday_midpoint_le_vacuous m x y

end FlatRingModel

/-! ## §3 — Constructive `ℝ`-free lower-bound mixins (`DyadicBirthdayLowerBound`, `GenuineBirthday`) -/

/-- **`NaturalBirthdayFaithful R`**: natural numbers `n : ℕ` have exact birthday `n` in `R`. -/
class NaturalBirthdayFaithful (R : Type u) [CommRing R] [RingBirthday R] : Prop where
  birthday_natCast : ∀ n : ℕ, RingBirthday.birthday ((n : ℕ) : R) = (n : Ordinal)

/-- **`DyadicBirthdayLowerBound R`**: arithmetic binary precision is visible in the birthday —
whenever `y : R` solves `y * 2^k = m` for an odd integer `m : ℤ`, `k ≤ birthday y`.

Stated multiplicatively (`y * 2^k = m`) so it applies over any `[CommRing R]` without field
division or `ofReal : ℝ →+* R`. -/
class DyadicBirthdayLowerBound (R : Type u) [CommRing R] [RingBirthday R] : Prop where
  dyadic_birthday_lower : ∀ (y : R) (k : ℕ) (m : ℤ),
    Odd m → y * (2 : R) ^ k = (m : R) → (k : Ordinal) ≤ RingBirthday.birthday y

/-- **`GenuineBirthday R`**: the full `ℝ`-free constructive lower-bound mixin combining
exact natural birthdays (`birthday (n : R) = n`) and dyadic denominator lower bounds
(`k ≤ birthday (m / 2^k)` for odd `m`). -/
class GenuineBirthday (R : Type u) [CommRing R] [RingBirthday R] : Prop
    extends NaturalBirthdayFaithful R, DyadicBirthdayLowerBound R

/-! ## §4 — Unit-halving dyadic elements over `[CommRing R]` & refutation of `ringFlatBirthday` -/

/-- Division-free dyadic element `m / 2^k` in any commutative ring `R` equipped with a unit
`u2 : Rˣ` representing `2`. -/
def dyadicElem {R : Type u} [CommRing R] (u2 : Rˣ) (m : ℤ) (k : ℕ) : R :=
  (m : R) * (↑((u2 ^ k)⁻¹) : R)

section UnitDyadics

variable {R : Type u} [CommRing R]

theorem dyadicElem_mul_two_pow (u2 : Rˣ) (hu2 : (u2 : R) = 2) (m : ℤ) (k : ℕ) :
    dyadicElem u2 m k * (2 : R) ^ k = (m : R) := by
  unfold dyadicElem
  have hpow : ((u2 ^ k : Rˣ) : R) = (2 : R) ^ k := by
    rw [Units.val_pow_eq_pow_val, hu2]
  have hinv : ((u2 ^ k : Rˣ) : R) * (↑((u2 ^ k)⁻¹) : R) = 1 := Units.mul_inv (u2 ^ k)
  rw [hpow] at hinv
  calc (m : R) * (↑((u2 ^ k)⁻¹) : R) * (2 : R) ^ k
      = (m : R) * ((2 : R) ^ k * (↑((u2 ^ k)⁻¹) : R)) := by ring
    _ = (m : R) * 1 := by rw [hinv]
    _ = (m : R) := mul_one _

theorem dyadicElem_succ_mul_two (u2 : Rˣ) (hu2 : (u2 : R) = 2) (m : ℤ) (k : ℕ) :
    dyadicElem u2 m (k + 1) * 2 = dyadicElem u2 m k := by
  unfold dyadicElem
  have hu : (u2 : R) * (↑u2⁻¹ : R) = 1 := Units.mul_inv u2
  rw [hu2] at hu
  rw [pow_succ, mul_inv_rev, Units.val_mul]
  linear_combination (m : R) * (↑((u2 ^ k)⁻¹) : R) * hu

/-- Upper bound on pure binary fractions `2⁻ᵏ` from `RingBirthday` alone:
`birthday (2⁻ᵏ) ≤ k + 1` for every `k : ℕ` (inducting via `2^{-(k+1)} * 2 = 0 + 2⁻ᵏ`). -/
theorem birthday_dyadicElem_one_le [RingBirthday R] (u2 : Rˣ) (hu2 : (u2 : R) = 2) :
    ∀ k : ℕ, RingBirthday.birthday (dyadicElem u2 1 k) ≤ ((k + 1 : ℕ) : Ordinal)
  | 0 => by
      have h0 : dyadicElem u2 1 0 = (1 : R) := by simp [dyadicElem]
      rw [h0, RingBirthday.birthday_one]
      simp
  | k + 1 => by
      have hmid : dyadicElem u2 1 (k + 1) * 2 = 0 + dyadicElem u2 1 k := by
        rw [zero_add]
        exact dyadicElem_succ_mul_two u2 hu2 1 k
      have ih := birthday_dyadicElem_one_le u2 hu2 k
      have hstep := RingBirthday.birthday_midpoint_le (dyadicElem u2 1 (k + 1)) 0
        (dyadicElem u2 1 k) (by rw [RingBirthday.birthday_zero]; exact Ordinal.omega0_pos)
        (ih.trans_lt (Ordinal.nat_lt_omega0 _)) hmid
      rw [RingBirthday.birthday_zero, Ordinal.zero_nadd] at hstep
      have hadd : RingBirthday.birthday (dyadicElem u2 1 k) + 1 ≤ ((k + 1 : ℕ) : Ordinal) + 1 :=
        add_le_add_right ih 1
      have hcast : ((k + 1 : ℕ) : Ordinal) + 1 = ((k + 1 + 1 : ℕ) : Ordinal) := by
        push_cast; rfl
      exact hstep.trans (hadd.trans_eq hcast)

/-- Lower bound on `m / 2^k` for odd `m` under `[DyadicBirthdayLowerBound R]`. -/
theorem le_birthday_dyadicElem [RingBirthday R] [DyadicBirthdayLowerBound R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) (m : ℤ) (hm : Odd m) (k : ℕ) :
    (k : Ordinal) ≤ RingBirthday.birthday (dyadicElem u2 m k) :=
  DyadicBirthdayLowerBound.dyadic_birthday_lower (dyadicElem u2 m k) k m hm
    (dyadicElem_mul_two_pow u2 hu2 m k)

/-- **Two-sided sandwich on `2⁻ᵏ`**: in any `[CommRing R]` with `[RingBirthday R]` and
`[DyadicBirthdayLowerBound R]`, `k ≤ birthday (2⁻ᵏ) ≤ k + 1` for every `k : ℕ`. -/
theorem dyadicElem_one_birthday_sandwich [RingBirthday R] [DyadicBirthdayLowerBound R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) (k : ℕ) :
    (k : Ordinal) ≤ RingBirthday.birthday (dyadicElem u2 1 k) ∧
      RingBirthday.birthday (dyadicElem u2 1 k) ≤ ((k + 1 : ℕ) : Ordinal) :=
  ⟨le_birthday_dyadicElem u2 hu2 1 odd_one k, birthday_dyadicElem_one_le u2 hu2 k⟩

/-- Exact integer birthdays under `[NaturalBirthdayFaithful R]`: `birthday (z : R) = |z|`. -/
theorem birthday_intCast_eq [RingBirthday R] [NaturalBirthdayFaithful R] (z : ℤ) :
    RingBirthday.birthday ((z : ℤ) : R) = (z.natAbs : Ordinal) := by
  rcases Int.natAbs_eq z with hz | hz
  · have hcast : ((z : ℤ) : R) = ((z.natAbs : ℕ) : R) := by
      conv_lhs => rw [hz]
      simp
    rw [hcast, NaturalBirthdayFaithful.birthday_natCast]
  · have hcast : ((z : ℤ) : R) = -((z.natAbs : ℕ) : R) := by
      conv_lhs => rw [hz]
      simp
    rw [hcast, RingBirthday.birthday_neg, NaturalBirthdayFaithful.birthday_natCast]

theorem birthday_natCast_strictMono [RingBirthday R] [NaturalBirthdayFaithful R]
    {a b : ℕ} (hab : a < b) :
    RingBirthday.birthday ((a : ℕ) : R) < RingBirthday.birthday ((b : ℕ) : R) := by
  rw [NaturalBirthdayFaithful.birthday_natCast, NaturalBirthdayFaithful.birthday_natCast]
  exact_mod_cast hab

theorem birthday_natCast_injective [RingBirthday R] [NaturalBirthdayFaithful R]
    {a b : ℕ} :
    RingBirthday.birthday ((a : ℕ) : R) = RingBirthday.birthday ((b : ℕ) : R) ↔ a = b := by
  rw [NaturalBirthdayFaithful.birthday_natCast, NaturalBirthdayFaithful.birthday_natCast]
  exact ⟨fun h => Nat.cast_injective h, fun h => h ▸ rfl⟩

/-- No finite ordinal `B : ℕ` bounds `birthday` under `[NaturalBirthdayFaithful R]`. -/
theorem no_finite_bound_of_naturalFaithful [RingBirthday R] [NaturalBirthdayFaithful R]
    (B : ℕ) : ¬ (∀ x : R, RingBirthday.birthday x ≤ (B : Ordinal)) := by
  intro h
  have hB := h ((B + 1 : ℕ) : R)
  rw [NaturalBirthdayFaithful.birthday_natCast] at hB
  have hlt : (B : Ordinal) < ((B + 1 : ℕ) : Ordinal) := by exact_mod_cast Nat.lt_succ_self B
  exact not_le_of_gt hlt hB

/-- Even restricted to bounded binary fractions `{2⁻ᵏ | k : ℕ}`, no finite ordinal `B : ℕ`
bounds `birthday` under `[DyadicBirthdayLowerBound R]`. -/
theorem no_finite_bound_on_dyadics [RingBirthday R] [DyadicBirthdayLowerBound R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) (B : ℕ) :
    ¬ (∀ k : ℕ, RingBirthday.birthday (dyadicElem u2 1 k) ≤ (B : Ordinal)) := by
  intro h
  have hlow := le_birthday_dyadicElem u2 hu2 1 odd_one (B + 1)
  have hhi := h (B + 1)
  have hle : ((B + 1 : ℕ) : Ordinal) ≤ (B : Ordinal) := hlow.trans hhi
  have hlt : (B : Ordinal) < ((B + 1 : ℕ) : Ordinal) := by exact_mod_cast Nat.lt_succ_self B
  exact not_le_of_gt hlt hle

/-- `DyadicBirthdayLowerBound` with `2 ∈ Rˣ` forces the powers `(2 : R)^k` to be infinite-order
(ruling out positive-characteristic torsion such as `𝔽₃` where `2² = 1`). -/
theorem dyadicLowerBound_two_pow_ne_one [RingBirthday R] [DyadicBirthdayLowerBound R]
    {k : ℕ} (hk : 2 ≤ k) : (2 : R) ^ k ≠ 1 := by
  intro hpow
  have heq : (1 : R) * (2 : R) ^ k = ((1 : ℤ) : R) := by simp [hpow]
  have hlow := DyadicBirthdayLowerBound.dyadic_birthday_lower (1 : R) k 1 odd_one heq
  rw [RingBirthday.birthday_one] at hlow
  have hlt : (1 : Ordinal) < (k : Ordinal) := by exact_mod_cast (show 1 < k by omega)
  exact not_le_of_gt hlt hlow

/-- **`ringFlatBirthday` is refuted on `ℕ`** (at `n = 2`) over every `[CharZero R]`. -/
theorem ringFlatBirthday_not_naturalFaithful [Nontrivial R] [CharZero R] :
    ¬ @NaturalBirthdayFaithful R _ (ringBirthdayFlat R) := by
  intro h
  have h2 := @NaturalBirthdayFaithful.birthday_natCast R _ (ringBirthdayFlat R) h 2
  change ringFlatBirthday ((2 : ℕ) : R) = ((2 : ℕ) : Ordinal) at h2
  have hf : ringFlatBirthday ((2 : ℕ) : R) = 1 := by simp [ringFlatBirthday]
  rw [hf] at h2
  norm_num at h2

/-- **`ringFlatBirthday` is refuted on dyadics** (at `k = 2, m = 1`, i.e. `y = 1/4`) over
*every* nontrivial commutative ring `R` in which `2` is a unit — even without `CharZero R`. -/
theorem ringFlatBirthday_not_dyadicLowerBound [Nontrivial R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) :
    ¬ @DyadicBirthdayLowerBound R _ (ringBirthdayFlat R) := by
  intro h
  have hlow := @le_birthday_dyadicElem R _ (ringBirthdayFlat R) h u2 hu2 1 odd_one 2
  change ((2 : ℕ) : Ordinal) ≤ ringFlatBirthday (dyadicElem u2 1 2) at hlow
  have hhi : ringFlatBirthday (dyadicElem u2 1 2) ≤ 1 := ringFlatBirthday_le_one _
  have hle : ((2 : ℕ) : Ordinal) ≤ 1 := hlow.trans hhi
  norm_num at hle

/-- **`ringFlatBirthday` is refuted by `GenuineBirthday`** both via `ℕ` and via dyadics. -/
theorem ringFlatBirthday_not_genuineBirthday [Nontrivial R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) :
    ¬ @GenuineBirthday R _ (ringBirthdayFlat R) :=
  fun h => ringFlatBirthday_not_dyadicLowerBound u2 hu2 h.toDyadicBirthdayLowerBound

end UnitDyadics

/-! ## §5 — Strict separation: `NaturalBirthdayFaithful` does NOT imply `DyadicBirthdayLowerBound`

On `ℚ`, `ratCeilBirthday q := ⌈|q|⌉₊` gets every natural number right (`birthday n = n`) and
satisfies all five `RingBirthday` axioms, yet assigns day `1` to `1/4` (`k = 2`), refuting
`DyadicBirthdayLowerBound`. Kept as a `def` (never a global `instance`). -/

section RatCeilSeparation

/-- Ceiling-only candidate birthday on `ℚ`: ignores dyadic denominator complexity. -/
def ratCeilBirthday (q : ℚ) : Ordinal.{0} := ((⌈|q|⌉₊ : ℕ) : Ordinal)

private theorem nadd_natCast_ord (a b : ℕ) :
    Ordinal.nadd (a : Ordinal) (b : Ordinal) = ((a + b : ℕ) : Ordinal) := by
  rw [Ordinal.nadd_nat]; push_cast; rfl

theorem ratCeilBirthday_zero : ratCeilBirthday 0 = 0 := by
  simp [ratCeilBirthday]

theorem ratCeilBirthday_one : ratCeilBirthday 1 = 1 := by
  simp [ratCeilBirthday]

theorem ratCeilBirthday_neg (q : ℚ) : ratCeilBirthday (-q) = ratCeilBirthday q := by
  simp [ratCeilBirthday, abs_neg]

theorem ratCeilBirthday_add_le (x y : ℚ) :
    ratCeilBirthday (x + y) ≤ Ordinal.nadd (ratCeilBirthday x) (ratCeilBirthday y) := by
  unfold ratCeilBirthday
  rw [nadd_natCast_ord]
  have hceil : ⌈|x + y|⌉₊ ≤ ⌈|x|⌉₊ + ⌈|y|⌉₊ :=
    (Nat.ceil_mono (abs_add_le x y)).trans (Nat.ceil_add_le _ _)
  exact_mod_cast hceil

theorem ratCeilBirthday_midpoint_le (m x y : ℚ) (hm : m * 2 = x + y) :
    ratCeilBirthday m ≤ Ordinal.nadd (ratCeilBirthday x) (ratCeilBirthday y) + 1 := by
  unfold ratCeilBirthday
  rw [nadd_natCast_ord]
  have habs : |m| ≤ |x| + |y| := by
    have hmul : |m| * 2 = |x + y| := by
      calc |m| * 2 = |m| * |(2 : ℚ)| := by norm_num
        _ = |m * 2| := (abs_mul m 2).symm
        _ = |x + y| := by rw [hm]
    have htri := abs_add_le x y
    have hnn : (0 : ℚ) ≤ |x| + |y| := add_nonneg (abs_nonneg x) (abs_nonneg y)
    linarith
  have hceil : ⌈|m|⌉₊ ≤ ⌈|x|⌉₊ + ⌈|y|⌉₊ + 1 :=
    ((Nat.ceil_mono habs).trans (Nat.ceil_add_le _ _)).trans (Nat.le_succ _)
  have hcast : ((⌈|x|⌉₊ + ⌈|y|⌉₊ : ℕ) : Ordinal) + 1 = ((⌈|x|⌉₊ + ⌈|y|⌉₊ + 1 : ℕ) : Ordinal) := by
    push_cast; rfl
  rw [hcast]
  exact_mod_cast hceil

/-- `def`, never a global `instance`. -/
def ratCeilRingBirthday : RingBirthday.{0} ℚ where
  birthday := ratCeilBirthday
  birthday_zero := ratCeilBirthday_zero
  birthday_one := ratCeilBirthday_one
  birthday_neg := ratCeilBirthday_neg
  birthday_add_le := ratCeilBirthday_add_le
  birthday_midpoint_le m x y _ _ := ratCeilBirthday_midpoint_le m x y

theorem ratCeilBirthday_natCast (n : ℕ) : ratCeilBirthday (n : ℚ) = (n : Ordinal) := by
  simp [ratCeilBirthday]

theorem ratCeil_naturalFaithful : @NaturalBirthdayFaithful ℚ _ ratCeilRingBirthday :=
  @NaturalBirthdayFaithful.mk ℚ _ ratCeilRingBirthday ratCeilBirthday_natCast

theorem ratCeil_not_dyadicLowerBound : ¬ @DyadicBirthdayLowerBound ℚ _ ratCeilRingBirthday := by
  intro h
  have hq : (1 / 4 : ℚ) * (2 : ℚ) ^ 2 = ((1 : ℤ) : ℚ) := by norm_num
  have hlow := @DyadicBirthdayLowerBound.dyadic_birthday_lower ℚ _ ratCeilRingBirthday h
    (1 / 4 : ℚ) 2 1 odd_one hq
  change ((2 : ℕ) : Ordinal) ≤ ratCeilBirthday (1 / 4 : ℚ) at hlow
  have hceil : ⌈|(1 / 4 : ℚ)|⌉₊ ≤ 1 := Nat.ceil_le.mpr (by norm_num)
  have hhi : ratCeilBirthday (1 / 4 : ℚ) ≤ 1 := by
    unfold ratCeilBirthday
    exact_mod_cast hceil
  have hle : ((2 : ℕ) : Ordinal) ≤ 1 := hlow.trans hhi
  norm_num at hle

/-- **Strict separation (`ℝ`-free):** `NaturalBirthdayFaithful` does not imply
`DyadicBirthdayLowerBound`, even alongside all five `RingBirthday` axioms. -/
theorem naturalFaithful_not_imp_dyadicLowerBound_rat :
    ∃ B : RingBirthday.{0} ℚ,
      @NaturalBirthdayFaithful ℚ _ B ∧ ¬ @DyadicBirthdayLowerBound ℚ _ B :=
  ⟨ratCeilRingBirthday, ratCeil_naturalFaithful, ratCeil_not_dyadicLowerBound⟩

end RatCeilSeparation

/-! ## §6 — Constructive `ℝ`-free non-vacuity witness: Conway dyadic birthday on `ℚ`

Proves that `RingBirthday` + `GenuineBirthday` (`NaturalBirthdayFaithful` +
`DyadicBirthdayLowerBound`, in fact with the sharper Conway inequality `k + 1 ≤ birthday q`
for odd-numerator dyadics) is consistent and inhabited without touching `ℝ` or `ℝ*`. -/

section RatConwayDyadicModel

open scoped Classical

/-- `q : ℚ` is a dyadic rational if `q * 2^k` is an integer for some `k : ℕ`. -/
def IsRatDyadic (q : ℚ) : Prop := ∃ k : ℕ, ∃ m : ℤ, q * (2 : ℚ) ^ k = (m : ℚ)

/-- Minimal binary denominator exponent `e(q)` with `q * 2^{e(q)} ∈ ℤ` (`0` off dyadics). -/
noncomputable def ratDyExp (q : ℚ) : ℕ :=
  if h : IsRatDyadic q then Nat.find h else 0

theorem ratDyExp_spec {q : ℚ} (h : IsRatDyadic q) :
    ∃ m : ℤ, q * (2 : ℚ) ^ ratDyExp q = (m : ℚ) := by
  rw [ratDyExp, dif_pos h]
  exact Nat.find_spec h

theorem ratDyExp_le {q : ℚ} {k : ℕ} {m : ℤ} (hk : q * (2 : ℚ) ^ k = (m : ℚ)) :
    ratDyExp q ≤ k := by
  have h : IsRatDyadic q := ⟨k, m, hk⟩
  rw [ratDyExp, dif_pos h]
  exact Nat.find_min' h ⟨m, hk⟩

/-- **Exact binary valuation of an odd-numerator dyadic:** if `q * 2^k = m` with `Odd m`,
then `ratDyExp q = k`. -/
theorem ratDyExp_eq_of_odd {q : ℚ} {k : ℕ} {m : ℤ}
    (hm : Odd m) (hq : q * (2 : ℚ) ^ k = (m : ℚ)) : ratDyExp q = k := by
  apply le_antisymm (ratDyExp_le hq)
  by_contra hlt
  push_neg at hlt
  obtain ⟨z, hz⟩ := ratDyExp_spec ⟨k, m, hq⟩
  set d := k - ratDyExp q with hd_def
  have hd_pos : 1 ≤ d := by omega
  obtain ⟨d', hd'⟩ : ∃ d', d = d' + 1 := ⟨d - 1, by omega⟩
  have hk_split : k = ratDyExp q + (d' + 1) := by omega
  have hpow : (2 : ℚ) ^ k = (2 : ℚ) ^ ratDyExp q * (2 : ℚ) ^ (d' + 1) := by
    rw [hk_split, pow_add]
  have hm_eq : (m : ℚ) = ((z * 2 ^ (d' + 1) : ℤ) : ℚ) := by
    calc (m : ℚ) = q * (2 : ℚ) ^ k := hq.symm
      _ = (q * (2 : ℚ) ^ ratDyExp q) * (2 : ℚ) ^ (d' + 1) := by rw [hpow, mul_assoc]
      _ = (z : ℚ) * (2 : ℚ) ^ (d' + 1) := by rw [hz]
      _ = ((z * 2 ^ (d' + 1) : ℤ) : ℚ) := by push_cast; ring
  have hm_int : m = z * 2 ^ (d' + 1) := Int.cast_injective hm_eq
  rcases hm with ⟨t, ht⟩
  have hpow_int : z * 2 ^ (d' + 1) = 2 * (z * 2 ^ d') := by ring
  omega

private theorem mul_pow_int_of_le_rat {q : ℚ} {a b : ℕ} {m : ℤ}
    (hm : q * (2 : ℚ) ^ a = (m : ℚ)) (hab : a ≤ b) :
    ∃ n : ℤ, q * (2 : ℚ) ^ b = (n : ℚ) := by
  refine ⟨m * 2 ^ (b - a), ?_⟩
  have hpow : (2 : ℚ) ^ b = (2 : ℚ) ^ a * (2 : ℚ) ^ (b - a) := by
    rw [← pow_add, Nat.add_sub_cancel' hab]
  rw [hpow, ← mul_assoc, hm]
  push_cast
  ring

theorem isRatDyadic_add {x y : ℚ} (hx : IsRatDyadic x) (hy : IsRatDyadic y) :
    IsRatDyadic (x + y) ∧ ratDyExp (x + y) ≤ max (ratDyExp x) (ratDyExp y) := by
  obtain ⟨m₁, h₁⟩ := ratDyExp_spec hx
  obtain ⟨m₂, h₂⟩ := ratDyExp_spec hy
  obtain ⟨n₁, g₁⟩ := mul_pow_int_of_le_rat h₁ (le_max_left _ _)
  obtain ⟨n₂, g₂⟩ := mul_pow_int_of_le_rat h₂ (le_max_right _ _)
  have hsum : (x + y) * (2 : ℚ) ^ max (ratDyExp x) (ratDyExp y) = ((n₁ + n₂ : ℤ) : ℚ) := by
    rw [add_mul, g₁, g₂]; push_cast; ring
  exact ⟨⟨_, n₁ + n₂, hsum⟩, ratDyExp_le hsum⟩

theorem isRatDyadic_midpoint {m x y : ℚ} (hm : m * 2 = x + y)
    (hx : IsRatDyadic x) (hy : IsRatDyadic y) :
    IsRatDyadic m ∧ ratDyExp m ≤ max (ratDyExp x) (ratDyExp y) + 1 := by
  obtain ⟨hxy, hexp_xy⟩ := isRatDyadic_add hx hy
  obtain ⟨z, hz⟩ := ratDyExp_spec hxy
  obtain ⟨n, hn⟩ := mul_pow_int_of_le_rat hz hexp_xy
  have hmid : m * (2 : ℚ) ^ (max (ratDyExp x) (ratDyExp y) + 1) = (n : ℚ) := by
    calc m * (2 : ℚ) ^ (max (ratDyExp x) (ratDyExp y) + 1)
        = (m * 2) * (2 : ℚ) ^ max (ratDyExp x) (ratDyExp y) := by rw [pow_succ', ← mul_assoc]
      _ = (x + y) * (2 : ℚ) ^ max (ratDyExp x) (ratDyExp y) := by rw [hm]
      _ = (n : ℚ) := hn
  exact ⟨⟨_, n, hmid⟩, ratDyExp_le hmid⟩

theorem isRatDyadic_neg {q : ℚ} (hq : IsRatDyadic q) : IsRatDyadic (-q) := by
  obtain ⟨k, m, hm⟩ := hq
  exact ⟨k, -m, by rw [neg_mul, hm]; push_cast; ring⟩

theorem ratDyExp_neg (q : ℚ) : ratDyExp (-q) = ratDyExp q := by
  by_cases hq : IsRatDyadic q
  · apply le_antisymm
    · obtain ⟨m, hm⟩ := ratDyExp_spec hq
      exact ratDyExp_le (m := -m) (by rw [Int.cast_neg, ← hm]; ring)
    · obtain ⟨m, hm⟩ := ratDyExp_spec (isRatDyadic_neg hq)
      exact ratDyExp_le (m := -m) (by rw [Int.cast_neg, ← hm]; ring)
  · have hnq : ¬ IsRatDyadic (-q) := fun h => hq (by simpa using isRatDyadic_neg h)
    rw [ratDyExp, dif_neg hnq, ratDyExp, dif_neg hq]

theorem isRatDyadic_natCast (n : ℕ) : IsRatDyadic (n : ℚ) :=
  ⟨0, n, by simp⟩

theorem ratDyExp_natCast (n : ℕ) : ratDyExp (n : ℚ) = 0 :=
  Nat.le_zero.mp (ratDyExp_le (k := 0) (m := n) (by simp))

/-- Conway finite day `⌈|q|⌉₊ + ratDyExp q` on dyadic rationals in `ℚ`. -/
noncomputable def ratConwayDay (q : ℚ) : ℕ := ⌈|q|⌉₊ + ratDyExp q

/-- Conway birthday on `ℚ`: `ratConwayDay q` on dyadics, `ω` on non-dyadic rationals (`1/3`, …). -/
noncomputable def ratConwayBirthday (q : ℚ) : Ordinal.{0} :=
  if IsRatDyadic q then ((ratConwayDay q : ℕ) : Ordinal) else Ordinal.omega0

theorem ratConwayBirthday_of_dyadic {q : ℚ} (hq : IsRatDyadic q) :
    ratConwayBirthday q = ((ratConwayDay q : ℕ) : Ordinal) := by
  rw [ratConwayBirthday, if_pos hq]

theorem ratConwayBirthday_of_not_dyadic {q : ℚ} (hq : ¬ IsRatDyadic q) :
    ratConwayBirthday q = Ordinal.omega0 := by
  rw [ratConwayBirthday, if_neg hq]

theorem ratConwayBirthday_le_omega (q : ℚ) : ratConwayBirthday q ≤ Ordinal.omega0 := by
  by_cases hq : IsRatDyadic q
  · rw [ratConwayBirthday_of_dyadic hq]
    exact (Ordinal.nat_lt_omega0 _).le
  · rw [ratConwayBirthday_of_not_dyadic hq]

private theorem omega_le_nadd_rat {x y : ℚ} (h : ¬ (IsRatDyadic x ∧ IsRatDyadic y)) :
    Ordinal.omega0 ≤ Ordinal.nadd (ratConwayBirthday x) (ratConwayBirthday y) := by
  rcases not_and_or.mp h with hx | hy
  · rw [ratConwayBirthday_of_not_dyadic hx]; exact Ordinal.le_self_nadd
  · rw [ratConwayBirthday_of_not_dyadic hy]; exact Ordinal.le_nadd_self

theorem ratConwayBirthday_zero : ratConwayBirthday 0 = 0 := by
  have h := ratConwayBirthday_of_dyadic (isRatDyadic_natCast 0)
  unfold ratConwayDay at h
  rw [ratDyExp_natCast 0] at h
  simpa using h

theorem ratConwayBirthday_one : ratConwayBirthday 1 = 1 := by
  have h := ratConwayBirthday_of_dyadic (isRatDyadic_natCast 1)
  unfold ratConwayDay at h
  rw [ratDyExp_natCast 1] at h
  simpa using h

theorem ratConwayBirthday_neg (q : ℚ) : ratConwayBirthday (-q) = ratConwayBirthday q := by
  by_cases hq : IsRatDyadic q
  · rw [ratConwayBirthday_of_dyadic (isRatDyadic_neg hq), ratConwayBirthday_of_dyadic hq]
    simp [ratConwayDay, abs_neg, ratDyExp_neg]
  · have hnq : ¬ IsRatDyadic (-q) := fun h => hq (by simpa using isRatDyadic_neg h)
    rw [ratConwayBirthday_of_not_dyadic hnq, ratConwayBirthday_of_not_dyadic hq]

theorem ratConwayBirthday_add_le (x y : ℚ) :
    ratConwayBirthday (x + y) ≤ Ordinal.nadd (ratConwayBirthday x) (ratConwayBirthday y) := by
  by_cases h : IsRatDyadic x ∧ IsRatDyadic y
  · obtain ⟨hx, hy⟩ := h
    obtain ⟨hxy, hexp⟩ := isRatDyadic_add hx hy
    rw [ratConwayBirthday_of_dyadic hxy, ratConwayBirthday_of_dyadic hx,
      ratConwayBirthday_of_dyadic hy, nadd_natCast_ord]
    have hceil : ⌈|x + y|⌉₊ ≤ ⌈|x|⌉₊ + ⌈|y|⌉₊ :=
      (Nat.ceil_mono (abs_add_le x y)).trans (Nat.ceil_add_le _ _)
    have hmax : max (ratDyExp x) (ratDyExp y) ≤ ratDyExp x + ratDyExp y :=
      max_le_add_of_nonneg (Nat.zero_le _) (Nat.zero_le _)
    unfold ratConwayDay
    exact_mod_cast (show ⌈|x + y|⌉₊ + ratDyExp (x + y) ≤
      (⌈|x|⌉₊ + ratDyExp x) + (⌈|y|⌉₊ + ratDyExp y) by omega)
  · exact (ratConwayBirthday_le_omega _).trans (omega_le_nadd_rat h)

theorem ratConwayBirthday_midpoint_le (m x y : ℚ) (hm : m * 2 = x + y) :
    ratConwayBirthday m ≤ Ordinal.nadd (ratConwayBirthday x) (ratConwayBirthday y) + 1 := by
  by_cases h : IsRatDyadic x ∧ IsRatDyadic y
  · obtain ⟨hx, hy⟩ := h
    obtain ⟨hmd, hexp⟩ := isRatDyadic_midpoint hm hx hy
    rw [ratConwayBirthday_of_dyadic hmd, ratConwayBirthday_of_dyadic hx,
      ratConwayBirthday_of_dyadic hy, nadd_natCast_ord]
    have habs : |m| ≤ |x| + |y| := by
      have hmul : |m| * 2 = |x + y| := by
        calc |m| * 2 = |m| * |(2 : ℚ)| := by norm_num
          _ = |m * 2| := (abs_mul m 2).symm
          _ = |x + y| := by rw [hm]
      have htri := abs_add_le x y
      have hnn : (0 : ℚ) ≤ |x| + |y| := add_nonneg (abs_nonneg x) (abs_nonneg y)
      linarith
    have hceil : ⌈|m|⌉₊ ≤ ⌈|x|⌉₊ + ⌈|y|⌉₊ :=
      (Nat.ceil_mono habs).trans (Nat.ceil_add_le _ _)
    have hmax : max (ratDyExp x) (ratDyExp y) ≤ ratDyExp x + ratDyExp y :=
      max_le_add_of_nonneg (Nat.zero_le _) (Nat.zero_le _)
    have hcast : ((ratConwayDay x + ratConwayDay y : ℕ) : Ordinal) + 1 =
        ((ratConwayDay x + ratConwayDay y + 1 : ℕ) : Ordinal) := by
      push_cast; rfl
    rw [hcast]
    unfold ratConwayDay
    exact_mod_cast (show ⌈|m|⌉₊ + ratDyExp m ≤
      (⌈|x|⌉₊ + ratDyExp x) + (⌈|y|⌉₊ + ratDyExp y) + 1 by omega)
  · exact (ratConwayBirthday_le_omega _).trans
      ((omega_le_nadd_rat h).trans (Order.le_succ _ |>.trans_eq (Order.succ_eq_add_one _)))

/-- Constructive `ℝ`-free `RingBirthday` model on `ℚ` (`def`, never a global `instance`). -/
noncomputable def ratConwayRingBirthday : RingBirthday.{0} ℚ where
  birthday := ratConwayBirthday
  birthday_zero := ratConwayBirthday_zero
  birthday_one := ratConwayBirthday_one
  birthday_neg := ratConwayBirthday_neg
  birthday_add_le := ratConwayBirthday_add_le
  birthday_midpoint_le m x y _ _ := ratConwayBirthday_midpoint_le m x y

theorem ratConwayBirthday_natCast (n : ℕ) :
    ratConwayBirthday ((n : ℕ) : ℚ) = (n : Ordinal) := by
  rw [ratConwayBirthday_of_dyadic (isRatDyadic_natCast n)]
  simp [ratConwayDay, ratDyExp_natCast]

/-- **Sharper Conway dyadic lower bound on `ℚ`:** for every odd integer `m` and `q * 2^k = m`,
`k + 1 ≤ ratConwayBirthday q` (since `Odd m` implies `q ≠ 0`, hence `1 ≤ ⌈|q|⌉₊`). -/
theorem ratConwayBirthday_odd_dyadic_succ_le {q : ℚ} {k : ℕ} {m : ℤ}
    (hm : Odd m) (hq : q * (2 : ℚ) ^ k = (m : ℚ)) :
    ((k + 1 : ℕ) : Ordinal) ≤ ratConwayBirthday q := by
  have hd : IsRatDyadic q := ⟨k, m, hq⟩
  rw [ratConwayBirthday_of_dyadic hd]
  have hexp : ratDyExp q = k := ratDyExp_eq_of_odd hm hq
  have hm_ne : m ≠ 0 := by rcases hm with ⟨t, ht⟩; omega
  have hq_ne : q ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at hq
    exact hm_ne (Int.cast_injective hq.symm)
  have hceil_pos : 1 ≤ ⌈|q|⌉₊ := Nat.one_le_iff_ne_zero.mpr (by
    simp [Nat.ceil_eq_zero, not_le.mpr (abs_pos.mpr hq_ne)])
  unfold ratConwayDay
  exact_mod_cast (show k + 1 ≤ ⌈|q|⌉₊ + ratDyExp q by omega)

/-- **Non-vacuity theorem (`ℝ`-free):** `ratConwayRingBirthday` satisfies the full
`GenuineBirthday ℚ` mixin (`NaturalBirthdayFaithful ℚ` + `DyadicBirthdayLowerBound ℚ`). -/
theorem ratConwayGenuineBirthday : @GenuineBirthday ℚ _ ratConwayRingBirthday :=
  @GenuineBirthday.mk ℚ _ ratConwayRingBirthday
    (@NaturalBirthdayFaithful.mk ℚ _ ratConwayRingBirthday ratConwayBirthday_natCast)
    (@DyadicBirthdayLowerBound.mk ℚ _ ratConwayRingBirthday (fun q k m hm hq => by
      have hle : (k : Ordinal) ≤ ((k + 1 : ℕ) : Ordinal) := by exact_mod_cast Nat.le_succ k
      exact hle.trans (ratConwayBirthday_odd_dyadic_succ_le hm hq)))

end RatConwayDyadicModel

end QOU.AppendixSurreals
