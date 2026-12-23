/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CategoricalPolyJets
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.BraidKnot.jet_convergence_classical_limit — `[CommRing]` `q`-Wedderburn / Branching Algebra & §3b Carrier (`cj8c`)

Formalisation for content block
[`conj:jet-convergence-classical-limit`](../../../quantum-observable-universe/mass-archimedean-realisation/jet-convergence-classical-limit.md):
*At $k = 3$, the jet-filtered knot invariant evaluates exactly using the $q$-deformed Wedderburn
weights, the $q$-hook corrections fail to factorize across Young branching while enhancing the
standard $(2,1)$ channel for $q > 1$, and as $k \to \infty$ the per-level invariant converges to
the classical dimension-weighted limit $a_\infty(\beta)$.*

## Architecture & §7c Boundary Discipline (`0 sorry`, `0 Real.*`, `0 Filter.Tendsto`, `0 [Field]`)

1. **Section 1 — Exact `k = 3` `q`-Wedderburn Weights & Standard-Channel Enhancement (`[CommRing R]`):**
   - Encodes the three `k = 3` partitions `Partition3` (`(3)`, `(2, 1)`, `(1, 1, 1)`) and their
     symmetric `q`-hook dimensions `dq3 q` (`1`, `[2]_q = q + q⁻¹`, `1`) for `q : Rˣ` over any
     `[CommRing R]`, together with `qPartitionZ3 q = 2 + [2]_q²` and `[3]_q! = [2]_q [3]_q`.
   - Proves (`qPartitionZ3_at_one_eq_qFact3_at_one`) exact classical coincidence `Z_1(3) = [3]_1! = 6`
     at `q = 1`, and proves (`std_channel_enhancement_cleared`) the exact cleared-denominator
     identity `3 * dq3 q .std ^ 2 - 2 * qPartitionZ3 q = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2`,
     yielding strict enhancement `2 * qPartitionZ3 q < 3 * dq3 q .std ^ 2` over every strict
     ordered commutative ring with `1 < q`.

2. **Section 2 — Classical Branching Multiplicities vs Non-Factorization of `q`-Hook Corrections
   (`H₄(q) ↓ H₃(q)` & `PolyJetCat R` Second-Order Jet Obstruction):**
   - Proves (`h4_to_h3_branching_defect_factorization`) that for `(3, 1) ↓ (3) ⊕ (2, 1)` and
     `(2, 2) ↓ (2, 1)`, both `q`-hook branching defects equal `([2]_q - 2) * ([2]_q + 1)`,
     vanishing at `q = 1` (classical `q`-independent Young multiplicities `3 = 1 + 2`, `2 = 2`)
     and strictly positive for `1 < q` (`h4_to_h3_branching_nonfactorization_pos`), proving that
     `q`-hook corrections do not factorize across branching.
   - Connects to `PolyJetCat R` (`MathlibExt.CategoricalPolyJets`): expanding `q = 1 + X` inside
     `PowerSeries R` (`qJetTwoDef`), the enhancement / branching generator `[2]_{1+X} - 2` has
     vanishing `X⁰` and `X¹` coefficients and unit `X²` coefficient (`qJetTwoDef_jet_order_two`).

3. **Section 3 — §3b-cond Conjecture Carrier `jet_convergence_classical_limit` (No Global Instance):**
   - Encodes Part C over generic `[CommRing R] [LinearOrder R]` via cleared-multiplier order
     convergence (`∀ M ≥ 1, ∀ ε > 0, ∃ N₀, ∀ k ≥ N₀, -ε < M * (a k - aInfty) < ε`), requiring
     zero `[Field]`, zero `Real.*`, and zero `Filter.Tendsto` / `nhds` imports.
   - Preserves **no global instance** per `AGENTS.md` §3b-tax & rule 13a, and proves unconditionally
     `limit_unique`, `shifted_converges`, `succ_sub_converges_zero`, and the cleared Féray–Méliot
     squared-rate sufficient condition `of_cleared_sq_rate_bound`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot

