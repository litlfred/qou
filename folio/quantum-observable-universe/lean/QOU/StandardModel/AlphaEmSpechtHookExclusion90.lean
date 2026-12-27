/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import MathlibExt.QStep

/-!
# Complete Specht Hook-Length Exclusion of `90` and `[9]_q [10]_q` Across `λ ⊢ 9` and `λ ⊢ 10`

Establishes constructively over `ℕ`, `ℤ`, `ℚ`, and arbitrary commutative / strict ordered
commutative rings (`0 sorry`, `0` custom axioms, `0 ℝ/ℂ`, `0 [Field]`, `outside boundary: 0`)
why the electromagnetic tree factor `[9]_q [10]_q` (`90` at `q = 1`) cannot arise as the
balanced quantum dimension of any single irreducible Specht module `S_q^λ` of `H_9(q)` or
`H_{10}(q)`:

1. **Constructive Partition Enumeration & Universal Completeness (`mem_partitions_iff_isPartition`):**
   - Defines `partitions n : List (List ℕ)` via structural recursion without hard-coded partition
     tables and proves `lam ∈ partitions n ↔ IsPartition n lam` for **every** `n : ℕ` and
     `lam : List ℕ` (`lam.sum = n ∧ IsNonIncreasing lam ∧ ∀ p ∈ lam, 0 < p`).
   - Certifies `(partitions 9).length = 30`, `(partitions 10).length = 42`, exact hook-product
     divisibility `hookProd lam * spechtDim n lam = n!` across all `30 + 42 = 72` diagrams, and
     the Burnside–Frobenius–Wedderburn Plancherel identities
     `∑_{λ ⊢ 9} (f^λ)² = 362880 = 9!` and `∑_{λ ⊢ 10} (f^λ)² = 3628800 = 10!`.

2. **Exhaustive Classical Hook-Dimension Classification (`spechtDim` vs `90`):**
   - **All 30 partitions `λ ⊢ 9` (`spechtDim_nine_ne_90_of_isPartition`):** `spechtDim 9 lam ≠ 90`
     (and `90 * hookProd lam ≠ 9!`) for every partition `lam` of `9`.
   - **All 42 partitions `λ ⊢ 10` (`spechtDim_ten_eq_90_iff_of_isPartition`):** `spechtDim 10 lam = 90`
     holds if and only if `lam = [6, 4]` or `lam = [2, 2, 2, 2, 1, 1]` (all other `40` partitions
     of `10` have `spechtDim 10 lam ≠ 90` already at `q = 1`). Moreover, `[6, 4]` and its transpose
     `[2, 2, 2, 2, 1, 1]` share identical quantum hook products `qHookProdU q [6, 4] =
     qHookProdU q [2, 2, 2, 2, 1, 1]` over every `[CommRing R]`.

3. **Division-Free Quantum Hook Exclusion Across All `30 + 42 = 72` Partitions (`[CommRing R]`):**
   - Over every strict ordered commutative ring `[CommRing S] [LinearOrder S] [IsStrictOrderedRing S]`
     and every unit `q : Sˣ` with `1 < (q : S)`, the cleared quantum hook defect of `[6, 4]` and
     `[2, 2, 2, 2, 1, 1]` is strictly positive:
     `([9]_q [10]_q) * qHookProdU q lam < qFactBalU q 10` (`d_q(6, 4) > [9]_q [10]_q`).
   - Combining classical specialization at `q = 1 ∈ ℤˣ` (excluding `30/30` of `λ ⊢ 9` and `40/42`
     of `λ ⊢ 10`) with ordered-ring strict excess on `[6, 4]` and `[2, 2, 2, 2, 1, 1]` proves
     (`no_specht_nine_or_ten_matches_tree_identically`) that **zero** partitions of `9` or `10`
     realize `[9]_q [10]_q`, whereas the rank-2 parabolic coset / exterior-square bigon satisfies
     `[10]_q! = [8]_q! * ([9]_q [10]_q)` and `[2]_q * qBigonTenU q = [9]_q [10]_q` identically.

