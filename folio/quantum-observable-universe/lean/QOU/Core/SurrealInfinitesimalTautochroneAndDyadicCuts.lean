/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.StagedSurrealLawvereCut
import QOU.Core.CatalanConstantTermPeriodResidues
import QOU.Observations.GenuineDyadicBirthday
import QOU.Core.HuygensTautochroneAndAbelCatalanBridge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Surreal Infinitesimal Halo Separation, Genuine Dyadic Birthday Bounds on Abel–Catalan Summands, and `StagedCut` Disjointness (`qou-3kkl`)

`ℝ`-free constructive formalization (`0 sorry`, standard axioms only, `0` `[Field]` / `field_simp`,
`0` `Real.*`, `0 Coev`) for surreal / infinitesimal sub-epic `qou-3kkl` (`cj1b7`, `bday`, and
cosmological-endpoint / harmonic-infinitesimal separation), synthesizing
`QOU.Core.StagedSurrealLawvereCut`, `QOU.Core.CatalanConstantTermPeriodResidues`,
`QOU.Observations.GenuineDyadicBirthday`, and `QOU.Core.HuygensTautochroneAndAbelCatalanBridge`:

1. **§1 `LaurentPolynomial R` Finite Halo, Infinitesimal Ideal, and Big-Bang vs Heat-Death Separation:**
   - Over **any** `[CommRing R]` in `LaurentPolynomial R` (`T 1 = ω`, `T (-1) = ε = ω⁻¹`), defines
     `IsLaurentFinite` (`∀ m > 0, coeff_m = 0`), `IsLaurentInfinitesimal` (`∀ m ≥ 0, coeff_m = 0`),
     and the algebraic standard-part functional `laurentSt f := laurentCoeff f 0`.
   - Proves over **every** `[CommRing R]` that at the Big-Bang deformation `q_BB = 1 + ε = 1 + T (-1)`:
     * `(q_BB - 1) * T 1 = 1` (lifting `c_q = (q - 1)⁻¹ = ω` from `[SurrealField K]` to `[CommRing R]`
       with zero division);
     * `IsLaurentFinite q_BB`, `laurentSt q_BB = 1`, and `IsLaurentInfinitesimal (q_BB - 1)`;
     * whereas at the Heat-Death endpoint `q_HD = ω = T 1`, `IsLaurentInfinitesimal (T (-1))`
       (`q_HD⁻¹ = ε`) and over `[Nontrivial R]` `¬ IsLaurentFinite q_HD` (`laurentCoeff (T 1) 1 = 1 ≠ 0`),
       separating the two endpoints in Conway valuation without placeholder collapse.

2. **§2 `[CommRing R]` Genuine Dyadic Birthday Lower Bound & `ℚ` Transfinite Jump (`cj1b7` / `bday`):**
   - Proves `centralBinom_lt_four_pow` (`C(2n, n) < 4^n` for `1 ≤ n`), forcing the 2-adic valuation of
     `C(2n, n)` to satisfy `v_2(C(2n, n)) ≤ 2n - 1`.
   - Deduces `abelCatalan_inv16_dyadic_birthday_ge_two_mul_add_one`: over **every** `[CommRing R]`
     equipped with a unit `u2 : Rˣ` (`(u2 : R) = 2`) and `[RingBirthday R] [DyadicBirthdayLowerBound R]`,
     the Abel–Catalan `X = 1/16` chord element `C(2n, n) / 16^n` satisfies
     `2n + 1 ≤ birthday (dyadicElem u2 (C(2n, n)) (4n))` for all `n ≥ 1`.
   - On `ℚ` under `ratConwayBirthday`, proves the sharp dichotomy:
     * the pure chord kernel `catalanChordKernel n = C(2n, n) / 16^n` is a **finite-birthday dyadic
       surreal** at every `n ≥ 1` with `2n + 2 ≤ ratConwayBirthday (catalanChordKernel n) < ω₀`;
     * applying the odd Euler-resolvent `(2 θ_X + 1)⁻¹` (`vol41CatalanTerm 1 = 1 / 36`) exits the
       dyadic tree (`¬ IsRatDyadic (vol41CatalanTerm 1)`) and jumps immediately to transfinite
       Conway birthday `ratConwayBirthday (vol41CatalanTerm 1) = ω₀`.