open MathlibExt.CategoricalPolyJets

/-! ## Section 1: Exact `k = 3` `q`-Wedderburn Weights & `(2, 1)` Channel Enhancement -/

section LevelThreeWedderburn

/-- The three Young partitions of `k = 3`: trivial `(3)`, standard `(2, 1)`, and sign `(1, 1, 1)`. -/
inductive Partition3 where
  | triv : Partition3
  | std  : Partition3
  | sign : Partition3
  deriving DecidableEq

variable {R : Type*} [CommRing R]

/-- Symmetric quantum integer `[2]_q = q + q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qSym2 (q : Rˣ) : R :=
  (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Symmetric quantum integer `[3]_q = q² + 1 + q⁻²` for `q : Rˣ` over `[CommRing R]`. -/
def qSym3 (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + ((q⁻¹ : Rˣ) : R) ^ 2

/-- Symmetric quantum factorial `[3]_q! = [2]_q · [3]_q` over `[CommRing R]`. -/
def qFact3 (q : Rˣ) : R :=
  qSym2 q * qSym3 q

/-- `k = 3` `q`-hook dimensions `d_q(λ) = [3]_q! / H_λ(q)` (`1`, `[2]_q`, `1`). -/
def dq3 (q : Rˣ) : Partition3 → R
  | .triv => 1
  | .std  => qSym2 q
  | .sign => 1

/-- Constructed `k = 3` `q`-Plancherel partition sum `Z_q(3) = ∑_{λ ⊢ 3} d_q(λ)² = 2 + [2]_q²`. -/
def qPartitionZ3 (q : Rˣ) : R :=
  dq3 q .triv ^ 2 + dq3 q .std ^ 2 + dq3 q .sign ^ 2

/-- Cleared `k = 3` `q`-Wedderburn character numerator `∑_{λ ⊢ 3} d_q(λ)² χ(λ)` over `[CommRing R]`. -/
def jetNumerator3 (q : Rˣ) (χ : Partition3 → R) : R :=
  dq3 q .triv ^ 2 * χ .triv + dq3 q .std ^ 2 * χ .std + dq3 q .sign ^ 2 * χ .sign

/-- At constant character `χ ≡ c`, the cleared `k = 3` numerator equals `c * Z_q(3)`. -/
theorem jetNumerator3_const (q : Rˣ) (c : R) :
    jetNumerator3 q (fun _ => c) = c * qPartitionZ3 q := by
  unfold jetNumerator3 qPartitionZ3
  ring

/-- **Classical `q = 1` Coincidence (`Z_1(3) = [3]_1! = 6`):**
At `q = 1`, both the squared `q`-hook partition sum `Z_1(3)` and `[3]_1!` evaluate to `6`. -/
theorem qPartitionZ3_at_one_eq_qFact3_at_one :
    qPartitionZ3 (1 : Rˣ) = 6 ∧ qFact3 (1 : Rˣ) = 6 := by
  unfold qPartitionZ3 qFact3 dq3 qSym2 qSym3
  simp only [inv_one, Units.val_one]
  constructor <;> ring

/-- **Exact Cleared-Denominator Enhancement Identity (`3 d_q(2,1)² - 2 Z_q(3) = (q - q⁻¹)²`):**
Over every `[CommRing R]`, comparing the standard `(2,1)` Wedderburn share `d_q(2,1)² / Z_q(3)`
against its classical `q = 1` share `4 / 6 = 2 / 3` clears to the exact square `(q - q⁻¹)²`. -/
theorem std_channel_enhancement_cleared (q : Rˣ) :
    3 * dq3 q .std ^ 2 - 2 * qPartitionZ3 q = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold qPartitionZ3 dq3 qSym2
  linear_combination 4 * hqi

/-- **Strict `q > 1` Enhancement of the Standard `(2,1)` Channel (`cj8c`, Part A):**
Over any strict ordered commutative ring `R`, whenever `1 < (q : R)`, `[2]_q > 2` and
`2 * Z_q(3) < 3 * d_q(2, 1)²` (strictly exceeding the classical `2 / 3` Plancherel weight). -/
theorem std_channel_strictly_enhanced_of_one_lt
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq : (1 : S) < (q : S)) :
    2 < qSym2 q ∧ 2 * qPartitionZ3 q < 3 * dq3 q .std ^ 2 := by
  have hq0 : (0 : S) < (q : S) := lt_trans zero_lt_one hq
  have hqi : (q : S) * ((q⁻¹ : Sˣ) : S) = 1 := Units.mul_inv q
  have hqi_lt1 : ((q⁻¹ : Sˣ) : S) < 1 := by
    by_contra hge
    push_neg at hge
    have hm : (1 : S) * 1 < (q : S) * ((q⁻¹ : Sˣ) : S) :=
      mul_lt_mul hq hge zero_lt_one hq0.le
    rw [hqi] at hm
    linarith
  have hdiff_pos : 0 < (q : S) - ((q⁻¹ : Sˣ) : S) := sub_pos.mpr (lt_trans hqi_lt1 hq)
  have hsq_pos : 0 < ((q : S) - ((q⁻¹ : Sˣ) : S)) ^ 2 := pow_pos hdiff_pos 2
  have hsym_sub : qSym2 q - 2 = ((q⁻¹ : Sˣ) : S) * ((q : S) - 1) ^ 2 := by
    unfold qSym2
    linear_combination (2 - (q : S)) * hqi
  have hqi_pos : 0 < ((q⁻¹ : Sˣ) : S) := by
    by_contra hle
    push_neg at hle
    have hnp : (q : S) * ((q⁻¹ : Sˣ) : S) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [hqi] at hnp
    linarith
  have hq1_sq : 0 < ((q : S) - 1) ^ 2 := pow_pos (sub_pos.mpr hq) 2
  refine ⟨?_, ?_⟩
  · have hpos : 0 < qSym2 q - 2 := by
      rw [hsym_sub]
      exact mul_pos hqi_pos hq1_sq
    linarith
  · have hid := std_channel_enhancement_cleared q
    linarith

end LevelThreeWedderburn

/-! ## Section 2: `H₄(q) ↓ H₃(q)` Branching Non-Factorization & `PolyJetCat R` Second-Order Jet -/

section BranchingAndPolyJet

variable {R : Type*} [CommRing R]

/-- `k = 4` `q`-hook dimension `d_q(3, 1) = [3]_q = q² + 1 + q⁻²`. -/
def dq4ThreeOne (q : Rˣ) : R := qSym3 q

/-- `k = 4` `q`-hook dimension `d_q(2, 2) = [4]_q / [2]_q = q² + q⁻²`. -/
def dq4TwoTwo (q : Rˣ) : R := (q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2

/-- **Exact `H₄(q) ↓ H₃(q)` `q`-Hook Branching Defect Identity (`cj8c`, Part B):**
Under the multiplicity-one Young branching rules `(3, 1) ↓ (3) ⊕ (2, 1)` and `(2, 2) ↓ (2, 1)`,
both `q`-hook branching defects equal `([2]_q - 2) * ([2]_q + 1)`, vanishing at `q = 1`
(classical additive dimensions `3 = 1 + 2`, `2 = 2`) and non-vanishing for `[2]_q > 2`. -/
theorem h4_to_h3_branching_defect_factorization (q : Rˣ) :
    dq4ThreeOne q - (dq3 q .triv + dq3 q .std) = (qSym2 q - 2) * (qSym2 q + 1) ∧
      dq4TwoTwo q - dq3 q .std = (qSym2 q - 2) * (qSym2 q + 1) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold dq4ThreeOne dq4TwoTwo dq3 qSym3 qSym2
  exact ⟨by linear_combination -2 * hqi, by linear_combination -2 * hqi⟩

/-- **Strict Non-Factorization of `q`-Hook Corrections on `1 < q` (`cj8c`, Part B):** -/
theorem h4_to_h3_branching_nonfactorization_pos
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq : (1 : S) < (q : S)) :
    dq3 q .triv + dq3 q .std < dq4ThreeOne q ∧ dq3 q .std < dq4TwoTwo q := by
  have hgt2 : 2 < qSym2 q := (std_channel_strictly_enhanced_of_one_lt q hq).1
  have hprod : 0 < (qSym2 q - 2) * (qSym2 q + 1) :=
    mul_pos (by linarith) (by linarith)
  rcases h4_to_h3_branching_defect_factorization q with ⟨h1, h2⟩
  exact ⟨by linarith, by linarith⟩

/-- Formal inverse `(1 + X)⁻¹ = ∑_{n ≥ 0} (-1)^n X^n` inside `PowerSeries R`. -/
noncomputable def oneAddXInvSeries : PowerSeries R :=
  PowerSeries.mk fun n => (-1 : R) ^ n

/-- Formal `[2]_{1+X} - 2 = (1 + X) + (1 + X)⁻¹ - 2 = ∑_{n ≥ 2} (-1)^n X^n` as an object of `PolyJetCat R`. -/
noncomputable def qJetTwoDefectObj (R : Type*) [CommRing R] : PolyJetCat R :=
  ⟨(1 + PowerSeries.X) + oneAddXInvSeries - 2⟩

/-- **Second-Order `PolyJetCat R` Onset of `q`-Hook Enhancement & Branching Defect:**
Along `q = 1 + X`, `(1 + X) * oneAddXInvSeries = 1`, while `[2]_{1+X} - 2` vanishes at jet orders
`0` and `1` and turns on with exact coefficient `+1` at jet order `X²`. -/
theorem qJetTwoDefect_jet_order_two :
    (1 + PowerSeries.X) * (oneAddXInvSeries : PowerSeries R) = 1 ∧
      PowerSeries.constantCoeff (qJetTwoDefectObj R).jet = 0 ∧
      PowerSeries.coeff 1 (qJetTwoDefectObj R).jet = 0 ∧
      PowerSeries.coeff 2 (qJetTwoDefectObj R).jet = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext n
    cases n with
    | zero =>
      simp [oneAddXInvSeries]
    | succ k =>
      rw [add_mul, one_mul, map_add, PowerSeries.coeff_succ_X_mul,
        oneAddXInvSeries, PowerSeries.coeff_mk, PowerSeries.coeff_mk, pow_succ]
      simp [PowerSeries.coeff_one]
  · have hc0 : PowerSeries.constantCoeff (2 : PowerSeries R) = 2 := by
      rw [show (2 : PowerSeries R) = PowerSeries.C 2 by rfl, PowerSeries.constantCoeff_C]
    simp [qJetTwoDefectObj, oneAddXInvSeries, hc0]
    ring
  · have hc1 : PowerSeries.coeff 1 (2 : PowerSeries R) = 0 := by
      rw [show (2 : PowerSeries R) = PowerSeries.C 2 by rfl, PowerSeries.coeff_C]
      simp
    simp [qJetTwoDefectObj, oneAddXInvSeries, PowerSeries.coeff_X, hc1]
  · have h2 : PowerSeries.coeff 2 (2 : PowerSeries R) = 0 := by
      rw [show (2 : PowerSeries R) = PowerSeries.C 2 by rfl, PowerSeries.coeff_C]
      simp
    simp [qJetTwoDefectObj, oneAddXInvSeries, PowerSeries.coeff_X, h2]

end BranchingAndPolyJet

/-! ## Section 3: §3b-cond Conjecture Carrier `jet_convergence_classical_limit` (No Global Instance) -/

/-- Cleared-multiplier sequential order convergence `u_k → L` over any `[CommRing R] [LinearOrder R]`
(equivalent to standard `ε`-`N` convergence over `ℚ`, requiring zero `[Field]` or `Filter.Tendsto`). -/
def SeqOrderConverges {R : Type*} [CommRing R] [LinearOrder R] (u : ℕ → R) (L : R) : Prop :=
  ∀ M : ℕ, 1 ≤ M → ∀ ε : R, 0 < ε →
    ∃ N₀ : ℕ, ∀ k : ℕ, N₀ ≤ k →
      -ε < (M : R) * (u k - L) ∧ (M : R) * (u k - L) < ε

/-- **Jet-convergence classical limit** $a_k(\beta) \to a_\infty(\beta)$
([`conj:jet-convergence-classical-limit`](../../../quantum-observable-universe/mass-archimedean-realisation/jet-convergence-classical-limit.md)).

Content-bearing §3b-cond carrier with **no global instance** (`AGENTS.md` §3b-tax, rule 13a). -/
class jet_convergence_classical_limit (R : Type*) [CommRing R] [LinearOrder R] where
  /-- Per-jet-level knot invariant $a_k(\beta)$. -/
  a : ℕ → R
  /-- Limiting $q$-dimension-weighted average $a_\infty(\beta)$. -/
  aInfty : R
  /-- **The conjecture** (Part C): cleared-multiplier order convergence $a_k \to a_\infty$. -/
  converges : SeqOrderConverges a aInfty

-- Per AGENTS.md §3b-tax & rule 13a we provide NO global instance.
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/jet-convergence-classical-limit.ts

namespace jet_convergence_classical_limit

section GenericOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Uniqueness of the classical jet limit (`0 [Field]`):**
Any order limit `L` of `a_k(β)` coincides with `a_∞(β)` over every strict ordered commutative ring. -/
theorem limit_unique [c : jet_convergence_classical_limit R] {L : R}
    (hL : SeqOrderConverges c.a L) :
    L = c.aInfty := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hε : 0 < c.aInfty - L := sub_pos.mpr hlt
    rcases hL 2 (by decide) (c.aInfty - L) hε with ⟨N₁, hN₁⟩
    rcases c.converges 2 (by decide) (c.aInfty - L) hε with ⟨N₂, hN₂⟩
    let k := max N₁ N₂
    have b1 := (hN₁ k (le_max_left _ _)).2
    have b2 := (hN₂ k (le_max_right _ _)).1
    push_cast at b1 b2
    linarith
  · have hε : 0 < L - c.aInfty := sub_pos.mpr hgt
    rcases hL 2 (by decide) (L - c.aInfty) hε with ⟨N₁, hN₁⟩
    rcases c.converges 2 (by decide) (L - c.aInfty) hε with ⟨N₂, hN₂⟩
    let k := max N₁ N₂
    have b1 := (hN₁ k (le_max_left _ _)).1
    have b2 := (hN₂ k (le_max_right _ _)).2
    push_cast at b1 b2
    linarith

omit [IsStrictOrderedRing R] in
/-- **Shift invariance of the jet-level limit:** shifting by `m` levels preserves convergence. -/
theorem shifted_converges [c : jet_convergence_classical_limit R] (m : ℕ) :
    SeqOrderConverges (fun k => c.a (k + m)) c.aInfty := by
  intro M hM ε hε
  rcases c.converges M hM ε hε with ⟨N₀, hN₀⟩
  exact ⟨N₀, fun k hk => hN₀ (k + m) (Nat.le_add_right_of_le hk)⟩

/-- **Asymptotic vanishing of successive jet-level increments (`a_{k+1} - a_k → 0`):** -/
theorem succ_sub_converges_zero [c : jet_convergence_classical_limit R] :
    SeqOrderConverges (fun k => c.a (k + 1) - c.a k) 0 := by
  intro M hM ε hε
  rcases c.converges (2 * M) (by omega) ε hε with ⟨N₀, hN₀⟩
  refine ⟨N₀, fun k hk => ?_⟩
  have b_succ := hN₀ (k + 1) (Nat.le_succ_of_le hk)
  have b_cur := hN₀ k hk
  push_cast at b_succ b_cur ⊢
  constructor <;> linarith

/-- **Féray–Méliot Squared-Rate Criterion (`(a_k - a_∞)² (k - 3) ≤ C² ⟹ SeqOrderConverges`):**
Whenever `R` admits natural thresholds beating `(M · C)² / ε² + 3` (holding unconditionally on `ℚ`
via `exists_nat_gt`), the squared `O(1/√k)` bound `(a_k - a_∞)² (k - 3) ≤ C²` implies
`SeqOrderConverges a aInfty`. -/
theorem seqOrderConverges_of_sq_rate_bound (a : ℕ → R) (aInfty C : R)
    (hbound : ∀ k : ℕ, 4 ≤ k → (a k - aInfty) ^ 2 * ((k : R) - 3) ≤ C ^ 2)
    (hthresh : ∀ M : ℕ, 1 ≤ M → ∀ ε : R, 0 < ε →
      ∃ K : ℕ, 4 ≤ K ∧ (M : R) ^ 2 * C ^ 2 < ε ^ 2 * ((K : R) - 3)) :
    SeqOrderConverges a aInfty := by
  intro M hM ε hε
  rcases hthresh M hM ε hε with ⟨K, hK4, hKlt⟩
  refine ⟨K, fun k hk => ?_⟩
  have hk4 : 4 ≤ k := le_trans hK4 hk
  have hk_cast : (K : R) ≤ (k : R) := by exact_mod_cast hk
  have hk3_pos : (0 : R) < (k : R) - 3 := by
    have h4 : (4 : R) ≤ (k : R) := by exact_mod_cast hk4
    linarith
  have hM2_nonneg : (0 : R) ≤ (M : R) ^ 2 := sq_nonneg (M : R)
  have hstep1 : ((M : R) * (a k - aInfty)) ^ 2 * ((k : R) - 3) ≤ (M : R) ^ 2 * C ^ 2 := by
    calc ((M : R) * (a k - aInfty)) ^ 2 * ((k : R) - 3)
        = (M : R) ^ 2 * ((a k - aInfty) ^ 2 * ((k : R) - 3)) := by ring
      _ ≤ (M : R) ^ 2 * C ^ 2 := mul_le_mul_of_nonneg_left (hbound k hk4) hM2_nonneg
  have hstep2 : ε ^ 2 * ((K : R) - 3) ≤ ε ^ 2 * ((k : R) - 3) :=
    mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg ε)
  have hsq_lt_mul : ((M : R) * (a k - aInfty)) ^ 2 * ((k : R) - 3) < ε ^ 2 * ((k : R) - 3) :=
    lt_of_le_of_lt hstep1 (lt_of_lt_of_le hKlt hstep2)
  have hsq_lt : ((M : R) * (a k - aInfty)) ^ 2 < ε ^ 2 := by
    by_contra hge
    push_neg at hge
    have hmul_ge := mul_le_mul_of_nonneg_right hge hk3_pos.le
    linarith
  set y : R := (M : R) * (a k - aInfty)
  constructor
  · by_contra hle
    push_neg at hle
    have hε_le : ε ≤ -y := by linarith
    have h1 : ε * ε ≤ (-y) * (-y) := mul_self_le_mul_self hε.le hε_le
    have h2 : (-y) * (-y) = y ^ 2 := by ring
    have h3 : ε * ε = ε ^ 2 := by ring
    linarith
  · by_contra hge
    push_neg at hge
    have h1 : ε * ε ≤ y * y := mul_self_le_mul_self hε.le hge
    have h2 : y * y = y ^ 2 := by ring
    have h3 : ε * ε = ε ^ 2 := by ring
    linarith

end GenericOrderedRing

end jet_convergence_classical_limit

end QOU.BraidKnot