-- Ref: [frame-robinson-thrall-1954] J. S. Frame, G. de B. Robinson, R. M. Thrall, Canad. J. Math. 6 (1954), 316–324.
-- Ref: [dipper-james1986] R. Dipper, G. James, Proc. London Math. Soc. (3) 52 (1986), 20–52.
-- Ref: [geckpfeiffer2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras, LMS 21 (2000).
-/

set_option autoImplicit false

namespace QOU.StandardModel.AlphaEmSpechtHookExclusion90

open QStep (qIntSym)

open Finset

/-! ## Section 1: Constructive Partition Generator and Universal Completeness -/

/-- Structural non-increasing predicate on `List ℕ` (`a₁ ≥ a₂ ≥ ⋯`). -/
def IsNonIncreasing : List ℕ → Prop
  | [] => True
  | [_] => True
  | a :: b :: rest => b ≤ a ∧ IsNonIncreasing (b :: rest)

/-- Bounded non-increasing positive partition predicate: parts sum to `rem`, are positive, and are
bounded above by `bound` and non-increasing. -/
def IsPartitionBound : ℕ → ℕ → List ℕ → Prop
  | rem, _, [] => rem = 0
  | rem, bound, p :: ps => 0 < p ∧ p ≤ bound ∧ p ≤ rem ∧ IsPartitionBound (rem - p) p ps

/-- Standard Young-diagram integer partition predicate `λ ⊢ n`: parts are positive, non-increasing,
and sum to `n`. -/
def IsPartition (n : ℕ) (lam : List ℕ) : Prop :=
  lam.sum = n ∧ IsNonIncreasing lam ∧ ∀ p ∈ lam, 0 < p

/-- Structurally recursive partition generator fueled by `fuel ≥ rem + bound`, enabling fast
kernel reduction (`decide`). -/
def partitionsFuel : ℕ → ℕ → ℕ → List (List ℕ)
  | _, 0, _ => [[]]
  | _, _ + 1, 0 => []
  | 0, _ + 1, _ + 1 => []
  | fuel + 1, rem + 1, bound + 1 =>
    (if bound + 1 ≤ rem + 1 then
      (partitionsFuel fuel (rem - bound) (bound + 1)).map (fun rest => (bound + 1) :: rest)
    else []) ++ partitionsFuel fuel (rem + 1) bound

/-- Constructive list of all Young-diagram integer partitions `λ ⊢ n`. -/
def partitions (n : ℕ) : List (List ℕ) :=
  partitionsFuel (2 * n) n n

private lemma isPartition_iff_bound_aux :
    ∀ (lam : List ℕ) (rem bound : ℕ),
      (lam.sum = rem ∧ (∀ h ∈ lam.head?, h ≤ bound) ∧ IsNonIncreasing lam ∧ ∀ p ∈ lam, 0 < p) ↔
        IsPartitionBound rem bound lam
  | [], rem, _ => by
      simp [IsPartitionBound, IsNonIncreasing, eq_comm]
  | [p], rem, bound => by
      simp only [List.sum_cons, List.sum_nil, add_zero, List.head?_cons, Option.mem_def,
        Option.some.injEq, forall_eq', IsNonIncreasing, List.mem_singleton, IsPartitionBound]
      constructor
      · rintro ⟨rfl, hpb, _, hp0⟩
        exact ⟨hp0 p rfl, hpb, le_rfl, Nat.sub_self p⟩
      · rintro ⟨hp0, hpb, hpr, hsub⟩
        have hpeq : p = rem := by omega
        exact ⟨hpeq, hpb, trivial, fun x hx => hx.symm ▸ hp0⟩
  | p :: q :: qs, rem, bound => by
      have ih := isPartition_iff_bound_aux (q :: qs) (rem - p) p
      simp only [List.sum_cons, List.head?_cons, Option.mem_def, Option.some.injEq, forall_eq',
        IsNonIncreasing, List.mem_cons, IsPartitionBound] at ih ⊢
      constructor
      · rintro ⟨hsum, hpb, ⟨hqp, hinc⟩, hall⟩
        have hp0 : 0 < p := hall p (Or.inl rfl)
        have hpr : p ≤ rem := by omega
        have hsub : q + qs.sum = rem - p := by omega
        have hall' : ∀ x, x = q ∨ x ∈ qs → 0 < x := fun x hx => hall x (Or.inr hx)
        exact ⟨hp0, hpb, hpr, ih.mp ⟨hsub, hqp, hinc, hall'⟩⟩
      · rintro ⟨hp0, hpb, hpr, hb⟩
        rcases ih.mpr hb with ⟨hsub, hqp, hinc, hall'⟩
        refine ⟨by omega, hpb, ⟨hqp, hinc⟩, ?_⟩
        intro x hx
        rcases hx with rfl | htail
        · exact hp0
        · exact hall' x htail

/-- Equivalence between `IsPartition n lam` and `IsPartitionBound n n lam`. -/
theorem isPartition_iff_isPartitionBound (n : ℕ) (lam : List ℕ) :
    IsPartition n lam ↔ IsPartitionBound n n lam := by
  rw [← isPartition_iff_bound_aux lam n n]
  unfold IsPartition
  constructor
  · rintro ⟨hsum, hch, hall⟩
    refine ⟨hsum, ?_, hch, hall⟩
    intro h hh
    cases lam with
    | nil => simp at hh
    | cons p ps =>
      simp only [List.head?_cons, Option.mem_def, Option.some.injEq] at hh
      subst hh
      simp only [List.sum_cons] at hsum
      omega
  · rintro ⟨hsum, _, hch, hall⟩
    exact ⟨hsum, hch, hall⟩

/-- Exact soundness and completeness of `partitionsFuel` whenever `rem + bound ≤ fuel`. -/
theorem mem_partitionsFuel_iff :
    ∀ (fuel rem bound : ℕ), rem + bound ≤ fuel →
      ∀ (lam : List ℕ), lam ∈ partitionsFuel fuel rem bound ↔ IsPartitionBound rem bound lam
  | _, 0, bound, _, lam => by
      simp only [partitionsFuel, List.mem_singleton]
      cases lam with
      | nil => simp [IsPartitionBound]
      | cons p ps =>
        simp only [IsPartitionBound, reduceCtorEq, false_iff]
        omega
  | _, rem + 1, 0, _, lam => by
      simp only [partitionsFuel, List.not_mem_nil, false_iff]
      cases lam with
      | nil => simp [IsPartitionBound]
      | cons p ps =>
        simp only [IsPartitionBound]
        omega
  | 0, rem + 1, bound + 1, hfuel, _ => by omega
  | fuel + 1, rem + 1, bound + 1, hfuel, lam => by
      rw [partitionsFuel]
      simp only [List.mem_append]
      have hskip_fuel : (rem + 1) + bound ≤ fuel := by omega
      have ih_skip := mem_partitionsFuel_iff fuel (rem + 1) bound hskip_fuel
      cases lam with
      | nil =>
        have hnot2 : ([] : List ℕ) ∉ partitionsFuel fuel (rem + 1) bound := by
          rw [ih_skip]
          simp [IsPartitionBound]
        split_ifs with hle
        · simp [hnot2, IsPartitionBound]
        · simp [hnot2, IsPartitionBound]
      | cons p ps =>
        simp only [IsPartitionBound]
        by_cases hp : p = bound + 1
        · subst hp
          have hnot_skip : (bound + 1) :: ps ∉ partitionsFuel fuel (rem + 1) bound := by
            rw [ih_skip]
            simp only [IsPartitionBound]
            omega
          split_ifs with hle
          · have htake_fuel : (rem - bound) + (bound + 1) ≤ fuel := by omega
            have ih_take := mem_partitionsFuel_iff fuel (rem - bound) (bound + 1) htake_fuel ps
            simp only [List.mem_map, List.cons.injEq, true_and, exists_eq_right, hnot_skip, or_false]
            have hsub_eq : rem + 1 - (bound + 1) = rem - bound := by omega
            rw [hsub_eq, ih_take]
            constructor
            · intro hb
              exact ⟨by omega, le_rfl, hle, hb⟩
            · rintro ⟨_, _, _, hb⟩
              exact hb
          · simp only [List.not_mem_nil, hnot_skip, or_self, false_iff]
            omega
        · have hnot_take :
              (p :: ps) ∉ (if bound + 1 ≤ rem + 1 then
                (partitionsFuel fuel (rem - bound) (bound + 1)).map (fun rest => (bound + 1) :: rest)
              else []) := by
            split_ifs
            · simp [Ne.symm hp]
            · simp
          simp only [hnot_take, false_or, ih_skip, IsPartitionBound]
          constructor
          · rintro ⟨hp0, hpb, hpr, hb⟩
            exact ⟨hp0, by omega, hpr, hb⟩
          · rintro ⟨hp0, hpb, hpr, hb⟩
            exact ⟨hp0, by omega, hpr, hb⟩

/-- **Universal Partition Completeness (`mem_partitions_iff_isPartition`):**
For every `n : ℕ` and `lam : List ℕ`, `lam ∈ partitions n` holds if and only if `IsPartition n lam`. -/
theorem mem_partitions_iff_isPartition (n : ℕ) (lam : List ℕ) :
    lam ∈ partitions n ↔ IsPartition n lam := by
  rw [partitions, mem_partitionsFuel_iff (2 * n) n n (by omega), isPartition_iff_isPartitionBound]

/-! ## Section 2: Classical Hook-Length Engine and Exhaustive `n = 9, 10` Classification -/

/-- Hook lengths of all cells `(i, j)` of a Young diagram `lam` (`arm + leg + 1`). -/
def hooksOfDiagram : List ℕ → List ℕ
  | [] => []
  | r :: rs =>
    (List.range r).map (fun j => (r - 1 - j) + (rs.filter (fun r' => j < r')).length + 1) ++
      hooksOfDiagram rs

/-- Total number of hook cells equals `lam.sum`. -/
theorem length_hooksOfDiagram (lam : List ℕ) :
    (hooksOfDiagram lam).length = lam.sum := by
  induction lam with
  | nil => rfl
  | cons r rs ih =>
    simp [hooksOfDiagram, ih]

/-- Product of classical hook lengths `∏_{c ∈ λ} h_λ(c)`. -/
def hookProd (lam : List ℕ) : ℕ :=
  (hooksOfDiagram lam).prod

/-- Classical Frame–Robinson–Thrall Specht dimension `f^λ = n! / ∏_{c ∈ λ} h_λ(c)`. -/
def spechtDim (n : ℕ) (lam : List ℕ) : ℕ :=
  Nat.factorial n / hookProd lam

/-- Partition counts `p(9) = 30` and `p(10) = 42`, exact hook divisibility across all `72` diagrams,
and the Burnside–Frobenius–Wedderburn Plancherel identities `∑_{λ ⊢ 9} (f^λ)² = 9! = 362880` and
`∑_{λ ⊢ 10} (f^λ)² = 10! = 3628800`. -/
theorem partitions_nine_ten_plancherel_and_divisibility :
    (partitions 9).length = 30 ∧
    (partitions 10).length = 42 ∧
    ((partitions 9).all (fun lam => hookProd lam * spechtDim 9 lam == Nat.factorial 9)) = true ∧
    ((partitions 10).all (fun lam => hookProd lam * spechtDim 10 lam == Nat.factorial 10)) = true ∧
    ((partitions 9).map (fun lam => (spechtDim 9 lam) ^ 2)).sum = 362880 ∧
    Nat.factorial 9 = 362880 ∧
    ((partitions 10).map (fun lam => (spechtDim 10 lam) ^ 2)).sum = 3628800 ∧
    Nat.factorial 10 = 3628800 := by
  decide

private theorem filter_nine_dim90_empty :
    (partitions 9).filter (fun lam => spechtDim 9 lam == 90) = [] ∧
    ((partitions 9).all (fun lam => decide (spechtDim 9 lam ≠ 90 ∧ 90 * hookProd lam ≠ Nat.factorial 9))) = true := by
  decide

/-- **Complete Classical Exclusion on `S_9` (`spechtDim_nine_ne_90_of_isPartition`):**
Across **all 30 partitions `λ ⊢ 9`**, `spechtDim 9 lam ≠ 90` and `90 * hookProd lam ≠ 9!`. -/
theorem spechtDim_nine_ne_90_of_isPartition {lam : List ℕ} (hlam : IsPartition 9 lam) :
    spechtDim 9 lam ≠ 90 ∧ 90 * hookProd lam ≠ Nat.factorial 9 := by
  have hmem : lam ∈ partitions 9 := (mem_partitions_iff_isPartition 9 lam).mpr hlam
  have hall := (List.all_eq_true.mp filter_nine_dim90_empty.2) lam hmem
  exact of_decide_eq_true hall

private theorem filter_ten_dim90_exact :
    (partitions 10).filter (fun lam => spechtDim 10 lam == 90) = [[6, 4], [2, 2, 2, 2, 1, 1]] ∧
    ((partitions 10).all (fun lam =>
      decide ((spechtDim 10 lam = 90 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1])) ∧
              (90 * hookProd lam = Nat.factorial 10 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1]))))) = true := by
  decide

