/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.IsobaricBetaWritheCoulombStep
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Nucleus-Block Flavour Rank-1 Ledger (`A ≥ 2`), Isobaric `β⁻` Step, and Mirror Isolation (`qou-tcl4`)

Drains gap **G4** (`qou-tcl4`, parent `qou-tcl0`) of the nuclear term-completeness programme over
an arbitrary commutative ring `R` (`[CommRing R]`, `0 sorry`, `0` custom axioms, `0 [Field]`,
`0 Real.*`), paralleling `QOU.Nuclear.CoulombRingLedger` (`qou-tcl3`) and extending
`QOU.Nuclear.IsobaricBetaWritheCoulombStep`:

1. **§1 — Term-Completeness Gap G4 on `3A`-Strand Two-Row Blocks (`[CommRing R]`):**
   - Self-contained `[CommRing R]` formulation of the `(Channel, block, rank)` index set at strand
     count `n = 3A` (matching `QOU.Nuclear.TermCompleteness.index` without pulling in `[Field]`
     imports), proving:
     - `flavour_rank_one_mem_index`: on every mass number `A ≥ 1` and every non-singlet two-row
       block `(3A - k, k)` (`k < 3A / 2`, i.e. `2T = 3A - 2k ≥ 1`), the rank-1 flavour entry
       `(.flavour, k, 1)` lies in the complete index set;
     - `flavour_rank_one_not_mem_singlet`: on an isospin-singlet block (`2T = 0`, `3A = 2k`),
       Wigner–Eckart rank selection (`r ≤ 2T`) excludes `(.flavour, k, 1)`;
     - `flavour_rank_one_missing_from_braid_em`: any formula carrying only `.braid` (`r = 0`) and
       `.em` (`r ≤ 2`) plus rank-0 isoscalar terms misses `(.flavour, k, 1)` on every `T ≥ 1/2`
       block at `A ≥ 2`, and adjoining the `.flavour` channel completes the ledger.

2. **§2 — Multiplicative Ring-Mass Ledger & Cleared `8×` IMME Reading Over `[CommRing R]`:**
   - Defines `AddReading M R` (`ρ(1) = 0`, `ρ(x y) = ρ x + ρ y` from a `[CommGroup M]` into an
     `[AddCommGroup R]`), proving `reading_pow` (`n : ℕ`) and `reading_zpow` (`d : ℤ`).
   - Models the ring-valued nuclear mass on a `(A, T)` multiplet:
     `ringMassBraidFlavourEM ms δf μ Z N := ms * δf ^ ((N : ℤ) - (Z : ℤ)) * μ ^ (Z.choose 2)`,
     with rank-0 braid mass `ms`, 1-body flavour factor `δf` per neutron-minus-proton excess
     `N - Z = -2 T_z`, and 2-body proton-pair EM factor `μ`.
   - Proves `eight_mul_protonPairs_imme_int`: over `ℤ` (and hence over **any** `[CommRing R]`
     without `1/2` or `1/8` denominators!),
     `8 * C(Z, 2) = A(A - 2) + 2(A - 1)(Z - N) + (Z - N)²` (`A = Z + N`).
   - Proves `eight_mul_reading_ledger`: multiplying any additive reading `ρ` by `8` decomposes
     `8 * ρ(ringMassBraidFlavourEM ms δf μ Z N)` into exact `r = 0`, `r = 1` (`(Z - N)`), and
     `r = 2` (`(Z - N)²`) multiplet components over `[CommRing R]`, with combined rank-1
     coefficient `2(A - 1) ρ(μ) - 8 ρ(δf)` exhibiting the two independent scales (`ρ(δf)` vs `ρ(μ)`).

