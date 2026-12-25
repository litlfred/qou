/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Tactic
import QOU.MassTheory.ClassicalTraceFloor
import MathlibExt.CycleCountSwap

set_option autoImplicit false

/-!
# Interface-Multiplicity Parity & Cycle-Merge Derivation of the Classical Trace Floor

Bean `qou-zrx2` (epic `qou-v2om`). Companion to `QOU.MassTheory.ClassicalTraceFloor` and
`CycleCountSwap`.

## Mathematical Content

At `q = 1` (`h = q - q⁻¹ = 0`), every Hecke crossing letter in the `3A`-strand atomic braid
(`σ_g`, `σ_g⁻¹ = σ_g - h`, or averaged `σ_g - (h/2)·1`) collapses to the simple transposition
`Equiv.swap a b ∈ Perm D`. Consequently, an inter-nucleon interface applied with crossing
multiplicity `m : ℕ` degenerates at `q = 1` to `(swap a b) ^ m`:

1. **Transposition power parity (`swap_pow_of_even`, `swap_pow_of_odd`):**
   `(swap a b) ^ m = 1` when `Even m`, and `(swap a b) ^ m = swap a b` when `Odd m`.
2. **Permutation cycle-count step (`numCycles_mul_swap_pow_of_even`,
   `numCycles_mul_swap_pow_of_odd_not_sameCycle`):**
   Composing with an even-multiplicity interface preserves `numCycles`, whereas composing with an
   odd-multiplicity interface joining two distinct cycles merges them (`numCycles` drops by `1`
   via `CycleCountSwap.numCycles_mul_swap_of_not_sameCycle`). Inducting along a
   chain of interfaces (`DisjointInterfaceChain`) discharges follow-up (5) of `qou-zrx2`:
   `numCycles (applyInterfaceChain π L) + oddMultiplicityCount L = numCycles π`.
3. **General interface-parity classical trace floor (`classicalTraceFloorParityUnit`):**
   Over any commutative ring in which `2` is a unit, with `c_free = 2A` and `c_atom = 2A - O`
   (`O` odd-multiplicity interfaces on `n = 3A` strands), the `q = 1` Schur–Weyl trace difference equals
   `c₀(A, O) = 2^(-A) · (1 - 2^(-O))`.
   - Specialising to `O = A - 1` recovers `2^(-A) - 2^(1 - 2A)` (`ClassicalTraceFloor`).
   - Over any ordered such ring, `c₀(A, O) = 0 ↔ O = 0` (`classicalTraceFloorParityUnit_eq_zero_iff`),
     establishing both that single nucleons (`A = 1`, `O = 0`) carry zero `ℏ_q⁰` floor and that
     among multi-nucleon chains the `ℏ_q⁰` floor vanishes iff every interface has even multiplicity
     (a structural diagnostic, not a parameter choice).

Base ring (§7c): generic `Fintype` permutations (`§1`), a unit `u` (at the floor `u = 2`) of any
commutative ring, ordered where stated (`§2`), with `ℚ` compatibility to `ClassicalTraceFloor`. Zero empirical literals.

-- Ref: [hoefsmit1974] Ch. 2 (seminormal matrices at q = 1 degenerate to S_n transpositions)
-- Ref: [ram1991] Thm. 4.14 (q = 1 character specialisation on Hecke algebras)
-- Ref: [leitner2026] bean qou-zrx2; computations/probes/classical_floor_is_interface_parity_probe.py
-/

namespace QOU.MassTheory

open Equiv Equiv.Perm
open CombinatorialMapEuler
open CycleCountSwap

/-! ## §1. Transposition Multiplicity Parity and Cycle-Merge Induction -/

section CycleMergeParity

/-- An even power of a transposition `swap a b` is the identity permutation. -/
theorem swap_pow_of_even {D : Type*} [DecidableEq D] (a b : D) {m : ℕ} (hm : Even m) :
    (swap a b : Perm D) ^ m = 1 := by
  rcases hm with ⟨k, rfl⟩
  rw [← two_mul, pow_mul]
  have hsq : (swap a b : Perm D) ^ 2 = 1 := by
    rw [sq, swap_mul_self]
  rw [hsq, one_pow]

