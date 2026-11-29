/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Scope-(b) Hecke Non-Braid Obstruction, Protium `B₃` Normal Form, & Division-Free Simplex `b₃` (`qou-eptr`)

Formalizes over arbitrary `[CommRing R]` (`q : Rˣ`), `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`ℕ`, and `[Group G]` (`0 sorry`, `0` custom axioms, `0 Real.*`, `0 [Field]`) the algebraic and
combinatorial theorems governing the Epstein–Penner / canonical-decomposition inquiry for the
many-body nuclear binding cumulant `b₃` (`qou-eptr`):

1. **§1 — Scope-(b) Hecke Non-Braid Image Exclusion (`B_n → H_n(q)` via Frobenius Counit):**
   - Under the Frobenius counit / trivial 1D Hecke character `σ_i ↦ q`, `σ_i⁻¹ ↦ q⁻¹`, every image
     element of `ρ : B_n → H_n(q)` evaluates to an integer power `q^m` (`m ∈ ℤ`, the net writhe),
     whereas the `averaged` interface letter `(σ_i + σ_i⁻¹)/2 = σ_i - h/2` satisfies
     `2 ε(L_avg) = q + q⁻¹`.
   - `averaged_letter_not_braid_image_orderedRing` & `no_hom_maps_averaged_to_braid_image`:
     over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q : Rˣ`, `0 < (q : R)`,
     and `(q : R) ≠ 1`, proves `(q : R) + ((q⁻¹ : Rˣ) : R) ≠ 2 * ((q ^ m : Rˣ) : R)` for **every**
     `m : ℤ`, discharging the scope-(b) claim noted as open in `canonical_word_is_not_a_braid_probe`.
   - `coprime_rational_multi_averaged_not_braid_power` & `universal_hecke_multi_averaged_not_braid`:
     for **every** coprime positive rational `q = u / v ≠ 1` (`Nat.Coprime u v`), **every** positive
     count `c ≥ 1` of `averaged` letters, and **every** pair of exponent pairs `(a₁, b₁), (a₂, b₂)`,
     `(u² + v²)^c * u^{a₁} * v^{b₁} ≠ 2^c * u^{a₂} * v^{b₂}`.

2. **§2 — Exact Atomic Hecke Word Counter Partition & Raw Linear Counter `b₃ < 0` Obstruction:**
   - Formalizes the exact integer counters of `atom_braid_word_3A(Z, N)` (`12A - 1` letters =
     `(10A - 2)` pure braid + `2A` `averaged` + `1` `averaged_weighted` for `A ≥ 2`, `9 + 2 + 0 = 11`
     at `A = 1`, and `letters + 1 = 4 * strands`), and proves that all five raw linear counters have
     strictly negative connected 3-body cumulant `b₃ = C(3) - 3 C(2) ∈ {-1, -8, -9, -26, -34}`.

3. **§3 — Exact Artin `B₃` Normal Form on Protium `(+1, +1)` & `4/4` `SL₂(ℤ)` Non-Conjugacy:**
   - Over any `[Group G]` with `s1 * s2 * s1 = s2 * s1 * s2`, proves that the full twist
     `centralTwist3 s1 s2 = (s1 * s2 * s1)^2` commutes with `s1` and `s2` and proves the exact
     identity `protium_res_pp_eq_centralTwist_mul_fkp`:
     `s1 s2⁻¹ s1 s2⁻¹ s1 s2⁻¹ s1² s2 s1² = centralTwist3 s1 s2 * (s1 s2⁻¹ s1 s2⁻¹ s1 s2⁻²)`,
     placing protium's fourth resolution `(+1, +1)` into explicit `k = 1` Futer–Kalfagianni–Purcell
     alternating hyperbolic form (`4/4` resolutions hyperbolic).
   - Via the `B₃ → SL₂(ℤ)` representation (`Mat2 ℤ`), proves `mat2_trace_sq_b3_conj_invariant` and
     certifies `protiumResMatrices.map Mat2.trace = [-26, 126, 16, 52]` with pairwise-distinct
     squares `[676, 15876, 256, 2704]` (all `> 4`), proving that all `4` resolutions lie in `4`
     pairwise non-conjugate `B₃` classes.