3. **§3 — Rank-1 Isobaric `β⁻` Step (`flavour_rank1_isobar_step`) & Mirror-Pair Isolation:**
   - **`flavour_rank1_isobar_step`**: across every `β⁻` step `(Z, N + 1) → (Z + 1, N)` at fixed
     `A = Z + N + 1 ≥ 2`, the rank-1 flavour binding/mass entry shifts by `-2 * δ₁` — a constant
     independent of `Z` along the isobar, in contrast to the Coulomb step `-Z * ε` (linear in `Z`)
     and the Casimir step `κ * writhe * ttStepInt (N + 1 - Z)`.
   - **`qBetaMinus_with_flavour_rank1` & `clearedCompositeWithFlavour_isobaric_step`**: wires the
     nucleus-block rank-1 flavour entry directly into `IsobaricBetaWritheCoulombStep.qBetaMinus`
     and `clearedCompositeBinding`.
   - **`multiplet_mirror_diff_isolates_rank1` & `eight_mul_reading_mirror_diff`**: mirror
     subtraction `(Z, N) - (N, Z)` cancels **all** `r = 0` braid/isoscalar and `r = 2` isotensor
     `(Z - N)²` terms identically over `[CommRing R]`, isolating `2(Z - N)((A - 1) ρ(μ) - 4 ρ(δf))`.

## Honest Scope
No numerical constant is fitted here (strictly `CAL-1/2/3` anti-fit discipline). The reduced matrix
element `δf` (or its reading `ρ(δf)`) on each `(A ≥ 2, T)` two-row block is carried as an algebraic
ring parameter; deriving any medium renormalization beyond the bare constituent split `m_n - m_p`
remains an explicit theoretical task.

-- Ref: [wigner1937] E. Wigner, On the Consequences of the Symmetry of the Nuclear Hamiltonian on the Spectroscopy of Nuclei, Phys. Rev. 51 (1937), 106–119.
-- Ref: [kassel1995] C. Kassel, Quantum Groups, Springer GTM 155 (1995).
-- Ref: [ram1997] A. Ram, Seminormal representations of Weyl groups and Iwahori–Hecke algebras, Proc. LMS 75 (1997), 99–133.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleusFlavourRankOneLedger

open Finset
open QOU.Nuclear.IsobaricBetaWritheCoulombStep

/-! ## §1. Gap G4 in the `[CommRing R]` Nuclear Term-Completeness Index Set -/

section TermCompletenessG4

/-- Operator channel in the `3A`-strand nuclear ledger (`braid` rank `0`, `flavour` rank `≤ 1`,
`em` rank `≤ 2`), mirroring `QOU.Nuclear.TermCompleteness.Channel` with zero `[Field]` imports. -/
inductive NuclearChannel : Type
  | braid : NuclearChannel
  | flavour : NuclearChannel
  | em : NuclearChannel
  deriving DecidableEq, Repr

/-- Maximal isospin tensor rank `b` of each channel (`0` for braid, `1` for 1-body flavour,
`2` for 2-body EM). -/
def NuclearChannel.maxRank : NuclearChannel → ℕ
  | .braid => 0
  | .flavour => 1
  | .em => 2

instance instFintypeNuclearChannel : Fintype NuclearChannel where
  elems := {.braid, .flavour, .em}
  complete c := by cases c <;> simp

/-- Two-row block index set `{0, …, ⌊n / 2⌋}` at strand count `n = 3A`. -/
def twoRowBlocks (n : ℕ) : Finset ℕ := range (n / 2 + 1)

/-- Twice the block isospin `2T = n - 2k` for partition `(n - k, k)`. -/
def blockTwoT (n k : ℕ) : ℕ := n - 2 * k

/-- Ledger entry `(channel, blockIndex, tensorRank)`. -/
abbrev LedgerEntry := NuclearChannel × ℕ × ℕ

/-- Complete `[CommRing R]`-clean index set at `n` quark strands (`r ≤ maxRank` and `r ≤ 2T`). -/
def nuclearIndex (n : ℕ) : Finset LedgerEntry :=
  ((univ : Finset NuclearChannel) ×ˢ (twoRowBlocks n ×ˢ range 3)).filter
    (fun e => e.2.2 ≤ e.1.maxRank ∧ e.2.2 ≤ blockTwoT n e.2.1)