/-- An odd power of a transposition `swap a b` equals `swap a b`. -/
theorem swap_pow_of_odd {D : Type*} [DecidableEq D] (a b : D) {m : ℕ} (hm : Odd m) :
    (swap a b : Perm D) ^ m = swap a b := by
  rcases hm with ⟨k, rfl⟩
  rw [pow_add, pow_one, swap_pow_of_even a b (even_two_mul k), one_mul]

/-- Right-multiplying `π` by an even-multiplicity interface `(swap a b)^m` preserves `numCycles`. -/
theorem numCycles_mul_swap_pow_of_even {D : Type*} [Fintype D] [DecidableEq D]
    (π : Perm D) (a b : D) {m : ℕ} (hm : Even m) :
    numCycles (π * (swap a b) ^ m) = numCycles π := by
  rw [swap_pow_of_even a b hm, mul_one]

/-- Right-multiplying `π` by an odd-multiplicity interface `(swap a b)^m` whose endpoints lie in
distinct cycles of `π` merges those two cycles, decreasing `numCycles` by `1`. -/
theorem numCycles_mul_swap_pow_of_odd_not_sameCycle {D : Type*} [Fintype D] [DecidableEq D]
    (π : Perm D) {a b : D} {m : ℕ}
    (hm : Odd m) (hdisj : ¬ π.SameCycle a b) :
    numCycles (π * (swap a b) ^ m) + 1 = numCycles π := by
  rw [swap_pow_of_odd a b hm]
  exact numCycles_mul_swap_of_not_sameCycle π hdisj

/-- Sequential composition of `π` with a list of interface specifications `(a, b, m)`, where each
interface contributes `(swap a b)^m` at `q = 1`. -/
def applyInterfaceChain {D : Type*} [DecidableEq D] (π : Perm D) : List (D × D × ℕ) → Perm D
  | [] => π
  | (a, b, m) :: rest => applyInterfaceChain (π * (swap a b) ^ m) rest

/-- Number of interfaces in `L` whose crossing multiplicity `m` is odd. -/
def oddMultiplicityCount {D : Type*} : List (D × D × ℕ) → ℕ
  | [] => 0
  | (_, _, m) :: rest => (if m % 2 = 1 then 1 else 0) + oddMultiplicityCount rest

/-- Chain-merge admissibility: at every odd-multiplicity interface `(a, b, m)`, the endpoints `a`
and `b` lie in distinct cycles of the running permutation (as holds when each odd interface attaches
a fresh nucleon component along the linear chain). Even-multiplicity interfaces carry no cycle
requirement because `(swap a b)^m = 1`. -/
def DisjointInterfaceChain {D : Type*} [DecidableEq D] (π : Perm D) : List (D × D × ℕ) → Prop
  | [] => True
  | (a, b, m) :: rest =>
      (Odd m → ¬ π.SameCycle a b) ∧ DisjointInterfaceChain (π * (swap a b) ^ m) rest

/-- **Cycle-merge parity law (`qou-zrx2` follow-up 5).**
Along any `DisjointInterfaceChain`, the final cycle count plus the number of odd-multiplicity
interfaces equals the initial cycle count:
`numCycles (applyInterfaceChain π L) + oddMultiplicityCount L = numCycles π`. -/
theorem numCycles_applyInterfaceChain_add_odd {D : Type*} [Fintype D] [DecidableEq D]
    (π : Perm D) (L : List (D × D × ℕ))
    (hchain : DisjointInterfaceChain π L) :
    numCycles (applyInterfaceChain π L) + oddMultiplicityCount L = numCycles π := by
  induction L generalizing π with
  | nil =>
      simp [applyInterfaceChain, oddMultiplicityCount]
  | cons hd tl ih =>
      rcases hd with ⟨a, b, m⟩
      rcases hchain with ⟨hstep, hrest⟩
      have hrec := ih (π * (swap a b) ^ m) hrest
      simp only [applyInterfaceChain, oddMultiplicityCount]
      rcases Nat.even_or_odd m with hm | hm
      · have hmod : m % 2 ≠ 1 := by
          have := Nat.even_iff.mp hm
          omega
        rw [if_neg hmod]
        have hcyc := numCycles_mul_swap_pow_of_even π a b hm
        rw [hcyc] at hrec
        omega
      · have hmod : m % 2 = 1 := Nat.odd_iff.mp hm
        rw [if_pos hmod]
        have hcyc := numCycles_mul_swap_pow_of_odd_not_sameCycle π hm (hstep hm)
        omega