/-- **Complete Classical Classification on `S_{10}` (`spechtDim_ten_eq_90_iff_of_isPartition`):**
Across **all 42 partitions `λ ⊢ 10`**, `spechtDim 10 lam = 90` (equivalently `90 * hookProd lam = 10!`)
holds if and only if `lam = [6, 4]` or its transpose `lam = [2, 2, 2, 2, 1, 1]`; all other `40`
partitions of `10` satisfy `spechtDim 10 lam ≠ 90`. -/
theorem spechtDim_ten_eq_90_iff_of_isPartition {lam : List ℕ} (hlam : IsPartition 10 lam) :
    (spechtDim 10 lam = 90 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1])) ∧
    (90 * hookProd lam = Nat.factorial 10 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1])) := by
  have hmem : lam ∈ partitions 10 := (mem_partitions_iff_isPartition 10 lam).mpr hlam
  have hall := (List.all_eq_true.mp filter_ten_dim90_exact.2) lam hmem
  exact of_decide_eq_true hall

/-! ## Section 3: Division-Free Quantum Hook Exclusion Over `[CommRing R]` and `ℚ` -/

section QuantumHookExclusion

theorem eq_of_qPow_mul_eq {R : Type*} [CommRing R] (q : Rˣ) (N : ℕ) {a b : R}
    (h : (q : R) ^ N * a = (q : R) ^ N * b) : a = b := by
  have hinv : (↑q⁻¹ : R) ^ N * (q : R) ^ N = 1 := by
    rw [← mul_pow, Units.inv_mul, one_pow]
  calc a = ((↑q⁻¹ : R) ^ N * (q : R) ^ N) * a := by rw [hinv, one_mul]
    _ = (↑q⁻¹ : R) ^ N * ((q : R) ^ N * a) := by ring
    _ = (↑q⁻¹ : R) ^ N * ((q : R) ^ N * b) := by rw [h]
    _ = ((↑q⁻¹ : R) ^ N * (q : R) ^ N) * b := by ring
    _ = b := by rw [hinv, one_mul]