/-- Membership criterion in `nuclearIndex n`: block `k ≤ n / 2`, `r ≤ maxRank`, and `r ≤ 2T`. -/
theorem mem_nuclearIndex {n : ℕ} {e : LedgerEntry} :
    e ∈ nuclearIndex n ↔
      e.2.1 ≤ n / 2 ∧ e.2.2 ≤ e.1.maxRank ∧ e.2.2 ≤ blockTwoT n e.2.1 := by
  rcases e with ⟨c, k, r⟩
  have hmax : c.maxRank ≤ 2 := by cases c <;> decide
  simp only [nuclearIndex, twoRowBlocks, mem_filter, mem_product, mem_univ, mem_range, true_and]
  exact ⟨fun ⟨⟨hk, _⟩, hr, hT⟩ => ⟨by omega, hr, hT⟩,
    fun ⟨hk, hr, hT⟩ => ⟨⟨by omega, by omega⟩, hr, hT⟩⟩

/-- **Presence of the Rank-1 Flavour Entry (`flavour_rank_one_mem_index`, Bean `qou-tcl4`):**
For any mass number `A ≥ 1` and any two-row block `k` with non-zero isospin (`2 * k < 3 * A`,
so `2T = 3A - 2k ≥ 1`), `(.flavour, k, 1)` is a required summand in `nuclearIndex (3 * A)`. -/
theorem flavour_rank_one_mem_index (A k : ℕ) (hk : 2 * k < 3 * A) :
    (NuclearChannel.flavour, k, 1) ∈ nuclearIndex (3 * A) := by
  rw [mem_nuclearIndex]
  dsimp only [blockTwoT]
  exact ⟨by omega, le_rfl, by omega⟩

/-- **Wigner–Eckart Singlet Exclusion (`flavour_rank_one_not_mem_singlet`):**
On an isospin-singlet block `2T = 0` (`3 * A = 2 * k`, e.g. `(3, 3)` of the deuteron / `α`-like
even-`A` singlet sector), the rank-1 flavour entry vanishes identically by `r ≤ 2T`. -/
theorem flavour_rank_one_not_mem_singlet (A k : ℕ) (hsing : 3 * A = 2 * k) :
    (NuclearChannel.flavour, k, 1) ∉ nuclearIndex (3 * A) := by
  rw [mem_nuclearIndex]
  dsimp only [blockTwoT]
  omega

/-- Pre-`qou-tcl4` composite nuclear ledger at `3A` strands: covers all `.braid` (`r = 0`), `.em`
(`r ≤ 2`), and rank-0 isoscalar `.flavour` entries, but omits rank-1 nucleus-block `.flavour`. -/
def preTcl4Ledger (n : ℕ) : Finset LedgerEntry :=
  (nuclearIndex n).filter (fun e => ¬ (e.1 = .flavour ∧ e.2.2 = 1))

/-- Every `T ≥ 1/2` two-row block (`2 * k < 3 * A`) is missing its rank-1 flavour entry in
`preTcl4Ledger (3 * A)`. -/
theorem flavour_rank_one_missing_from_preTcl4 (A k : ℕ) (hk : 2 * k < 3 * A) :
    (NuclearChannel.flavour, k, 1) ∈ nuclearIndex (3 * A) \ preTcl4Ledger (3 * A) := by
  rw [mem_sdiff, preTcl4Ledger, mem_filter]
  exact ⟨flavour_rank_one_mem_index A k hk, fun ⟨_, hnot⟩ => hnot ⟨rfl, rfl⟩⟩

/-- Adjoining all rank-1 flavour entries `(NuclearChannel.flavour, k, 1)` on `2 * k < n` to
`preTcl4Ledger n` recovers the full `nuclearIndex n`. -/
theorem preTcl4_union_flavourRankOne_eq_nuclearIndex (n : ℕ) :
    preTcl4Ledger n ∪
        (nuclearIndex n).filter (fun e => e.1 = .flavour ∧ e.2.2 = 1) =
      nuclearIndex n := by
  ext e
  simp only [preTcl4Ledger, mem_union, mem_filter]
  by_cases hp : e.1 = .flavour ∧ e.2.2 = 1 <;> tauto

end TermCompletenessG4

/-! ## §2. Multiplicative Ring-Mass Ledger & Cleared `8×` IMME Decomposition Over `[CommRing R]` -/