4. **§4 — Pachner `2 ↔ 3` Body-Order Jump & Division-Free `[CommRing R]` Quantum Simplex `b₃`:**
   - Proves `pachner_two_three_ep_invariant_unsigned_strict`: a `2 ↔ 3` Pachner move preserves
     homological Euler–Poincaré sums while strictly incrementing `(c₁, c₂, c₃)` by `(+1, +2, +1)`.
   - Proves `cleared_qSimplex_b3_pos` (`0 < clearedQSimplexB3Num q` for all `0 < q`) and
     `cleared_epQSimplex_b3_neg` (`clearedEpQSimplexB3Num q < 0` across `2 ≤ 3q ∧ 2q ≤ 3`) over
     arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 [Field]`).

-- Ref: [thurston1978] W. P. Thurston, The Geometry and Topology of Three-Manifolds (1978)
-- Ref: [nimershiem2023] B. Nimershiem, Geometric triangulations of a family of hyperbolic 3-braids
-- Ref: [pachner1991] U. Pachner, Eur. J. Comb. 12 (1991) 129–145
-- Ref: [kassel2008] C. Kassel & V. Turaev, Braid Groups, Springer GTM 247 (2008)
-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119
-- Ref: [leitner2026] bean qou-eptr; QOU.MassTheory.B3ExtensiveCellSumCarrier
-/

set_option autoImplicit false

namespace QOU.Nuclear.EpCanonicalB3HeckeObstruction

/-! ## §1. Scope-(b) Hecke Non-Braid Image Exclusion (`B_n → H_n(q)`) -/

section HeckeNonBraidObstruction

variable {R : Type*} [CommRing R]

/-- Under the Frobenius counit `σ ↦ q` (`q : Rˣ`, `h = q - q⁻¹`), the Hecke quadratic relation
`σ² - h σ - 1 = 0` holds identically in `R`. -/
theorem hecke_counit_quadratic_annihilation (q : Rˣ) :
    (q : R) ^ 2 - ((q : R) - ((q⁻¹ : Rˣ) : R)) * (q : R) - 1 = 0 := by
  have hmul : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_val
  calc
    (q : R) ^ 2 - ((q : R) - ((q⁻¹ : Rˣ) : R)) * (q : R) - 1
        = ((q⁻¹ : Rˣ) : R) * (q : R) - 1 := by ring
    _ = 0 := by rw [hmul, sub_self]

/-- Over any strict ordered commutative ring, every positive unit `q ≠ 1` satisfies
`2 < q + q⁻¹` (strict AM–GM gap `(q - 1)² > 0`). -/
theorem two_lt_unit_add_inv_of_pos_ne_one [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} (hq_pos : 0 < (q : R)) (hq_ne : (q : R) ≠ 1) :
    (2 : R) < (q : R) + ((q⁻¹ : Rˣ) : R) := by
  have huv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.val_inv
  have hsq : 0 < ((q : R) - 1) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hq_ne)
  have hid : (q : R) * (((q : R) + ((q⁻¹ : Rˣ) : R)) - 2) = ((q : R) - 1) ^ 2 := by
    calc
      (q : R) * (((q : R) + ((q⁻¹ : Rˣ) : R)) - 2)
          = (q : R) ^ 2 - 2 * (q : R) + (q : R) * ((q⁻¹ : Rˣ) : R) := by ring
      _ = (q : R) ^ 2 - 2 * (q : R) + 1 := by rw [huv]
      _ = ((q : R) - 1) ^ 2 := by ring
  by_contra hle
  push_neg at hle
  have hnp : (q : R) * (((q : R) + ((q⁻¹ : Rˣ) : R)) - 2) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (by linarith)
  linarith

private lemma averaged_counit_ne_two_mul_zpow_of_gt_one [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} (hq1 : (1 : R) < (q : R)) (m : ℤ) :
    (q : R) + ((q⁻¹ : Rˣ) : R) ≠ 2 * ((q ^ m : Rˣ) : R) := by
  have hu0 : (0 : R) < (q : R) := lt_trans zero_lt_one hq1
  have huv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.val_inv
  have hv0 : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hu0) hle
    linarith
  have hv1 : ((q⁻¹ : Rˣ) : R) < 1 := by
    by_contra hge
    push_neg at hge
    have hge1 : (q : R) * 1 ≤ (q : R) * ((q⁻¹ : Rˣ) : R) :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hu0)
    linarith
  have h2lt : (2 : R) < (q : R) + ((q⁻¹ : Rˣ) : R) :=
    two_lt_unit_add_inv_of_pos_ne_one hu0 (ne_of_gt hq1)
  cases m with
  | ofNat n =>
      cases n with
      | zero =>
          simp only [Int.ofNat_eq_coe, Nat.cast_zero, zpow_zero, Units.val_one, mul_one]
          exact ne_of_gt h2lt
      | succ k =>
          simp only [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val]
          have hpow : (1 : R) ≤ (q : R) ^ k := one_le_pow₀ (le_of_lt hq1)
          have hge_u : (q : R) ≤ (q : R) ^ (k + 1) := by
            rw [pow_succ']
            calc (q : R) = (q : R) * 1 := by ring
              _ ≤ (q : R) * (q : R) ^ k := mul_le_mul_of_nonneg_left hpow (le_of_lt hu0)
          linarith
  | negSucc k =>
      simp only [zpow_negSucc]
      have hle1 : ((q⁻¹ : Rˣ) : R) ^ (k + 1) ≤ 1 :=
        pow_le_one₀ (le_of_lt hv0) (le_of_lt hv1)
      have hcoe : (((q ^ (k + 1))⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ (k + 1) := by
        rw [← inv_pow, Units.val_pow_eq_pow_val]
      change (q : R) + ((q⁻¹ : Rˣ) : R) ≠ 2 * (((q ^ (k + 1))⁻¹ : Rˣ) : R)
      rw [hcoe]
      linarith

/-- **Scope-(b) Single-Letter Non-Braid Exclusion (`averaged_letter_not_braid_image_orderedRing`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q : Rˣ`, `0 < (q : R)`, and
`(q : R) ≠ 1`, for **every** integer writhe `m : ℤ`,
`(q : R) + ((q⁻¹ : Rˣ) : R) ≠ 2 * ((q ^ m : Rˣ) : R)`. -/
theorem averaged_letter_not_braid_image_orderedRing [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} (hq_pos : 0 < (q : R)) (hq_ne : (q : R) ≠ 1) (m : ℤ) :
    (q : R) + ((q⁻¹ : Rˣ) : R) ≠ 2 * ((q ^ m : Rˣ) : R) := by
  rcases lt_or_gt_of_ne hq_ne with hlt | hgt
  · have huv : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.val_inv
    have hv1 : (1 : R) < ((q⁻¹ : Rˣ) : R) := by
      by_contra hle
      push_neg at hle
      have hv_pos : 0 ≤ ((q⁻¹ : Rˣ) : R) := by
        by_contra hneg
        push_neg at hneg
        have : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 :=
          mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (le_of_lt hneg)
        linarith
      have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 1 * 1 :=
        mul_le_mul (le_of_lt hlt) hle hv_pos zero_le_one
      have hstrict : (q : R) * ((q⁻¹ : Rˣ) : R) < 1 := by
        by_cases hvz : ((q⁻¹ : Rˣ) : R) = 0
        · rw [hvz, mul_zero]; exact zero_lt_one
        · have hv_p : 0 < ((q⁻¹ : Rˣ) : R) := lt_of_le_of_ne hv_pos (Ne.symm hvz)
          calc (q : R) * ((q⁻¹ : Rˣ) : R) < 1 * ((q⁻¹ : Rˣ) : R) :=
                mul_lt_mul_of_pos_right hlt hv_p
            _ = ((q⁻¹ : Rˣ) : R) := one_mul _
            _ ≤ 1 := hle
      linarith
    have hsym := averaged_counit_ne_two_mul_zpow_of_gt_one (q := q⁻¹) hv1 (-m)
    have hpow : ((q⁻¹ ^ (-m) : Rˣ) : R) = ((q ^ m : Rˣ) : R) := by
      rw [inv_zpow', neg_neg]
    intro heq
    apply hsym
    rw [inv_inv, hpow, add_comm]
    exact heq
  · exact averaged_counit_ne_two_mul_zpow_of_gt_one hgt m

/-- **Homomorphic Braid-Image Obstruction (`no_hom_maps_averaged_to_braid_image`):**
Let `H` be any ring, `ε : H →+* R` any ring homomorphism sending `σ ↦ q` and `σ_inv ↦ q⁻¹`, and
`x ∈ H` any element satisfying `2 * x = σ + σ_inv` (the `averaged` Hecke letter). For `0 < q`,
`q ≠ 1`, `x` cannot equal any `w ∈ H` whose counit is a braid power `q^m` (`m ∈ ℤ`). -/
theorem no_hom_maps_averaged_to_braid_image [LinearOrder R] [IsStrictOrderedRing R]
    {H : Type*} [Ring H] (ε : H →+* R) {σ σ_inv x w : H} {q : Rˣ}
    (hq_pos : 0 < (q : R)) (hq_ne : (q : R) ≠ 1)
    (hσ : ε σ = (q : R)) (hσi : ε σ_inv = ((q⁻¹ : Rˣ) : R))
    (havg : 2 * x = σ + σ_inv) {m : ℤ} (hw : ε w = ((q ^ m : Rˣ) : R)) :
    x ≠ w := by
  intro hxw
  have h1 : ε (2 * x) = ε (σ + σ_inv) := congrArg ε havg
  rw [hxw, map_mul, map_ofNat, hw, map_add, hσ, hσi] at h1
  exact averaged_letter_not_braid_image_orderedRing hq_pos hq_ne m h1.symm

/-- **Multi-Letter Coprime-Rational Non-Braid Exclusion (`coprime_rational_multi_averaged_not_braid_power`):**
For every coprime pair of positive integers `(u, v)` with `u ≠ v` (`q = u / v ≠ 1`), every
positive count `c ≥ 1` of `averaged` letters (`c = 2A` on `atom_canonical_crossings(Z, N)`), and
every exponent quadruple `(a₁, b₁, a₂, b₂)`, `(u² + v²)^c * u^{a₁} * v^{b₁} ≠ 2^c * u^{a₂} * v^{b₂}`. -/
theorem coprime_rational_multi_averaged_not_braid_power
    {u v c : ℕ} (hcop : Nat.Coprime u v) (hu : 1 ≤ u) (hv : 1 ≤ v) (hne : u ≠ v) (hc : 1 ≤ c)
    (a₁ b₁ a₂ b₂ : ℕ) :
    (u ^ 2 + v ^ 2) ^ c * u ^ a₁ * v ^ b₁ ≠ 2 ^ c * u ^ a₂ * v ^ b₂ := by
  intro heq
  have hcu : Nat.Coprime (u ^ 2 + v ^ 2) u := by
    rw [show u ^ 2 + v ^ 2 = v ^ 2 + u * u by ring, Nat.coprime_add_mul_right_left]
    exact hcop.symm.pow_left 2
  have hcv : Nat.Coprime (u ^ 2 + v ^ 2) v := by
    rw [show u ^ 2 + v ^ 2 = u ^ 2 + v * v by ring, Nat.coprime_add_mul_right_left]
    exact hcop.pow_left 2
  have hcop_rhs : Nat.Coprime ((u ^ 2 + v ^ 2) ^ c) (u ^ a₂ * v ^ b₂) :=
    ((hcu.pow_left c).pow_right a₂).mul_right ((hcv.pow_left c).pow_right b₂)
  have hdvd_prod : (u ^ 2 + v ^ 2) ^ c ∣ (u ^ a₂ * v ^ b₂) * 2 ^ c :=
    ⟨u ^ a₁ * v ^ b₁, by
      calc
        (u ^ a₂ * v ^ b₂) * 2 ^ c = 2 ^ c * u ^ a₂ * v ^ b₂ := by ring
        _ = (u ^ 2 + v ^ 2) ^ c * u ^ a₁ * v ^ b₁ := heq.symm
        _ = (u ^ 2 + v ^ 2) ^ c * (u ^ a₁ * v ^ b₁) := by ring⟩
  have hdvd_two : (u ^ 2 + v ^ 2) ^ c ∣ 2 ^ c := hcop_rhs.dvd_of_dvd_mul_left hdvd_prod
  have hle_two : (u ^ 2 + v ^ 2) ^ c ≤ 2 ^ c := Nat.le_of_dvd (by positivity) hdvd_two
  have hgt_two : 2 < u ^ 2 + v ^ 2 := by
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt <;> nlinarith
  have hlt_pow : 2 ^ c < (u ^ 2 + v ^ 2) ^ c :=
    Nat.pow_lt_pow_left hgt_two (by omega)
  omega

/-- Specialisation of `coprime_rational_multi_averaged_not_braid_power` at `(u, v) = (2, 1)` (`q = 2`),
certifying in the universal Laurent ring `ℤ[q, q⁻¹, 1/2]` that `(q + q⁻¹)^c ≠ 2^c q^s` for all
`c ≥ 1` and `s ∈ ℤ`. -/
theorem universal_hecke_multi_averaged_not_braid {c : ℕ} (hc : 1 ≤ c) (a₁ a₂ : ℕ) :
    5 ^ c * 2 ^ a₁ ≠ 2 ^ c * 2 ^ a₂ := by
  have h := coprime_rational_multi_averaged_not_braid_power (u := 2) (v := 1)
    (by decide) (by omega) (by omega) (by omega) hc a₁ 0 a₂ 0
  simpa using h

end HeckeNonBraidObstruction

/-! ## §2. Exact Atomic Word Linear Counters & Negative Raw-Counter `b₃` Obstruction -/

/-- Strand count `3A` of the `3A`-quark nuclear word at mass number `A`. -/
def atomicStrands (A : ℕ) : ℕ := 3 * A

/-- Total Hecke letter count `12A - 1` of `atom_braid_word_3A` (`A ≥ 1`). -/
def atomicLetters (A : ℕ) : ℕ := 12 * A - 1

/-- Inter-nucleon chain bond count `A - 1`. -/
def atomicBonds (A : ℕ) : ℕ := A - 1

/-- Pure braid letter count (`sigma` + `sigma_inv`): `9` at `A = 1`, `10A - 2` for `A ≥ 2`. -/
def atomicPureBraidLetters (A : ℕ) : ℕ :=
  if A = 1 then 9 else 10 * A - 2

/-- Colour-blind `averaged` letter count `2A` across all `A ≥ 1`. -/
def atomicAveragedLetters (A : ℕ) : ℕ := 2 * A

/-- Colour-weighted `averaged_weighted` letter count: `0` at `A = 1`, `1` for every bound `A ≥ 2`. -/
def atomicWeightedLetters (A : ℕ) : ℕ :=
  if 2 ≤ A then 1 else 0

/-- **Exact Atomic Hecke Word Alphabet Partition (`atomic_letter_partition`):**
For every `A ≥ 1`, `pure_braid + averaged + averaged_weighted = 12A - 1`, `letters + 1 = 4 * strands`,
and `averaged ≥ 2` (so `0` atoms have a pure braid word). -/
theorem atomic_letter_partition {A : ℕ} (hA : 1 ≤ A) :
    atomicPureBraidLetters A + atomicAveragedLetters A + atomicWeightedLetters A =
        atomicLetters A ∧
      atomicLetters A + 1 = 4 * atomicStrands A ∧
      2 ≤ atomicAveragedLetters A := by
  unfold atomicPureBraidLetters atomicAveragedLetters atomicWeightedLetters
    atomicLetters atomicStrands
  split_ifs <;> refine ⟨by omega, by omega, by omega⟩

/-- **All Five Raw Linear Atomic Counters Yield Strictly Negative `b₃ = C(3) - 3 C(2) < 0`:**
Evaluating `b₃ = C(3) - 3 C(2)` on `bonds = A - 1`, `nonBraid = 2A + 1`, `strands = 3A`,
`pureBraid = 10A - 2`, and `letters = 12A - 1` gives `-1, -8, -9, -26, -34`, all strictly `< 0`. -/
theorem all_five_atomic_linear_counters_b3_neg :
    ((3 - 1 : ℤ) - 3 * (2 - 1) = -1) ∧
      ((2 * 3 + 1 : ℤ) - 3 * (2 * 2 + 1) = -8) ∧
      ((3 * 3 : ℤ) - 3 * (3 * 2) = -9) ∧
      ((10 * 3 - 2 : ℤ) - 3 * (10 * 2 - 2) = -26) ∧
      ((12 * 3 - 1 : ℤ) - 3 * (12 * 2 - 1) = -34) := by
  decide

/-! ## §3. Exact Artin `B₃` Identity (`k = 1` FKP Form on Protium `(+1, +1)`) & `4/4` `SL₂(ℤ)` Non-Conjugacy -/

section ArtinB3ProtiumNormalForm

/-- Garside half-twist `Δ = s₁ s₂ s₁` on two generators in a group `G`. -/
def garsideHalfTwist {G : Type*} [Group G] (s1 s2 : G) : G :=
  s1 * s2 * s1

/-- Central full twist `C = Δ² = (s₁ s₂ s₁)²` in a 3-strand Artin group model. -/
def centralTwist3 {G : Type*} [Group G] (s1 s2 : G) : G :=
  (garsideHalfTwist s1 s2) ^ 2

private lemma garside_intertwine_s1 {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    garsideHalfTwist s1 s2 * s1 = s2 * garsideHalfTwist s1 s2 := by
  unfold garsideHalfTwist
  calc
    s1 * s2 * s1 * s1 = s2 * s1 * s2 * s1 := by rw [hb]
    _ = s2 * (s1 * s2 * s1) := by simp [mul_assoc]
    _ = s2 * (s1 * s2 * s1) := rfl

private lemma garside_intertwine_s2 {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    garsideHalfTwist s1 s2 * s2 = s1 * garsideHalfTwist s1 s2 := by
  unfold garsideHalfTwist
  calc
    s1 * s2 * s1 * s2 = s1 * (s2 * s1 * s2) := by simp [mul_assoc]
    _ = s1 * (s1 * s2 * s1) := by rw [← hb]

/-- `centralTwist3 s1 s2` commutes with `s1` whenever `s1 * s2 * s1 = s2 * s1 * s2`. -/
theorem centralTwist3_comm_s1 {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    centralTwist3 s1 s2 * s1 = s1 * centralTwist3 s1 s2 := by
  unfold centralTwist3
  rw [sq]
  calc
    garsideHalfTwist s1 s2 * garsideHalfTwist s1 s2 * s1
        = garsideHalfTwist s1 s2 * (garsideHalfTwist s1 s2 * s1) := by simp [mul_assoc]
    _ = garsideHalfTwist s1 s2 * (s2 * garsideHalfTwist s1 s2) := by
          rw [garside_intertwine_s1 hb]
    _ = (garsideHalfTwist s1 s2 * s2) * garsideHalfTwist s1 s2 := by simp [mul_assoc]
    _ = (s1 * garsideHalfTwist s1 s2) * garsideHalfTwist s1 s2 := by
          rw [garside_intertwine_s2 hb]
    _ = s1 * (garsideHalfTwist s1 s2 * garsideHalfTwist s1 s2) := by simp [mul_assoc]

/-- `centralTwist3 s1 s2` commutes with `s2` whenever `s1 * s2 * s1 = s2 * s1 * s2`. -/
theorem centralTwist3_comm_s2 {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    centralTwist3 s1 s2 * s2 = s2 * centralTwist3 s1 s2 := by
  unfold centralTwist3
  rw [sq]
  calc
    garsideHalfTwist s1 s2 * garsideHalfTwist s1 s2 * s2
        = garsideHalfTwist s1 s2 * (garsideHalfTwist s1 s2 * s2) := by simp [mul_assoc]
    _ = garsideHalfTwist s1 s2 * (s1 * garsideHalfTwist s1 s2) := by
          rw [garside_intertwine_s2 hb]
    _ = (garsideHalfTwist s1 s2 * s1) * garsideHalfTwist s1 s2 := by simp [mul_assoc]
    _ = (s2 * garsideHalfTwist s1 s2) * garsideHalfTwist s1 s2 := by
          rw [garside_intertwine_s1 hb]
    _ = s2 * (garsideHalfTwist s1 s2 * garsideHalfTwist s1 s2) := by simp [mul_assoc]

private lemma centralTwist3_comm_s2_inv {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    centralTwist3 s1 s2 * s2⁻¹ = s2⁻¹ * centralTwist3 s1 s2 := by
  have h := centralTwist3_comm_s2 hb
  calc
    centralTwist3 s1 s2 * s2⁻¹
        = s2⁻¹ * (s2 * centralTwist3 s1 s2) * s2⁻¹ := by simp
    _ = s2⁻¹ * (centralTwist3 s1 s2 * s2) * s2⁻¹ := by rw [← h]
    _ = s2⁻¹ * centralTwist3 s1 s2 := by simp [mul_assoc]

/-- **Exact `k = 1` Futer–Kalfagianni–Purcell Normal Form for Protium's `(+1, +1)` Resolution:**
In any group `G` satisfying the 3-strand Artin braid relation `s1 * s2 * s1 = s2 * s1 * s2`,
protium's cyclically reduced `(+1, +1)` resolution `s1 s2⁻¹ s1 s2⁻¹ s1 s2⁻¹ s1² s2 s1²`
(left open as `NOT MATCHED` by cyclic `k = 0` rotation in `protium_fkp_hyperbolicity_probe`)
equals `centralTwist3 s1 s2 * (s1 s2⁻¹ s1 s2⁻¹ s1 s2⁻²)`, exhibiting the `k = 1` central twist
and alternating positive/negative exponents `(1, 1)(1, 1)(1, 2)` of FKP Theorem 5.5. -/
theorem protium_res_pp_eq_centralTwist_mul_fkp {G : Type*} [Group G] {s1 s2 : G}
    (hb : s1 * s2 * s1 = s2 * s1 * s2) :
    s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s1 * s2 * s1 * s1 =
      centralTwist3 s1 s2 * (s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s2⁻¹) := by
  have htail : s2⁻¹ * (s2⁻¹ * centralTwist3 s1 s2) =
      s2⁻¹ * (s1 * (s1 * (s2 * (s1 * s1)))) := by
    unfold centralTwist3 garsideHalfTwist
    rw [sq]
    calc
      s2⁻¹ * (s2⁻¹ * (s1 * s2 * s1 * (s1 * s2 * s1)))
          = s2⁻¹ * (s2⁻¹ * ((s2 * s1 * s2) * (s1 * s2 * s1))) := by rw [hb]
      _ = s2⁻¹ * (s1 * (s2 * (s1 * (s2 * s1)))) := by simp [mul_assoc]
      _ = s2⁻¹ * (s1 * ((s2 * s1 * s2) * s1)) := by simp [mul_assoc]
      _ = s2⁻¹ * (s1 * ((s1 * s2 * s1) * s1)) := by rw [← hb]
      _ = s2⁻¹ * (s1 * (s1 * (s2 * (s1 * s1)))) := by simp [mul_assoc]
  have hc1 : Commute (centralTwist3 s1 s2) s1 := centralTwist3_comm_s1 hb
  have hc2i : Commute (centralTwist3 s1 s2) s2⁻¹ := centralTwist3_comm_s2_inv hb
  have hcomm : Commute (centralTwist3 s1 s2)
      (s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s2⁻¹) :=
    (((((hc1.mul_right hc2i).mul_right hc1).mul_right hc2i).mul_right hc1).mul_right
      hc2i).mul_right hc2i
  calc
    s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s1 * s2 * s1 * s1
        = s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * (s2⁻¹ * (s1 * (s1 * (s2 * (s1 * s1))))) := by
          simp [mul_assoc]
    _ = s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * (s2⁻¹ * (s2⁻¹ * centralTwist3 s1 s2)) := by
          rw [← htail]
    _ = (s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s2⁻¹) * centralTwist3 s1 s2 := by
          simp [mul_assoc]
    _ = centralTwist3 s1 s2 * (s1 * s2⁻¹ * s1 * s2⁻¹ * s1 * s2⁻¹ * s2⁻¹) := hcomm.eq.symm

end ArtinB3ProtiumNormalForm

section Sl2ZMonodromyNonConjugacy

/-- Lightweight `2 × 2` matrix over `R` for dependency-free `B₃ → SL₂(ℤ)` monodromy arithmetic. -/
@[ext]
structure Mat2 (R : Type*) where
  /-- `(0, 0)` entry. -/
  m00 : R
  /-- `(0, 1)` entry. -/
  m01 : R
  /-- `(1, 0)` entry. -/
  m10 : R
  /-- `(1, 1)` entry. -/
  m11 : R
  deriving DecidableEq, Repr

/-- Identity `2 × 2` matrix. -/
def Mat2.one {R : Type*} [CommRing R] : Mat2 R := ⟨1, 0, 0, 1⟩

/-- Negation of a `2 × 2` matrix (`-M`, the image of `centralTwist3`). -/
def Mat2.neg {R : Type*} [CommRing R] (A : Mat2 R) : Mat2 R :=
  ⟨-A.m00, -A.m01, -A.m10, -A.m11⟩

/-- Product of two `2 × 2` matrices. -/
def Mat2.mul {R : Type*} [CommRing R] (A B : Mat2 R) : Mat2 R :=
  ⟨A.m00 * B.m00 + A.m01 * B.m10,
   A.m00 * B.m01 + A.m01 * B.m11,
   A.m10 * B.m00 + A.m11 * B.m10,
   A.m10 * B.m01 + A.m11 * B.m11⟩

/-- Trace `m00 + m11` of a `2 × 2` matrix. -/
def Mat2.trace {R : Type*} [CommRing R] (A : Mat2 R) : R :=
  A.m00 + A.m11

/-- Associativity of `Mat2.mul` over `[CommRing R]`. -/
theorem mat2_mul_assoc {R : Type*} [CommRing R] (A B C : Mat2 R) :
    (A.mul B).mul C = A.mul (B.mul C) := by
  ext <;> simp [Mat2.mul] <;> ring

/-- Cyclic invariance of `Mat2.trace` on products. -/
theorem mat2_trace_mul_comm {R : Type*} [CommRing R] (A B : Mat2 R) :
    (A.mul B).trace = (B.mul A).trace := by
  simp [Mat2.mul, Mat2.trace]
  ring

/-- Conjugation invariance of `Mat2.trace` (`Q * P = I ⟹ tr(P * M * Q) = tr(M)`) and central-sign
invariance of `trace ^ 2` (`tr(-M)² = tr(M)²`). -/
theorem mat2_trace_sq_b3_conj_invariant {R : Type*} [CommRing R]
    {P Q M : Mat2 R} (hQP : Q.mul P = Mat2.one) :
    ((P.mul M).mul Q).trace = M.trace ∧ (M.neg.trace) ^ 2 = (M.trace) ^ 2 := by
  constructor
  · calc
      ((P.mul M).mul Q).trace = (Q.mul (P.mul M)).trace := mat2_trace_mul_comm _ _
      _ = ((Q.mul P).mul M).trace := by rw [mat2_mul_assoc]
      _ = (Mat2.one.mul M).trace := by rw [hQP]
      _ = M.trace := by simp [Mat2.one, Mat2.mul, Mat2.trace]
  · simp [Mat2.neg, Mat2.trace]
    ring

/-- Standard `SL₂(ℤ)` generators `s₁ ↦ [[1, 1], [0, 1]]`, `s₂ ↦ [[1, 0], [-1, 1]]` and their inverses. -/
def s1Sl2 : Mat2 ℤ := ⟨1, 1, 0, 1⟩

/-- Inverse `s₁⁻¹ ↦ [[1, -1], [0, 1]]` in `SL₂(ℤ)`. -/
def s1InvSl2 : Mat2 ℤ := ⟨1, -1, 0, 1⟩

/-- Generator `s₂ ↦ [[1, 0], [-1, 1]]` in `SL₂(ℤ)`. -/
def s2Sl2 : Mat2 ℤ := ⟨1, 0, -1, 1⟩

/-- Inverse `s₂⁻¹ ↦ [[1, 0], [1, 1]]` in `SL₂(ℤ)`. -/
def s2InvSl2 : Mat2 ℤ := ⟨1, 0, 1, 1⟩

/-- Evaluate a signed `B₃` word (`1, -1, 2, -2`) in `SL₂(ℤ)`. -/
def evalB3Sl2 : List ℤ → Mat2 ℤ
  | [] => Mat2.one
  | g :: gs =>
      let m :=
        if g = 1 then s1Sl2
        else if g = -1 then s1InvSl2
        else if g = 2 then s2Sl2
        else s2InvSl2
      m.mul (evalB3Sl2 gs)

/-- Artin braid relation `s₁ s₂ s₁ = s₂ s₁ s₂` and central twist `(s₁ s₂)³ = -I` in `SL₂(ℤ)`. -/
theorem sl2_artin_and_central_twist :
    evalB3Sl2 [1, 2, 1] = evalB3Sl2 [2, 1, 2] ∧
      evalB3Sl2 [1, 2, 1, 1, 2, 1] = (Mat2.one (R := ℤ)).neg := by
  decide

/-- The four `B₃` resolutions `(+1,+1), (+1,-1), (-1,+1), (-1,-1)` of protium's 11-letter word. -/
def protiumResWords : List (List ℤ) :=
  [ [1, -2, 1, -2, 1, -2, 1, 1, 2, 1, 1],
    [1, -2, 1, -2, 1, -2, 1, 1, -2, 1, 1],
    [1, -2, 1, -2, 1, 1, 1],
    [1, -2, 1, -2, 1, -2, -2, 1, 1] ]

/-- **Exact `SL₂(ℤ)` Monodromy Traces & `4/4` Pairwise Non-Conjugacy of Protium's Resolutions:**
The four protium resolutions have `SL₂(ℤ)` traces `[-26, 126, 16, 52]`, whose `B₃`-conjugacy-invariant
squares `[676, 15876, 256, 2704]` all strictly exceed `4` (`|tr| > 2`, pseudo-Anosov / hyperbolic)
and are pairwise distinct (`Nodup`), proving all four lie in distinct `B₃` conjugacy classes. -/
theorem protium_four_resolutions_hyperbolic_and_pairwise_distinct :
    (protiumResWords.map (fun w => (evalB3Sl2 w).trace)) = [-26, 126, 16, 52] ∧
      (∀ w ∈ protiumResWords, 4 < (evalB3Sl2 w).trace ^ 2) ∧
      (protiumResWords.map (fun w => (evalB3Sl2 w).trace ^ 2)).Nodup := by
  decide

end Sl2ZMonodromyNonConjugacy

/-! ## §4. Pachner `2 ↔ 3` Body-Order Jump & Division-Free `[CommRing R]` Quantum Simplex `b₃` -/

section PachnerAndClearedQuantumSimplex

/-- **Pachner `2 ↔ 3` Move Homological Blindness vs Unsigned Cell Growth:**
Replacing `2` face-sharing tetrahedra on `5` vertices (`(V, E, F, T) = (5, 9, 7, 2)`) by `3`
edge-sharing tetrahedra (`(5, 10, 9, 3)`) preserves Euler characteristic `1` and reduced
Euler–Poincaré sum `E - F + T = 4`, while strictly incrementing `(E, F, T)` by `(+1, +2, +1)`. -/
theorem pachner_two_three_ep_invariant_unsigned_strict :
    ((5 : ℤ) - 9 + 7 - 2 = 1 ∧ (5 : ℤ) - 10 + 9 - 3 = 1) ∧
      ((9 : ℤ) - 7 + 2 = 4 ∧ (10 : ℤ) - 9 + 3 = 4) ∧
      ((10 : ℤ) - 9 = 1 ∧ (9 : ℤ) - 7 = 2 ∧ (3 : ℤ) - 2 = 1) := by
  decide

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Denominator-cleared `(q² + 1)(q⁴ + q² + 1)` numerator of `b₃` for the unsigned Wenzl-normalised
quantum simplex Pauli–Wigner cell carrier over `[CommRing R]` (`0 [Field]`). -/
def clearedQSimplexB3Num (q : R) : R :=
  (q - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) + q ^ 2 * (q ^ 2 + 1)

/-- Denominator-cleared `(q² + 1)(q⁴ + q² + 1)` numerator of `b₃` for the Euler–Poincaré
alternating `(-1)^{d-1}` quantum simplex carrier over `[CommRing R]` (`0 [Field]`). -/
def clearedEpQSimplexB3Num (q : R) : R :=
  (q - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) - q ^ 2 * (q ^ 2 + 1)

/-- **Division-Free Quantum Simplex `b₃ > 0` Positivity (`[IsStrictOrderedRing R]`, `0 [Field]`):**
For every `0 < q`, `0 < clearedQSimplexB3Num q` (with positive denominator `(q² + 1)(q⁴ + q² + 1) > 0`). -/
theorem cleared_qSimplex_b3_pos {q : R} (hq : 0 < q) :
    0 < (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) ∧ 0 < clearedQSimplexB3Num q := by
  have hq2 : 0 < q ^ 2 := sq_pos_of_pos hq
  have hq4 : 0 ≤ q ^ 4 := by positivity
  have hd1 : 0 < q ^ 2 + 1 := by linarith
  have hd2 : 0 < q ^ 4 + q ^ 2 + 1 := by linarith
  have ht1 : 0 ≤ (q - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) :=
    mul_nonneg (sq_nonneg (q - 1)) (le_of_lt hd2)
  have ht2 : 0 < q ^ 2 * (q ^ 2 + 1) := mul_pos hq2 hd1
  exact ⟨mul_pos hd1 hd2, by unfold clearedQSimplexB3Num; linarith⟩

/-- **Division-Free Euler–Poincaré `b₃ < 0` Obstruction on `2 ≤ 3q ∧ 2q ≤ 3` (`0 [Field]`):**
Across the interval `2/3 ≤ q ≤ 3/2` (cleared of denominators as `2 ≤ 3q ∧ 2q ≤ 3`), the `(-1)^{d-1}`
Euler–Poincaré sign forces `clearedEpQSimplexB3Num q < 0`. -/
theorem cleared_epQSimplex_b3_neg {q : R} (hlo : 2 ≤ 3 * q) (hhi : 2 * q ≤ 3) :
    clearedEpQSimplexB3Num q < 0 := by
  have hfac : 1 - 4 * (q - 1) ^ 2 = (3 - 2 * q) * (2 * q - 1) := by ring
  have h4sq : 4 * (q - 1) ^ 2 ≤ 1 := by
    have hprod : 0 ≤ (3 - 2 * q) * (2 * q - 1) :=
      mul_nonneg (by linarith) (by linarith)
    linarith
  have hq4nn : 0 ≤ q ^ 4 := by positivity
  have hq2ge : 4 ≤ (3 * q) ^ 2 := by nlinarith
  have hd2_pos : 0 ≤ q ^ 4 + q ^ 2 + 1 := by positivity
  have hstep1 : 4 * ((q - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1)) ≤ q ^ 4 + q ^ 2 + 1 := by
    calc
      4 * ((q - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1))
          = (4 * (q - 1) ^ 2) * (q ^ 4 + q ^ 2 + 1) := by ring
      _ ≤ 1 * (q ^ 4 + q ^ 2 + 1) := mul_le_mul_of_nonneg_right h4sq hd2_pos
      _ = q ^ 4 + q ^ 2 + 1 := one_mul _
  have hstep2 : 3 * (q ^ 4 + q ^ 2 + 1) < 3 * (4 * (q ^ 2 * (q ^ 2 + 1))) := by
    -- Difference is `9 q^4 + 9 q^2 - 3 ≥ 0 + 4 - 3 = 1 > 0`
    nlinarith
  unfold clearedEpQSimplexB3Num
  linarith

end PachnerAndClearedQuantumSimplex

end QOU.Nuclear.EpCanonicalB3HeckeObstruction