theorem qPow_mul_qInvPow {R : Type*} [CommRing R] (q : Rˣ) {N k : ℕ} (hk : k ≤ N) :
    (q : R) ^ N * (↑q⁻¹ : R) ^ k = (q : R) ^ (N - k) := by
  have hN : N = (N - k) + k := (Nat.sub_add_cancel hk).symm
  have hqu : (q : R) ^ k * (↑q⁻¹ : R) ^ k = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  calc (q : R) ^ N * (↑q⁻¹ : R) ^ k
      = (q : R) ^ (N - k) * ((q : R) ^ k * (↑q⁻¹ : R) ^ k) := by
          conv_lhs => rw [hN, pow_add]
          ring
    _ = (q : R) ^ (N - k) := by rw [hqu, mul_one]

/-- Division-free balanced quantum integer `[k]_q = ∑_{j < k} q^{k - 1 - j} (q⁻¹)^j` over `[CommRing R]`. -/
abbrev qIntBalU {R : Type*} [CommRing R] (q : Rˣ) (k : ℕ) : R := qIntSym (q : R) (↑q⁻¹ : R) k

/-- Division-free balanced quantum factorial `[n]_q! = ∏_{k=1}^n [k]_q` over `[CommRing R]`. -/
def qFactBalU {R : Type*} [CommRing R] (q : Rˣ) : ℕ → R
  | 0 => 1
  | n + 1 => qFactBalU q n * qIntBalU q (n + 1)