section RingLedger

/-- Division-free additive reading of a multiplicative group `M` into an additive group `R`
(generalizing `CoulombRingLedger.Reading` from `[Field K]` to arbitrary `[AddCommGroup R]` and
supporting signed integer powers `zpow` for `N - Z ∈ ℤ`). -/
structure AddReading (M R : Type*) [CommGroup M] [AddCommGroup R] where
  /-- Underlying reading map `M → R` (e.g. `E₀ · log` or `-q ∂_q log`). -/
  toFun : M → R
  /-- Identity reads `0`. -/
  map_one : toFun 1 = 0
  /-- Products read as sums. -/
  map_mul : ∀ x y : M, toFun (x * y) = toFun x + toFun y

namespace AddReading

section AddCommGroup

variable {M R : Type*} [CommGroup M] [AddCommGroup R]

/-- Inverses read as negations under any `AddReading`. -/
theorem map_inv (ρ : AddReading M R) (x : M) : ρ.toFun x⁻¹ = -ρ.toFun x := by
  apply eq_neg_of_add_eq_zero_left
  rw [← ρ.map_mul, inv_mul_cancel, ρ.map_one]

/-- Natural powers `x ^ n` read as `n • ρ(x)`. -/
theorem map_pow (ρ : AddReading M R) (x : M) (n : ℕ) :
    ρ.toFun (x ^ n) = n • ρ.toFun x := by
  induction n with
  | zero => simp [ρ.map_one]
  | succ n ih => rw [pow_succ, ρ.map_mul, ih, succ_nsmul]

/-- Signed integer powers `x ^ d` read as `d • ρ(x)` with zero division. -/
theorem map_zpow (ρ : AddReading M R) (x : M) (d : ℤ) :
    ρ.toFun (x ^ d) = d • ρ.toFun x := by
  cases d with
  | ofNat n =>
    simp only [Int.ofNat_eq_coe, zpow_natCast, natCast_zsmul]
    exact ρ.map_pow x n
  | negSucc n =>
    simp only [zpow_negSucc, ρ.map_inv, ρ.map_pow, negSucc_zsmul]

end AddCommGroup

section CommRing

variable {M R : Type*} [CommGroup M] [CommRing R]

/-- Ring-cast form of `map_pow` over `[CommRing R]`. -/
theorem map_pow_mul (ρ : AddReading M R) (x : M) (n : ℕ) :
    ρ.toFun (x ^ n) = (n : R) * ρ.toFun x := by
  rw [ρ.map_pow, nsmul_eq_mul]

/-- Ring-cast form of `map_zpow` over `[CommRing R]`. -/
theorem map_zpow_mul (ρ : AddReading M R) (x : M) (d : ℤ) :
    ρ.toFun (x ^ d) = (d : R) * ρ.toFun x := by
  rw [ρ.map_zpow, zsmul_eq_mul]

end CommRing

end AddReading

/-- **Ring-valued nuclear mass on a `(A, T)` multiplet (`ringMassBraidFlavourEM`, Bean `qou-tcl4`):**
Combines the rank-0 braid/strong block mass `ms`, one 1-body flavour ring factor `δf` per
neutron-minus-proton excess `(N : ℤ) - (Z : ℤ) = -2 T_z`, and one 2-body EM ring factor `μ` per
unordered proton pair `Z.choose 2`. -/
def ringMassBraidFlavourEM {M : Type*} [CommGroup M] (ms δf μ : M) (Z N : ℕ) : M :=
  ms * δf ^ ((N : ℤ) - (Z : ℤ)) * μ ^ (Z.choose 2)

/-- **Exact `[CommRing R]` Reading of the Combined Braid + Flavour + EM Ring Mass:** -/
theorem reading_braidFlavourEM {M R : Type*} [CommGroup M] [CommRing R]
    (ρ : AddReading M R) (ms δf μ : M) (Z N : ℕ) :
    ρ.toFun (ringMassBraidFlavourEM ms δf μ Z N) =
      ρ.toFun ms + (((N : ℤ) - (Z : ℤ) : ℤ) : R) * ρ.toFun δf +
        ((Z.choose 2 : ℕ) : R) * ρ.toFun μ := by
  unfold ringMassBraidFlavourEM
  rw [ρ.map_mul, ρ.map_mul, ρ.map_zpow_mul, ρ.map_pow_mul]