3. **§3 Exact Summand Bridge & All-Stage Constructive `LawvereCut` Separation (`0 Coev`, `0 ℝ`):**
   - Identifies `vol41CatalanTerm n = abelVol41SummandAtInv16 n` and
     `piCatalanTerm n = abelPiSummandAtInv16 n`, and proves `vol41CatalanHi N < piCatalanLo M` for
     **all** stages `N, M : ℕ` (`56 / 27 < 3`).

4. **§4 Surreal `ε^2` Conway-Grade `-2` Stationarity & Curvature of Huygens's Cycloid:**
   - Over any `[CommRing R]`, an infinitesimal bottom-of-bowl arc-length perturbation
     `δs = C(v₀) * T (-1)` produces potential `8 R δh = (δs)^2 = C(v₀^2) * T (-2)`, which is strictly
     infinitesimal, vanishes at linear grade `-1` (equilibrium stationarity), and carries exact
     grade-`(-2)` curvature `v₀^2`.
-/

set_option autoImplicit false

namespace QOU.Core.SurrealInfinitesimalTautochroneAndDyadicCuts

open LaurentPolynomial
open QOU.Core.StagedSurrealLawvereCut
open QOU.Core.CatalanConstantTermPeriodResidues
open QOU.AppendixSurreals
open QOU.Core.HuygensTautochroneAndAbelCatalanBridge

/-! ## Section 1 — `LaurentPolynomial R` Finite Halo, Infinitesimal Ideal, & Endpoint Separation -/

section LaurentHaloAndEndpoints

variable {R : Type*} [CommRing R]

/-- Elements of `LaurentPolynomial R` (`R[ω, ω⁻¹]` with `T 1 = ω`, `T (-1) = ε`) bounded in
Conway valuation: no positive `ω^m` (`m > 0`) poles appear. -/
def IsLaurentFinite (f : LaurentPolynomial R) : Prop :=
  ∀ m : ℤ, 0 < m → laurentCoeff f m = 0

/-- Strictly infinitesimal elements of `LaurentPolynomial R`: supported exclusively on strictly
negative Conway grades `m < 0` (`ε^1, ε^2, …`). -/
def IsLaurentInfinitesimal (f : LaurentPolynomial R) : Prop :=
  ∀ m : ℤ, 0 ≤ m → laurentCoeff f m = 0

/-- Algebraic standard-part functional extracting the `ω^0` (`T 0`) coefficient. -/
def laurentSt (f : LaurentPolynomial R) : R :=
  laurentCoeff f 0

/-- Big-Bang surreal substrate parameter `q_BB := 1 + ε = 1 + T (-1)` in `LaurentPolynomial R`. -/
noncomputable def qBigBang : LaurentPolynomial R :=
  1 + T (-1)

/-- Heat-Death surreal substrate parameter `q_HD := ω = T 1` in `LaurentPolynomial R`. -/
noncomputable def qHeatDeath : LaurentPolynomial R :=
  T 1

theorem isLaurentFinite_of_isLaurentInfinitesimal {f : LaurentPolynomial R}
    (hf : IsLaurentInfinitesimal f) : IsLaurentFinite f :=
  fun m hm => hf m (le_of_lt hm)

theorem laurentSt_eq_zero_of_isLaurentInfinitesimal {f : LaurentPolynomial R}
    (hf : IsLaurentInfinitesimal f) : laurentSt f = 0 :=
  hf 0 le_rfl

theorem isLaurentFinite_add {f g : LaurentPolynomial R}
    (hf : IsLaurentFinite f) (hg : IsLaurentFinite g) : IsLaurentFinite (f + g) := by
  intro m hm
  rw [laurentCoeff_add, hf m hm, hg m hm, add_zero]

theorem isLaurentInfinitesimal_T_neg {k : ℕ} (hk : 1 ≤ k) :
    IsLaurentInfinitesimal (T (-(k : ℤ)) : LaurentPolynomial R) := by
  intro m hm
  rw [laurentCoeff_T, if_neg (by omega)]