/-- **Canonical `m = 1` chain specialisation (`O = A - 1` on `c_free = 2A` cycles).**
When `1 ≤ A`, `numCycles π = 2 * A`, and all `A - 1` chain interfaces have odd multiplicity, the
bound-atom permutation has `A + 1` cycles. -/
theorem numCycles_applyInterfaceChain_canonical {D : Type*} [Fintype D] [DecidableEq D]
    (π : Perm D) (L : List (D × D × ℕ)) {A : ℕ}
    (hA : 1 ≤ A) (hfree : numCycles π = 2 * A)
    (hodd : oddMultiplicityCount L = A - 1)
    (hchain : DisjointInterfaceChain π L) :
    numCycles (applyInterfaceChain π L) = A + 1 := by
  have hsum := numCycles_applyInterfaceChain_add_odd π L hchain
  omega

end CycleMergeParity

/-! ## §2. General Interface-Parity Classical Floor `c₀(A, O) = 2^(-A) · (1 - 2^(-O))` -/

section ParityFloor

variable {R : Type*} [CommRing R]

/-- General interface-parity classical trace floor `u^(-A) * (1 - u^(-O))` for a unit `u` of a commutative ring,
where `A` is the nucleon count and `O` is the count of odd-multiplicity interfaces. The classical floor is the case
`u = 2`, over a ring in which `2` is a unit. -/
def classicalTraceFloorParityUnit (u : Rˣ) (A O : ℤ) : R :=
  ↑(u ^ (-A)) * (1 - ↑(u ^ (-O)))

/-- Expanding the parity product: `u^(-A) * (1 - u^(-O)) = u^(-A) - u^(-(A + O))`. -/
theorem classicalTraceFloorParityUnit_expand (u : Rˣ) (A O : ℤ) :
    classicalTraceFloorParityUnit u A O = ↑(u ^ (-A)) - ↑(u ^ (-(A + O))) := by
  unfold classicalTraceFloorParityUnit
  rw [mul_sub, mul_one, ← Units.val_mul, ← zpow_add, neg_add]

/-- **Bridge to `ClassicalTraceFloor.classicalTraceFloor` over `ℚ`:**
For `c_free = 2A` and `c_atom = 2A - O` on `n = 3A` strands,
`classicalTraceFloor (2A) (2A - O) (3A) = 2^(-A) * (1 - 2^(-O))`. -/
theorem classicalTraceFloor_eq_parity {u : ℚˣ} (hu : (u : ℚ) = 2) (A O : ℤ) :
    classicalTraceFloor (2 * A) (2 * A - O) (3 * A) = classicalTraceFloorParityUnit u A O := by
  unfold classicalTraceFloor
  rw [classicalTraceFloorParityUnit_expand, Units.val_zpow_eq_zpow_val, Units.val_zpow_eq_zpow_val, hu]
  congr 2 <;> omega

/-- **Canonical `m = 1` chain recovery (`O = A - 1`):**
Substituting `O = A - 1` yields `u^(-A) - u^(1 - 2A)`. -/
theorem classicalTraceFloorParityUnit_canonical (u : Rˣ) (A : ℤ) :
    classicalTraceFloorParityUnit u A (A - 1) = ↑(u ^ (-A)) - ↑(u ^ (1 - 2 * A)) := by
  rw [classicalTraceFloorParityUnit_expand, show -(A + (A - 1)) = 1 - 2 * A by omega]

/-- At `O = 0` (either a single nucleon `A = 1` or all-even interface multiplicities), the
classical trace floor vanishes identically. -/
@[simp]
theorem classicalTraceFloorParityUnit_zero_right (u : Rˣ) (A : ℤ) :
    classicalTraceFloorParityUnit u A 0 = 0 := by
  simp [classicalTraceFloorParityUnit]