/-- **Denominator-Free `8×` Proton-Pair IMME Identity Over `ℤ` (`eight_mul_protonPairs_imme_int`):**
For all `Z, N : ℕ`, writing `A = Z + N` and `twoTz = Z - N = 2 T_z ∈ ℤ`,
`8 * C(Z, 2) = A(A - 2) + 2(A - 1) * twoTz + twoTz²` holds over `ℤ` with zero division! -/
theorem eight_mul_protonPairs_imme_int (Z N : ℕ) :
    (8 : ℤ) * (Z.choose 2 : ℤ) =
      ((Z + N : ℕ) : ℤ) * (((Z + N : ℕ) : ℤ) - 2) +
        2 * (((Z + N : ℕ) : ℤ) - 1) * ((Z : ℤ) - (N : ℤ)) +
        ((Z : ℤ) - (N : ℤ)) ^ 2 := by
  have h2 : (2 : ℤ) * (Z.choose 2 : ℤ) = (Z : ℤ) * ((Z : ℤ) - 1) := by
    induction Z with
    | zero => simp
    | succ z ih =>
      have hsucc : (z + 1).choose 2 = z.choose 2 + z := by
        simpa [Nat.choose_one_right, add_comm] using Nat.choose_succ_succ z 1
      calc (2 : ℤ) * ((z + 1).choose 2 : ℤ)
          = (2 : ℤ) * (z.choose 2 : ℤ) + 2 * (z : ℤ) := by rw [hsucc]; push_cast; ring
        _ = (z : ℤ) * ((z : ℤ) - 1) + 2 * (z : ℤ) := by rw [ih]
        _ = ((z + 1 : ℕ) : ℤ) * (((z + 1 : ℕ) : ℤ) - 1) := by push_cast; ring
  calc (8 : ℤ) * (Z.choose 2 : ℤ)
      = 4 * ((2 : ℤ) * (Z.choose 2 : ℤ)) := by ring
    _ = 4 * ((Z : ℤ) * ((Z : ℤ) - 1)) := by rw [h2]
    _ = ((Z + N : ℕ) : ℤ) * (((Z + N : ℕ) : ℤ) - 2) +
          2 * (((Z + N : ℕ) : ℤ) - 1) * ((Z : ℤ) - (N : ℤ)) +
          ((Z : ℤ) - (N : ℤ)) ^ 2 := by
          push_cast
          ring

/-- Cleared multiplet quadratic `a₀ + b₁ * twoTz + c₂ * twoTz²` in `[CommRing R]` (`twoTz = Z - N`). -/
def clearedMultipletPoly {R : Type*} [CommRing R] (a₀ b₁ c₂ twoTz : R) : R :=
  a₀ + b₁ * twoTz + c₂ * twoTz ^ 2

/-- **Division-Free `8×` Multiplet Ledger Over `[CommRing R]` (`eight_mul_reading_ledger`):**
Under **any** additive reading `ρ : AddReading M R`, `8 * ρ(m(Z, N))` is an exact quadratic
in `twoTz = Z - N = 2 T_z` whose:
- rank-0 coefficient is `8 ρ(ms) + A(A - 2) ρ(μ)`,
- rank-1 coefficient is `2(A - 1) ρ(μ) - 8 ρ(δf)` (**both** EM and 1-body flavour contribute!),
- rank-2 coefficient is `ρ(μ)` (purely 2-body EM; 1-body flavour has zero `twoTz²` term!). -/
theorem eight_mul_reading_ledger {M R : Type*} [CommGroup M] [CommRing R]
    (ρ : AddReading M R) (ms δf μ : M) (Z N : ℕ) :
    8 * ρ.toFun (ringMassBraidFlavourEM ms δf μ Z N) =
      clearedMultipletPoly
        (8 * ρ.toFun ms + ((Z + N : ℕ) : R) * (((Z + N : ℕ) : R) - 2) * ρ.toFun μ)
        (2 * (((Z + N : ℕ) : R) - 1) * ρ.toFun μ - 8 * ρ.toFun δf)
        (ρ.toFun μ)
        ((Z : R) - (N : R)) := by
  rw [reading_braidFlavourEM]
  push_cast
  have h8 := congrArg (Int.cast (R := R)) (eight_mul_protonPairs_imme_int Z N)
  push_cast at h8
  unfold clearedMultipletPoly
  calc 8 * (ρ.toFun ms + ((N : R) - (Z : R)) * ρ.toFun δf + ((Z.choose 2 : ℕ) : R) * ρ.toFun μ)
      = 8 * ρ.toFun ms + 8 * ((N : R) - (Z : R)) * ρ.toFun δf +
          ((8 : R) * ((Z.choose 2 : ℕ) : R)) * ρ.toFun μ := by ring
    _ = _ := by
          rw [h8]
          ring