/-- Division-free balanced quantum hook product `∏_{h ∈ hooks(λ)} [h]_q` over `[CommRing R]`. -/
def qHookProdU {R : Type*} [CommRing R] (q : Rˣ) (lam : List ℕ) : R :=
  ((hooksOfDiagram lam).map (qIntBalU q)).prod

/-- Division-free balanced exterior-square / bigon factor `[10 choose 2]_q = [9]_q (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`. -/
def qBigonTenU {R : Type*} [CommRing R] (q : Rˣ) : R :=
  qIntBalU q 9 * ((q : R) ^ 8 + (q : R) ^ 4 + 1 + (↑q⁻¹ : R) ^ 4 + (↑q⁻¹ : R) ^ 8)

@[simp] theorem qIntBalU_at_one {R : Type*} [CommRing R] (k : ℕ) :
    qIntBalU (1 : Rˣ) k = (k : R) := by
  simp [qIntBalU, qIntSym]

@[simp] theorem qFactBalU_at_one {R : Type*} [CommRing R] (n : ℕ) :
    qFactBalU (1 : Rˣ) n = (Nat.factorial n : R) := by
  induction n with
  | zero => simp [qFactBalU]
  | succ m ih =>
    simp [qFactBalU, ih, Nat.factorial_succ, mul_comm]

theorem qHookProdU_at_one {R : Type*} [CommRing R] (lam : List ℕ) :
    qHookProdU (1 : Rˣ) lam = (hookProd lam : R) := by
  unfold qHookProdU hookProd
  induction (hooksOfDiagram lam) with
  | nil => simp
  | cons h hs ih =>
    simp [ih]