/-- **Keystone Big-Bang vs Heat-Death Separation (`bigBang_vs_heatDeath_laurent_separation`):**
Over **any** `[CommRing R]`, `q_BB = 1 + T (-1)` satisfies `(q_BB - 1) * T 1 = 1` (`c_q = ω`),
belongs to the finite halo with `laurentSt q_BB = 1` and strictly infinitesimal deviation
`q_BB - 1 = ε`, whereas `q_HD = T 1` has strictly infinitesimal reciprocal `T (-1)` and (whenever
`[Nontrivial R]`) lies strictly outside the finite halo (`¬ IsLaurentFinite q_HD`). -/
theorem bigBang_vs_heatDeath_laurent_separation :
    ((qBigBang : LaurentPolynomial R) - 1) * T 1 = 1 ∧
      IsLaurentFinite (qBigBang : LaurentPolynomial R) ∧
      laurentSt (qBigBang : LaurentPolynomial R) = 1 ∧
      IsLaurentInfinitesimal ((qBigBang : LaurentPolynomial R) - 1) ∧
      IsLaurentInfinitesimal (T (-1) : LaurentPolynomial R) := by
  have hsub : (qBigBang : LaurentPolynomial R) - 1 = T (-1) := by
    unfold qBigBang
    ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hsub, ← T_add]
    have hz : (-1 : ℤ) + 1 = 0 := by omega
    rw [hz, T_zero]
  · intro m hm
    unfold qBigBang
    rw [laurentCoeff_add]
    change laurentCoeff (C (1 : R)) m + laurentCoeff (T (-1)) m = 0
    rw [laurentCoeff_C, if_neg (by omega), laurentCoeff_T, if_neg (by omega), add_zero]
  · unfold laurentSt qBigBang
    rw [laurentCoeff_add]
    change laurentCoeff (C (1 : R)) 0 + laurentCoeff (T (-1)) 0 = 1
    rw [laurentCoeff_C, if_pos rfl, laurentCoeff_T, if_neg (by decide), add_zero]
  · rw [hsub]
    exact isLaurentInfinitesimal_T_neg (k := 1) le_rfl
  · exact isLaurentInfinitesimal_T_neg (k := 1) le_rfl

/-- Over any `[Nontrivial R]`, `q_HD = T 1` is strictly transfinite (`¬ IsLaurentFinite q_HD`),
distinguishing Heat-Death (`q = ω`) from Big-Bang (`q = 1 + ε`). -/
theorem not_isLaurentFinite_qHeatDeath [Nontrivial R] :
    ¬ IsLaurentFinite (qHeatDeath : LaurentPolynomial R) := by
  intro hfin
  have h1 := hfin 1 (by decide)
  unfold qHeatDeath at h1
  rw [laurentCoeff_T, if_pos rfl] at h1
  exact one_ne_zero h1

end LaurentHaloAndEndpoints

/-! ## Section 2 — `[CommRing R]` Genuine Dyadic Birthday Bounds & `ℚ` Transfinite Jump (`cj1b7`) -/

section GenuineDyadicBirthdayAbelCatalan

/-- Every central binomial coefficient `C(2n, n)` is strictly positive. -/
theorem centralBinom_pos_all (n : ℕ) : 0 < n.centralBinom := by
  induction n with
  | zero =>
    rw [Nat.centralBinom_zero]
    decide
  | succ k ih =>
    have hrec := Nat.succ_mul_centralBinom_succ k
    have hpos_rhs : 0 < 2 * (2 * k + 1) * k.centralBinom := by positivity
    rw [← hrec] at hpos_rhs
    exact Nat.pos_of_mul_pos_left hpos_rhs

/-- Strict inequality `C(2n, n) < 4^n` for all `n ≥ 1`. -/
theorem centralBinom_lt_four_pow {n : ℕ} (hn : 1 ≤ n) : n.centralBinom < 4 ^ n := by
  induction n with
  | zero => omega
  | succ k ih =>
    cases k with
    | zero => decide
    | succ m =>
      have hk_lt : (m + 1).centralBinom < 4 ^ (m + 1) := ih (by omega)
      have hpos : 0 < (m + 1).centralBinom := centralBinom_pos_all (m + 1)
      have hrec := Nat.succ_mul_centralBinom_succ (m + 1)
      apply Nat.lt_of_mul_lt_mul_left (a := m + 2)
      calc
        (m + 2) * (m + 2).centralBinom
            = 2 * (2 * (m + 1) + 1) * (m + 1).centralBinom := hrec
        _ < 4 * (m + 2) * (m + 1).centralBinom := by
            have hcoef : 2 * (2 * (m + 1) + 1) < 4 * (m + 2) := by omega
            exact Nat.mul_lt_mul_of_pos_right hcoef hpos
        _ < 4 * (m + 2) * 4 ^ (m + 1) :=
            Nat.mul_lt_mul_of_pos_left hk_lt (by positivity)
        _ = (m + 2) * 4 ^ (m + 2) := by ring