/-- **Two Readings, One `(δf, μ)` Pair (`two_readings_same_flavour_factor`):**
Across any two readings `ρ₁, ρ₂ : AddReading M R` (e.g. binding `log` reading vs energy
`-q ∂_q log` reading), the rank-1 flavour term is governed by the **same** ring element `δf`. -/
theorem two_readings_same_flavour_factor {M R : Type*} [CommGroup M] [CommRing R]
    (ρ₁ ρ₂ : AddReading M R) (ms δf : M) (Z N : ℕ) :
    ρ₁.toFun (ringMassBraidFlavourEM ms δf 1 Z N) - ρ₁.toFun ms =
        (((N : ℤ) - (Z : ℤ) : ℤ) : R) * ρ₁.toFun δf ∧
      ρ₂.toFun (ringMassBraidFlavourEM ms δf 1 Z N) - ρ₂.toFun ms =
        (((N : ℤ) - (Z : ℤ) : ℤ) : R) * ρ₂.toFun δf := by
  simp only [reading_braidFlavourEM, ρ₁.map_one, ρ₂.map_one, mul_zero, add_zero,
    add_sub_cancel_left, and_self]

end RingLedger

/-! ## §3. Rank-1 Flavour Isobaric `β⁻` Step (`A ≥ 2`) and Mirror-Pair Isolation -/

section IsobaricStepAndMirror

variable {R : Type*} [CommRing R]

/-- Nucleus-block rank-1 1-body flavour binding term `((N : R) - (Z : R)) * deltaF` on a block of
mass number `A = Z + N` (`deltaF` = reduced 1-body flavour binding matrix element per excess neutron). -/
def flavourRankOneBindingTerm (deltaF : R) (Z N : ℕ) : R :=
  ((N : R) - (Z : R)) * deltaF

/-- **Constant Isobaric `β⁻` Step of the Rank-1 Flavour Entry (`flavour_rank1_isobar_step`, Bean `qou-tcl4`):**
Across **every** `β⁻` step `(Z, N + 1) → (Z + 1, N)` at conserved `A = Z + N + 1 ≥ 2`,
`flavourRankOneBindingTerm` shifts by the `Z`-independent constant `-2 * deltaF`
(contrasting with `coulombBinding_isobaric_step`, which shifts by `-Z * eps`). -/
theorem flavour_rank1_isobar_step (deltaF : R) (Z N : ℕ) :
    flavourRankOneBindingTerm deltaF (Z + 1) N -
        flavourRankOneBindingTerm deltaF Z (N + 1) =
      -2 * deltaF := by
  unfold flavourRankOneBindingTerm
  push_cast
  ring