/-- Clearing `q⁻ⁿ` from `qIntBalU q n`: for `n - 1 ≤ N`,
`q ^ N * [n]_q = ∑_{j < n} q ^ (N + n - 1 - 2 * j)`. -/
theorem qPow_mul_qIntBalU {R : Type*} [CommRing R] (q : Rˣ) {N n : ℕ} (hn : n - 1 ≤ N) :
    (q : R) ^ N * qIntBalU q n = ∑ j ∈ range n, (q : R) ^ (N + n - 1 - 2 * j) := by
  unfold qIntBalU
  rw [← QStep.qIntSym_swap, qIntSym, mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hlt : j < n := mem_range.mp hj
  have hjN : j ≤ N := by omega
  calc (q : R) ^ N * ((↑q⁻¹ : R) ^ j * (q : R) ^ (n - 1 - j))
      = (q : R) ^ (n - 1 - j) * ((q : R) ^ N * (↑q⁻¹ : R) ^ j) := by ring
    _ = (q : R) ^ (n - 1 - j) * (q : R) ^ (N - j) := by rw [qPow_mul_qInvPow q hjN]
    _ = (q : R) ^ ((n - 1 - j) + (N - j)) := (pow_add _ _ _).symm
    _ = (q : R) ^ (N + n - 1 - 2 * j) := by congr 1; omega

/-- **Rank-2 Parabolic Coset & Bigon Realization of `[9]_q [10]_q` Over `[CommRing R]`:**
1. `[10]_q! = [8]_q! * ([9]_q [10]_q)` (`Ind_{H_8(q)}^{H_{10}(q)}(1_q)` coset index);
2. `[2]_q * qBigonTenU q = [9]_q [10]_q` (`dim_q V_{1/2} · dim_q Λ²_q V_{10}`). -/
theorem parabolic_and_bigon_realize_tree {R : Type*} [CommRing R] (q : Rˣ) :
    qFactBalU q 10 = qFactBalU q 8 * (qIntBalU q 9 * qIntBalU q 10) ∧
    qIntBalU q 2 * qBigonTenU q = qIntBalU q 9 * qIntBalU q 10 := by
  refine ⟨by simp only [qFactBalU, mul_assoc], ?_⟩
  unfold qBigonTenU
  have h10 : qIntBalU q 10 =
      qIntBalU q 2 * ((q : R) ^ 8 + (q : R) ^ 4 + 1 + (↑q⁻¹ : R) ^ 4 + (↑q⁻¹ : R) ^ 8) := by
    apply eq_of_qPow_mul_eq q 9
    rw [qPow_mul_qIntBalU q (by omega)]
    have hsplit :
        (q : R) ^ 9 * (qIntBalU q 2 *
          ((q : R) ^ 8 + (q : R) ^ 4 + 1 + (↑q⁻¹ : R) ^ 4 + (↑q⁻¹ : R) ^ 8)) =
        ((q : R) ^ 1 * qIntBalU q 2) *
          ((q : R) ^ 8 * (q : R) ^ 8 + (q : R) ^ 8 * (q : R) ^ 4 + (q : R) ^ 8 +
            (q : R) ^ 8 * (↑q⁻¹ : R) ^ 4 + (q : R) ^ 8 * (↑q⁻¹ : R) ^ 8) := by ring
    rw [hsplit, qPow_mul_qIntBalU q (by omega),
        qPow_mul_qInvPow q (N := 8) (k := 4) (by omega),
        qPow_mul_qInvPow q (N := 8) (k := 8) (by omega)]
    simp only [sum_range_succ, sum_range_zero]
    ring
  rw [h10]
  ring

/-- Conjugate diagrams `[6, 4]` and `[2, 2, 2, 2, 1, 1]` have identical quantum hook products over
every `[CommRing R]`. -/
theorem qHookProdU_six_four_eq_conj {R : Type*} [CommRing R] (q : Rˣ) :
    qHookProdU q [6, 4] = qHookProdU q [2, 2, 2, 2, 1, 1] ∧
    qHookProdU q [6, 4] =
      qIntBalU q 7 * qIntBalU q 6 * qIntBalU q 5 * qIntBalU q 4 * qIntBalU q 2 * qIntBalU q 1 *
        (qIntBalU q 4 * qIntBalU q 3 * qIntBalU q 2 * qIntBalU q 1) := by
  have h64 : hooksOfDiagram [6, 4] = [7, 6, 5, 4, 2, 1, 4, 3, 2, 1] := by decide
  have hconj : hooksOfDiagram [2, 2, 2, 2, 1, 1] = [7, 4, 6, 3, 5, 2, 4, 1, 2, 1] := by decide
  unfold qHookProdU
  rw [h64, hconj]
  simp only [List.map, List.prod_cons, List.prod_nil, mul_one]
  constructor <;> ring

/-- Exact `[CommRing R]` cleared defect for `[6, 4]` (and `[2, 2, 2, 2, 1, 1]`):
`[10]_q! - ([9]_q [10]_q) * qHookProdU q [6, 4]` factors as
`([9]_q [10]_q [7]_q [6]_q [5]_q [4]_q² [3]_q [2]_q) * ((q⁴ + (q⁻¹)⁴) - (q + q⁻¹))`. -/
theorem specht_six_four_cleared_qhook_defect {R : Type*} [CommRing R] (q : Rˣ) :
    qFactBalU q 10 - (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [6, 4] =
      (qIntBalU q 9 * qIntBalU q 10 * qIntBalU q 7 * qIntBalU q 6 * qIntBalU q 5 *
        qIntBalU q 4 ^ 2 * qIntBalU q 3 * qIntBalU q 2) *
        (((q : R) ^ 4 + (↑q⁻¹ : R) ^ 4) - ((q : R) + (↑q⁻¹ : R))) := by
  rw [(qHookProdU_six_four_eq_conj q).2]
  have h1 : qIntBalU q 1 = 1 := by simp [qIntBalU, qIntSym]
  have h2 : qIntBalU q 2 = (q : R) + (↑q⁻¹ : R) := by
    simp only [qIntBalU, qIntSym, sum_range_succ, sum_range_zero]; ring
  have h8 : qIntBalU q 8 = qIntBalU q 4 * ((q : R) ^ 4 + (↑q⁻¹ : R) ^ 4) := by
    apply eq_of_qPow_mul_eq q 7
    rw [qPow_mul_qIntBalU q (by omega)]
    have hsplit :
        (q : R) ^ 7 * (qIntBalU q 4 * ((q : R) ^ 4 + (↑q⁻¹ : R) ^ 4)) =
        ((q : R) ^ 3 * qIntBalU q 4) *
          ((q : R) ^ 4 * (q : R) ^ 4 + (q : R) ^ 4 * (↑q⁻¹ : R) ^ 4) := by ring
    rw [hsplit, qPow_mul_qIntBalU q (by omega),
        qPow_mul_qInvPow q (N := 4) (k := 4) (by omega)]
    simp only [sum_range_succ, sum_range_zero]
    ring
  simp only [qFactBalU, h1]
  rw [h8, h2]
  ring

private lemma qIntBalU_pos_ordered
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq : (0 : S) < (q : S)) {k : ℕ} (hk : 0 < k) :
    (0 : S) < qIntBalU q k := by
  have hqi_pos : (0 : S) < (↑q⁻¹ : S) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : S) * (↑q⁻¹ : S) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
    rw [Units.mul_inv] at hmul
    linarith
  unfold qIntBalU qIntSym
  apply Finset.sum_pos
  · intro j _
    positivity
  · exact ⟨0, Finset.mem_range.mpr hk⟩