/-- The floor vanishes iff `u^O = 1`, over every commutative ring. -/
theorem classicalTraceFloorParityUnit_eq_zero_iff_zpow (u : Rˣ) (A O : ℤ) :
    classicalTraceFloorParityUnit u A O = 0 ↔ u ^ O = 1 := by
  rw [classicalTraceFloorParityUnit, Units.mul_right_eq_zero, sub_eq_zero, eq_comm, Units.val_eq_one, zpow_neg,
    inv_eq_one]

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R] {u : Rˣ}

/-- Integer powers of a positive unit are positive. -/
theorem unit_zpow_pos (hu : 0 < (u : R)) (k : ℤ) : 0 < ((u ^ k : Rˣ) : R) := by
  cases k with
  | ofNat n => rw [Int.ofNat_eq_natCast, zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hu n
  | negSucc n =>
    rw [zpow_negSucc, Units.inv_pos, Units.val_pow_eq_pow_val]
    exact pow_pos hu _

/-- Integer powers of a unit greater than `1` are strictly increasing in the exponent. -/
theorem unit_zpow_lt (hu : 1 < (u : R)) {k l : ℤ} (hkl : k < l) : ((u ^ k : Rˣ) : R) < ((u ^ l : Rˣ) : R) := by
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.2 hkl.le)
  have hn0 : n ≠ 0 := by omega
  rw [show l = k + n by omega, zpow_add, Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val]
  exact lt_mul_of_one_lt_right (unit_zpow_pos (one_pos.trans hu) k) (one_lt_pow₀ hu hn0)

/-- **Zero-floor characterisation over any ordered commutative ring (`§7c`), for `1 < u` (in particular `u = 2`):**
`c₀(A, O) = 0 ↔ O = 0`. The classical `ℏ_q⁰` floor vanishes if and only if zero inter-nucleon
interfaces have odd crossing multiplicity. -/
theorem classicalTraceFloorParityUnit_eq_zero_iff (hu : 1 < (u : R)) (A O : ℤ) :
    classicalTraceFloorParityUnit u A O = 0 ↔ O = 0 := by
  rw [classicalTraceFloorParityUnit_eq_zero_iff_zpow]
  refine ⟨fun h => ?_, fun h => by rw [h, zpow_zero]⟩
  rcases lt_trichotomy O 0 with hO | hO | hO
  · exact absurd (h.trans (zpow_zero u).symm ▸ unit_zpow_lt hu hO) (lt_irrefl _)
  · exact hO
  · exact absurd (h.trans (zpow_zero u).symm ▸ unit_zpow_lt hu hO) (lt_irrefl _)

/-- **Strict monotonicity in the odd-interface count `O`:**
Increasing `O` strictly increases `c₀(A, O)` at fixed mass number `A`. -/
theorem classicalTraceFloorParityUnit_strictMono_right (hu : 1 < (u : R)) (A : ℤ) {O₁ O₂ : ℤ} (hO : O₁ < O₂) :
    classicalTraceFloorParityUnit u A O₁ < classicalTraceFloorParityUnit u A O₂ :=
  mul_lt_mul_of_pos_left (sub_lt_sub_left (unit_zpow_lt hu (neg_lt_neg hO)) 1)
    (unit_zpow_pos (one_pos.trans hu) _)

/-- Non-negativity and geometric upper bound `0 ≤ c₀(A, O) < u^(-A)` whenever `0 ≤ O`. -/
theorem classicalTraceFloorParityUnit_bounds (hu : 1 < (u : R)) (A : ℤ) {O : ℤ} (hO : 0 ≤ O) :
    0 ≤ classicalTraceFloorParityUnit u A O ∧ classicalTraceFloorParityUnit u A O < ((u ^ (-A) : Rˣ) : R) := by
  have h0 := one_pos.trans hu
  constructor
  · rcases hO.eq_or_lt with rfl | hO
    · rw [classicalTraceFloorParityUnit_zero_right]
    · rw [← classicalTraceFloorParityUnit_zero_right u A]
      exact (classicalTraceFloorParityUnit_strictMono_right hu A hO).le
  · exact mul_lt_of_lt_one_right (unit_zpow_pos h0 _) (sub_lt_self 1 (unit_zpow_pos h0 _))

end Ordered

end ParityFloor

end QOU.MassTheory