/-- **Isobaric Second Difference Distinguishes Flavour (`r = 1`) from Coulomb (`r = 2`):**
Taking the second difference across two consecutive `β⁻` steps `(Z, N + 2) → (Z + 1, N + 1) → (Z + 2, N)`
annihilates `flavourRankOneBindingTerm` identically (`= 0`) while leaving `-eps` from
`coulombBindingTerm`! -/
theorem second_isobaric_diff_kills_flavour_isolates_coulomb (deltaF eps : R) (Z N : ℕ) :
    ((flavourRankOneBindingTerm deltaF (Z + 2) N -
        flavourRankOneBindingTerm deltaF (Z + 1) (N + 1)) -
      (flavourRankOneBindingTerm deltaF (Z + 1) (N + 1) -
        flavourRankOneBindingTerm deltaF Z (N + 2))) = 0 ∧
    ((coulombBindingTerm eps (Z + 2) - coulombBindingTerm eps (Z + 1)) -
      (coulombBindingTerm eps (Z + 1) - coulombBindingTerm eps Z)) = -eps := by
  refine ⟨?_, ?_⟩
  · rw [show Z + 2 = (Z + 1) + 1 by omega,
      flavour_rank1_isobar_step deltaF (Z + 1) N,
      flavour_rank1_isobar_step deltaF Z (N + 1), sub_self]
  · rw [show Z + 2 = (Z + 1) + 1 by omega,
      coulombBinding_isobaric_step eps (Z + 1), coulombBinding_isobaric_step eps Z]
    push_cast
    ring

/-- **`Q_β⁻` Shift from Nucleus-Block Rank-1 Flavour (`qBetaMinus_with_flavour_rank1`):**
Adding `flavourRankOneBindingTerm deltaF` to any base binding `B(Z, N)` shifts the composite
`β⁻` decay `Q`-value `qBetaMinus` by `-2 * deltaF` uniformly across the `A = Z + N + 1` isobar. -/
theorem qBetaMinus_with_flavour_rank1 (mp mn me Bparent Bdaughter deltaF : R) (Z N : ℕ) :
    qBetaMinus mp mn me
        (Bparent + flavourRankOneBindingTerm deltaF Z (N + 1))
        (Bdaughter + flavourRankOneBindingTerm deltaF (Z + 1) N) Z N =
      qBetaMinus mp mn me Bparent Bdaughter Z N - 2 * deltaF := by
  rw [qBetaMinus_eq_free_add_binding_step, qBetaMinus_eq_free_add_binding_step]
  have hstep := flavour_rank1_isobar_step deltaF Z N
  calc mn - mp - me +
        (Bdaughter + flavourRankOneBindingTerm deltaF (Z + 1) N -
          (Bparent + flavourRankOneBindingTerm deltaF Z (N + 1)))
      = mn - mp - me + (Bdaughter - Bparent) +
          (flavourRankOneBindingTerm deltaF (Z + 1) N -
            flavourRankOneBindingTerm deltaF Z (N + 1)) := by ring
    _ = mn - mp - me + (Bdaughter - Bparent) - 2 * deltaF := by rw [hstep]; ring

/-- Cleared (`× 4 M_A`) composite binding including the `qou-tcl4` nucleus-block rank-1 flavour term. -/
def clearedCompositeWithFlavour (lLike lPn kappa eps deltaF : R) (writhe : ℤ) (Z N : ℕ) : R :=
  clearedCompositeBinding lLike lPn kappa eps writhe Z N +
    4 * ((strandPairDenom (Z + N) : ℕ) : R) * flavourRankOneBindingTerm deltaF Z N