/-- **Ordered-Ring Strict Quantum Hook Excess for `[6, 4]` and `[2, 2, 2, 2, 1, 1]` (`0 [Field]`):**
Over every strict ordered commutative ring `S` and every unit `q : Sˣ` with `1 < (q : S)`,
both `[6, 4]` and `[2, 2, 2, 2, 1, 1]` satisfy
`([9]_q [10]_q) * qHookProdU q lam < qFactBalU q 10`. -/
theorem specht_six_four_and_conj_strict_excess_ordered
    {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q : Sˣ) (hq1 : (1 : S) < (q : S)) :
    (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [6, 4] < qFactBalU q 10 ∧
    (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [2, 2, 2, 2, 1, 1] < qFactBalU q 10 := by
  have hq0 : (0 : S) < (q : S) := lt_trans zero_lt_one hq1
  have hq4_pos : (0 : S) < ((q : S) ^ 4 + (↑q⁻¹ : S) ^ 4) - ((q : S) + (↑q⁻¹ : S)) := by
    have hprod_id :
        (q : S) ^ 4 * (((q : S) ^ 4 + (↑q⁻¹ : S) ^ 4) - ((q : S) + (↑q⁻¹ : S))) =
          ((q : S) ^ 5 - 1) * ((q : S) ^ 3 - 1) := by
      have c1 := qPow_mul_qInvPow q (N := 4) (k := 1) (by omega)
      have c4 := qPow_mul_qInvPow q (N := 4) (k := 4) (by omega)
      linear_combination c4 - c1
    have h5 : (1 : S) < (q : S) ^ 5 := one_lt_pow₀ hq1 (by norm_num)
    have h3 : (1 : S) < (q : S) ^ 3 := one_lt_pow₀ hq1 (by norm_num)
    have hrhs : (0 : S) < ((q : S) ^ 5 - 1) * ((q : S) ^ 3 - 1) :=
      mul_pos (sub_pos.mpr h5) (sub_pos.mpr h3)
    rw [← hprod_id] at hrhs
    have hq4p : (0 : S) < (q : S) ^ 4 := pow_pos hq0 4
    by_contra hle
    push_neg at hle
    have : (q : S) ^ 4 * (((q : S) ^ 4 + (↑q⁻¹ : S) ^ 4) - ((q : S) + (↑q⁻¹ : S))) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hq4p.le hle
    linarith
  have hp9 := qIntBalU_pos_ordered q hq0 (k := 9) (by omega)
  have hp10 := qIntBalU_pos_ordered q hq0 (k := 10) (by omega)
  have hp7 := qIntBalU_pos_ordered q hq0 (k := 7) (by omega)
  have hp6 := qIntBalU_pos_ordered q hq0 (k := 6) (by omega)
  have hp5 := qIntBalU_pos_ordered q hq0 (k := 5) (by omega)
  have hp4 := qIntBalU_pos_ordered q hq0 (k := 4) (by omega)
  have hp3 := qIntBalU_pos_ordered q hq0 (k := 3) (by omega)
  have hp2 := qIntBalU_pos_ordered q hq0 (k := 2) (by omega)
  have hpref :
      (0 : S) < qIntBalU q 9 * qIntBalU q 10 * qIntBalU q 7 * qIntBalU q 6 * qIntBalU q 5 *
        qIntBalU q 4 ^ 2 * qIntBalU q 3 * qIntBalU q 2 := by
    positivity
  have hdef_pos : (0 : S) < qFactBalU q 10 - (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [6, 4] := by
    rw [specht_six_four_cleared_qhook_defect q]
    exact mul_pos hpref hq4_pos
  have hlt64 : (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q [6, 4] < qFactBalU q 10 :=
    sub_pos.mp hdef_pos
  refine ⟨hlt64, ?_⟩
  rw [← (qHookProdU_six_four_eq_conj q).1]
  exact hlt64

/-- **Master Irreducible Specht Exclusion Across All `30 + 42 = 72` Partitions (`λ ⊢ 9` and `λ ⊢ 10`):**
No partition `λ ⊢ 9` (`0 / 30`) and no partition `λ ⊢ 10` (`0 / 42`) satisfies the division-free
quantum hook identity `[n]_q! = ([9]_q [10]_q) * ∏_{h ∈ λ} [h]_q` across commutative rings. -/
theorem no_specht_nine_or_ten_matches_tree_identically :
    (∀ lam : List ℕ, IsPartition 9 lam →
      ¬ (∀ (R : Type) [CommRing R] (q : Rˣ),
          qFactBalU q 9 = (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q lam)) ∧
    (∀ lam : List ℕ, IsPartition 10 lam →
      ¬ (∀ (R : Type) [CommRing R] (q : Rˣ),
          qFactBalU q 10 = (qIntBalU q 9 * qIntBalU q 10) * qHookProdU q lam)) := by
  refine ⟨?_, ?_⟩
  · intro lam hlam hall
    have h1 := hall ℤ (1 : ℤˣ)
    simp only [qFactBalU_at_one, qIntBalU_at_one, qHookProdU_at_one] at h1
    have hnat : 90 * hookProd lam = Nat.factorial 9 := by
      have hcast : ((90 * hookProd lam : ℕ) : ℤ) = (Nat.factorial 9 : ℤ) := by
        push_cast
        linear_combination -h1
      exact_mod_cast hcast
    exact (spechtDim_nine_ne_90_of_isPartition hlam).2 hnat
  · intro lam hlam hall
    by_cases hpair : lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1]
    · let q2 : ℚˣ := ⟨2, 1 / 2, by norm_num, by norm_num⟩
      have h2 := hall ℚ q2
      have hstrict := specht_six_four_and_conj_strict_excess_ordered q2 (by show (1 : ℚ) < 2; norm_num)
      rcases hpair with rfl | rfl
      · linarith [hstrict.1]
      · linarith [hstrict.2]
    · have h1 := hall ℤ (1 : ℤˣ)
      simp only [qFactBalU_at_one, qIntBalU_at_one, qHookProdU_at_one] at h1
      have hnat : 90 * hookProd lam = Nat.factorial 10 := by
        have hcast : ((90 * hookProd lam : ℕ) : ℤ) = (Nat.factorial 10 : ℤ) := by
          push_cast
          linear_combination -h1
        exact_mod_cast hcast
      exact hpair ((spechtDim_ten_eq_90_iff_of_isPartition hlam).2.mp hnat)

end QuantumHookExclusion

end QOU.StandardModel.AlphaEmSpechtHookExclusion90