/-- Constructive odd-part extraction `k = 2^e * m` (`Odd m`) for any `0 < k`. -/
theorem exists_two_pow_mul_odd_of_pos :
    ∀ k : ℕ, 0 < k → ∃ e m : ℕ, k = 2 ^ e * m ∧ Odd m
  | k, hk => by
    by_cases hmod : k % 2 = 1
    · exact ⟨0, k, by simp, ⟨k / 2, by omega⟩⟩
    · have hhalf_pos : 0 < k / 2 := by omega
      have hhalf_lt : k / 2 < k := Nat.div_lt_self hk (by decide)
      obtain ⟨e, m, hem, hodd⟩ := exists_two_pow_mul_odd_of_pos (k / 2) hhalf_pos
      refine ⟨e + 1, m, ?_, hodd⟩
      have hk2 : k = 2 * (k / 2) := by omega
      rw [hk2, hem, pow_succ']
      ring
termination_by k => k

/-- For every `n ≥ 1`, `C(2n, n) = 2^e * m` with `Odd m` and `e + 1 ≤ 2n` (so `4n - e ≥ 2n + 1`). -/
theorem centralBinom_odd_part_exponent_bound {n : ℕ} (hn : 1 ≤ n) :
    ∃ e m : ℕ, n.centralBinom = 2 ^ e * m ∧ Odd m ∧ e + 1 ≤ 2 * n := by
  obtain ⟨e, m, hem, hodd⟩ := exists_two_pow_mul_odd_of_pos n.centralBinom (centralBinom_pos_all n)
  refine ⟨e, m, hem, hodd, ?_⟩
  have hm_pos : 1 ≤ m := by
    rcases hodd with ⟨t, ht⟩
    omega
  have hlt4 : n.centralBinom < 2 ^ (2 * n) := by
    have h4 : (4 : ℕ) ^ n = 2 ^ (2 * n) := by
      have : (4 : ℕ) = 2 ^ 2 := by decide
      rw [this, ← pow_mul]
    rw [← h4]
    exact centralBinom_lt_four_pow hn
  have hpow_lt : 2 ^ e < 2 ^ (2 * n) := by
    calc
      2 ^ e = 2 ^ e * 1 := (mul_one _).symm
      _ ≤ 2 ^ e * m := Nat.mul_le_mul_left _ hm_pos
      _ = n.centralBinom := hem.symm
      _ < 2 ^ (2 * n) := hlt4
  have he_lt : e < 2 * n := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp hpow_lt
  omega

/-- **Keystone `[CommRing R]` Dyadic Birthday Lower Bound (`abelCatalan_inv16_dyadic_birthday_ge_two_mul_add_one`):**
Over **every** commutative ring `R` equipped with a unit `u2 : Rˣ` (`(u2 : R) = 2`) and
`[RingBirthday R] [DyadicBirthdayLowerBound R]`, for every `n ≥ 1` the Abel–Catalan `X = 1/16`
chord element `C(2n, n) / 16^n = dyadicElem u2 (C(2n, n)) (4n)` has genuine Conway birthday at
least `2n + 1` (`flatBirthday`'s value `1` is linearly separated at every `n ≥ 1`). -/
theorem abelCatalan_inv16_dyadic_birthday_ge_two_mul_add_one
    {R : Type*} [CommRing R] [RingBirthday R] [DyadicBirthdayLowerBound R]
    (u2 : Rˣ) (hu2 : (u2 : R) = 2) {n : ℕ} (hn : 1 ≤ n) :
    ((2 * n + 1 : ℕ) : Ordinal) ≤
      RingBirthday.birthday (dyadicElem u2 (n.centralBinom : ℤ) (4 * n)) := by
  obtain ⟨e, m, hem, hodd_nat, he_le⟩ := centralBinom_odd_part_exponent_bound hn
  have hodd_int : Odd (m : ℤ) := by
    rcases hodd_nat with ⟨t, rfl⟩
    exact ⟨(t : ℤ), by push_cast; ring⟩
  have he_le4 : e ≤ 4 * n := by omega
  have hmul :
      dyadicElem u2 (n.centralBinom : ℤ) (4 * n) * (2 : R) ^ (4 * n - e) = ((m : ℤ) : R) := by
    have hfull := dyadicElem_mul_two_pow u2 hu2 (n.centralBinom : ℤ) (4 * n)
    have hsplit : 4 * n = (4 * n - e) + e := by omega
    have hu_inv : (2 : R) ^ e * (↑((u2 ^ e)⁻¹) : R) = 1 := by
      have hp : ((u2 ^ e : Rˣ) : R) = (2 : R) ^ e := by rw [Units.val_pow_eq_pow_val, hu2]
      rw [← hp]
      exact Units.mul_inv (u2 ^ e)
    calc
      dyadicElem u2 (n.centralBinom : ℤ) (4 * n) * (2 : R) ^ (4 * n - e)
          = dyadicElem u2 (n.centralBinom : ℤ) (4 * n) *
              ((2 : R) ^ (4 * n - e) * ((2 : R) ^ e * (↑((u2 ^ e)⁻¹) : R))) := by
                rw [hu_inv, mul_one]
      _ = (dyadicElem u2 (n.centralBinom : ℤ) (4 * n) * (2 : R) ^ ((4 * n - e) + e)) *
            (↑((u2 ^ e)⁻¹) : R) := by rw [pow_add]; ring
      _ = ((n.centralBinom : ℤ) : R) * (↑((u2 ^ e)⁻¹) : R) := by rw [← hsplit, hfull]
      _ = ((m : ℤ) : R) * ((2 : R) ^ e * (↑((u2 ^ e)⁻¹) : R)) := by
            rw [Int.cast_natCast, hem]
            push_cast
            ring
      _ = ((m : ℤ) : R) := by rw [hu_inv, mul_one]
  have hlow :=
    DyadicBirthdayLowerBound.dyadic_birthday_lower
      (dyadicElem u2 (n.centralBinom : ℤ) (4 * n)) (4 * n - e) (m : ℤ) hodd_int hmul
  have hord : ((2 * n + 1 : ℕ) : Ordinal) ≤ ((4 * n - e : ℕ) : Ordinal) := by
    exact_mod_cast (show 2 * n + 1 ≤ 4 * n - e by omega)
  exact le_trans hord hlow

/-- Helper mod-3 non-divisibility of powers of `2`: `(2 ^ k) % 3 ≠ 0` for all `k : ℕ`. -/
private theorem two_pow_mod_three_dichotomy (k : ℕ) : (2 ^ k) % 3 = 1 ∨ (2 ^ k) % 3 = 2 := by
  induction k with
  | zero => left; rfl
  | succ m ih =>
    rw [pow_succ']
    omega

/-- **Finite Dyadic Chord vs Transfinite Euler-Resolvent Jump on `ℚ` (`catalanChord_vs_vol41Term_conwayBirthday`):**
1. For every `n ≥ 1`, `catalanChordKernel n = C(2n, n) / 16^n` is a **finite-birthday dyadic
   surreal** under `ratConwayBirthday`, satisfying `2n + 2 ≤ ratConwayBirthday (catalanChordKernel n) < ω₀`.
2. Applying the odd Euler-resolvent `(2 θ_X + 1)^{-2}` at `n = 1` (`vol41CatalanTerm 1 = 1 / 36`)
   exits `IsRatDyadic` (`¬ IsRatDyadic (vol41CatalanTerm 1)`) and jumps immediately to transfinite
   birthday `ratConwayBirthday (vol41CatalanTerm 1) = Ordinal.omega0`. -/
theorem catalanChord_vs_vol41Term_conwayBirthday {n : ℕ} (hn : 1 ≤ n) :
    ((2 * n + 2 : ℕ) : Ordinal) ≤ ratConwayBirthday (catalanChordKernel n) ∧
      ratConwayBirthday (catalanChordKernel n) < Ordinal.omega0 ∧
      ¬ IsRatDyadic (vol41CatalanTerm 1) ∧
      ratConwayBirthday (vol41CatalanTerm 1) = Ordinal.omega0 := by
  obtain ⟨e, m, hem, hodd_nat, he_le⟩ := centralBinom_odd_part_exponent_bound hn
  have hodd_int : Odd (m : ℤ) := by
    rcases hodd_nat with ⟨t, rfl⟩
    exact ⟨(t : ℤ), by push_cast; ring⟩
  have hq_eq : catalanChordKernel n * (2 : ℚ) ^ (4 * n - e) = ((m : ℤ) : ℚ) := by
    rw [catalanChordKernel_eq_centralBinom, hem]
    have h16 : (16 : ℚ) ^ n = (2 : ℚ) ^ (4 * n) := by
      have : (16 : ℚ) = (2 : ℚ) ^ 4 := by norm_num
      rw [this, ← pow_mul]
    have hsplit : 4 * n = (4 * n - e) + e := by omega
    have hdenom : (16 : ℚ) ^ n = (2 : ℚ) ^ (4 * n - e) * (2 : ℚ) ^ e := by
      rw [h16, ← pow_add, ← hsplit]
    rw [hdenom]
    have h2e : ((2 : ℚ) ^ e) ≠ 0 := by positivity
    have h2r : ((2 : ℚ) ^ (4 * n - e)) ≠ 0 := by positivity
    push_cast
    rw [div_mul_eq_mul_div, div_eq_iff (mul_ne_zero h2r h2e)]
    ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hlow := ratConwayBirthday_odd_dyadic_succ_le hodd_int hq_eq
    have hord : ((2 * n + 2 : ℕ) : Ordinal) ≤ ((4 * n - e + 1 : ℕ) : Ordinal) := by
      exact_mod_cast (show 2 * n + 2 ≤ 4 * n - e + 1 by omega)
    exact le_trans hord hlow
  · have hd : IsRatDyadic (catalanChordKernel n) := ⟨4 * n - e, (m : ℤ), hq_eq⟩
    rw [ratConwayBirthday_of_dyadic hd]
    exact Ordinal.natCast_lt_omega0 _
  · intro ⟨k, z, hkz⟩
    have hv1 : vol41CatalanTerm 1 = (1 / 36 : ℚ) := by
      rw [vol41CatalanTerm, catalanChordKernel_eq_centralBinom]
      have hcb1 : Nat.centralBinom 1 = 2 := by decide
      rw [hcb1]
      norm_num
    rw [hv1] at hkz
    have h36 : (2 : ℚ) ^ k = 36 * (z : ℚ) := by linarith
    have hint : ((2 ^ k : ℕ) : ℤ) = 36 * z := by
      have hq' : (((2 ^ k : ℕ) : ℤ) : ℚ) = ((36 * z : ℤ) : ℚ) := by
        push_cast
        exact h36
      exact Int.cast_injective hq'
    have hmod3 : ((2 ^ k : ℕ) : ℤ) % 3 = 0 := by omega
    have hmod_nat : (2 ^ k) % 3 = 0 := by omega
    rcases two_pow_mod_three_dichotomy k with h1 | h2 <;> omega
  · apply ratConwayBirthday_of_not_dyadic
    intro ⟨k, z, hkz⟩
    have hv1 : vol41CatalanTerm 1 = (1 / 36 : ℚ) := by
      rw [vol41CatalanTerm, catalanChordKernel_eq_centralBinom]
      have hcb1 : Nat.centralBinom 1 = 2 := by decide
      rw [hcb1]
      norm_num
    rw [hv1] at hkz
    have h36 : (2 : ℚ) ^ k = 36 * (z : ℚ) := by linarith
    have hint : ((2 ^ k : ℕ) : ℤ) = 36 * z := by
      have hq' : (((2 ^ k : ℕ) : ℤ) : ℚ) = ((36 * z : ℤ) : ℚ) := by
        push_cast
        exact h36
      exact Int.cast_injective hq'
    rcases two_pow_mod_three_dichotomy k with h1 | h2 <;> omega

end GenuineDyadicBirthdayAbelCatalan

/-! ## Section 3 — Exact Summand Identification & All-Stage `StagedCut` Separation (`0 Coev`, `0 ℝ`) -/

section StagedCutSeparation

/-- Exact agreement between `#10050`'s `piCatalanTerm` and `#10065`'s `abelPiSummandAtInv16`. -/
theorem piCatalanTerm_eq_abelPiSummandAtInv16 (n : ℕ) :
    piCatalanTerm n = abelPiSummandAtInv16 n := by
  rw [piCatalanTerm, catalanChordKernel_eq_centralBinom, abelPiSummandAtInv16]
  rw [mul_div_assoc', div_div]

/-- Exact agreement between `#10050`'s `vol41CatalanTerm` and `#10065`'s `abelVol41SummandAtInv16`. -/
theorem vol41CatalanTerm_eq_abelVol41SummandAtInv16 (n : ℕ) :
    vol41CatalanTerm n = abelVol41SummandAtInv16 n := by
  rw [vol41CatalanTerm, catalanChordKernel_eq_centralBinom, abelVol41SummandAtInv16]
  rw [mul_div_assoc', div_div]

/-- **All-Stage Constructive `StagedCut` Separation (`vol41CatalanHi_lt_piCatalanLo`):**
Without invoking `Coev` or `ℝ`, every upper bracket of `vol41CatalanStagedCut` (`Vol(4_1)`) lies
strictly below every lower bracket of `piCatalanStagedCut` (`π`) across **all** stages `N, M : ℕ`. -/
theorem vol41CatalanHi_lt_piCatalanLo (N M : ℕ) :
    vol41CatalanHi N < piCatalanLo M := by
  obtain ⟨hpi0, _, _, hvol0, _, _⟩ := catalan_staged_cut_certified_precision
  have hhi : vol41CatalanHi N ≤ vol41CatalanHi 0 := vol41CatalanHi_anti (Nat.zero_le N)
  have hlo : piCatalanLo 0 ≤ piCatalanLo M := piCatalanLo_mono (Nat.zero_le M)
  rw [hvol0] at hhi
  rw [hpi0] at hlo
  linarith

end StagedCutSeparation

/-! ## Section 4 — Surreal `ε^2` Conway-Grade `-2` Stationarity & Curvature of Huygens's Cycloid -/

section SurrealCycloidInfinitesimalCurvature

variable {R : Type*} [CommRing R]

/-- Over any `[CommRing R]`, an infinitesimal bottom-of-bowl arc-length displacement
`δs = C(v₀) * T (-1)` (`v₀ ε`) produces quadratic harmonic potential `(δs)^2 = C(v₀^2) * T (-2)`
lying in `IsLaurentInfinitesimal`, vanishing at linear grade `-1` (equilibrium stationarity), and
carrying exact Conway grade-`(-2)` curvature `v₀^2`. -/
theorem huygens_cycloid_infinitesimal_stationarity_and_curvature (v₀ : R) :
    let δs : LaurentPolynomial R := C v₀ * T (-1)
    IsLaurentInfinitesimal (δs ^ 2) ∧
      laurentCoeff (δs ^ 2) (-1) = 0 ∧
      laurentCoeff (δs ^ 2) (-2) = v₀ ^ 2 := by
  intro δs
  have hsq : δs ^ 2 = C (v₀ ^ 2) * T (-2) := by
    dsimp [δs]
    calc
      (C v₀ * T (-1)) ^ 2 = (C v₀ * C v₀) * (T (-1) * T (-1)) := by ring
      _ = C (v₀ ^ 2) * T ((-1 : ℤ) + (-1)) := by rw [← map_mul, ← sq, ← T_add]
      _ = C (v₀ ^ 2) * T (-2) := by norm_num
  rw [hsq]
  refine ⟨?_, ?_, ?_⟩
  · intro m hm
    rw [laurentCoeff_C_mul_T, if_neg (by omega)]
  · rw [laurentCoeff_C_mul_T, if_neg (by decide)]
  · rw [laurentCoeff_C_mul_T, if_pos rfl]

end SurrealCycloidInfinitesimalCurvature

end QOU.Core.SurrealInfinitesimalTautochroneAndDyadicCuts