/-- **Master Cleared Isobaric `β⁻` Step with Flavour Rank-1 (`clearedCompositeWithFlavour_isobaric_step`):**
Combines all four nuclear channels (`T_z`-even chain, lowest-block writhe `T(T+1)`, Coulomb `C(Z,2)`,
and nucleus-block rank-1 flavour `(N - Z) * deltaF`) over `[CommRing R]`. -/
theorem clearedCompositeWithFlavour_isobaric_step (lLike lPn kappa eps deltaF : R) (writhe : ℤ)
    (Z N : ℕ) (hZ : 1 ≤ Z) (hN : 1 ≤ N) :
    clearedCompositeWithFlavour lLike lPn kappa eps deltaF writhe (Z + 1) N -
        clearedCompositeWithFlavour lLike lPn kappa eps deltaF writhe Z (N + 1) =
      4 * (kappa * (writhe : R) * (ttStepInt (((N + 1 : ℕ) : ℤ) - (Z : ℤ)) : R) -
        ((strandPairDenom (Z + (N + 1)) : ℕ) : R) * ((Z : R) * eps + 2 * deltaF)) := by
  unfold clearedCompositeWithFlavour
  have hbase := clearedCompositeBinding_isobaric_step lLike lPn kappa eps writhe Z N hZ hN
  have hflav := flavour_rank1_isobar_step deltaF Z N
  rw [strandPairDenom_isobaric_eq Z N]
  calc clearedCompositeBinding lLike lPn kappa eps writhe (Z + 1) N +
          4 * ((strandPairDenom (Z + (N + 1)) : ℕ) : R) * flavourRankOneBindingTerm deltaF (Z + 1) N -
        (clearedCompositeBinding lLike lPn kappa eps writhe Z (N + 1) +
          4 * ((strandPairDenom (Z + (N + 1)) : ℕ) : R) * flavourRankOneBindingTerm deltaF Z (N + 1))
      = (clearedCompositeBinding lLike lPn kappa eps writhe (Z + 1) N -
          clearedCompositeBinding lLike lPn kappa eps writhe Z (N + 1)) +
        4 * ((strandPairDenom (Z + (N + 1)) : ℕ) : R) *
          (flavourRankOneBindingTerm deltaF (Z + 1) N - flavourRankOneBindingTerm deltaF Z (N + 1)) := by
          ring
    _ = 4 * (kappa * (writhe : R) * (ttStepInt (((N + 1 : ℕ) : ℤ) - (Z : ℤ)) : R) -
          ((strandPairDenom (Z + (N + 1)) : ℕ) : R) * ((Z : R) * eps + 2 * deltaF)) := by
          rw [hbase, hflav]; ring

/-- **Mirror-Pair Difference Isolates Pure Rank `r = 1` (`multiplet_mirror_diff_isolates_rank1`,
Bean `qou-tcl4`):**
In any `[CommRing R]`, taking the difference across a mirror pair `twoTz ↦ -twoTz` cancels
**both** the `r = 0` braid/isoscalar term `a₀` and the `r = 2` isotensor `twoTz²` term `c₂`
identically, leaving `2 * b₁ * twoTz`. -/
theorem multiplet_mirror_diff_isolates_rank1 (a₀ b₁ c₂ twoTz : R) :
    clearedMultipletPoly a₀ b₁ c₂ twoTz - clearedMultipletPoly a₀ b₁ c₂ (-twoTz) =
      2 * b₁ * twoTz := by
  unfold clearedMultipletPoly
  ring

/-- **Ring-Reading Mirror-Pair Identity Over `[CommRing R]` (`eight_mul_reading_mirror_diff`):**
For any mirror pair `(Z, N)` vs `(N, Z)` (`A = Z + N`), `8 * (ρ(m(Z, N)) - ρ(m(N, Z)))` cancels
`ms` (`r = 0`) and the quadratic Coulomb piece (`r = 2`), isolating the pure `r = 1` channel
`4 * (Z - N) * ((A - 1) ρ(μ) - 4 ρ(δf))`! -/
theorem eight_mul_reading_mirror_diff {M : Type*} [CommGroup M]
    (ρ : AddReading M R) (ms δf μ : M) (Z N : ℕ) :
    8 * ρ.toFun (ringMassBraidFlavourEM ms δf μ Z N) -
        8 * ρ.toFun (ringMassBraidFlavourEM ms δf μ N Z) =
      4 * ((Z : R) - (N : R)) *
        ((((Z + N : ℕ) : R) - 1) * ρ.toFun μ - 4 * ρ.toFun δf) := by
  rw [eight_mul_reading_ledger ρ ms δf μ Z N, eight_mul_reading_ledger ρ ms δf μ N Z,
    show (N + Z : ℕ) = Z + N by omega,
    show ((N : R) - (Z : R)) = -((Z : R) - (N : R)) by ring,
    multiplet_mirror_diff_isolates_rank1]
  ring

end IsobaricStepAndMirror

end QOU.Nuclear.NucleusFlavourRankOneLedger
