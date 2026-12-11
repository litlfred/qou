/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Ring

/-!
# Simplicial `K_4` Cavity & Four-Row Jucys–Murphy `2 k (k - 4)` Topological Regime Boundary (`qou-w5n2`)

Stage-`T2` pre-fibre formalisation (`pre-transcription-audit.py --check` -> Stage `T2`, `0`
violations: `0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0 [Field]`, `0 field_simp`,
`0 classical`, `0 Matrix`, `0 ModuleCat`, pure `ℕ`, `ℤ`, and generic `[CommRing R]`) proving that
the two nuclear light-to-bulk regime boundaries (`A ∈ {2, 3}` vs `4 ≤ A ≤ 16` vs `17 ≤ A`) are
uniquely determined by exact simplicial and four-row Wigner–Hecke Jucys–Murphy invariants with zero
hand-picked mass-number cutoffs:

1. **Simplicial `K_4` Tetrahedral Threshold (`twoSimplicialEdges` & `few_body_no_k4_cavity_iff`):**
   On the complete `A`-nucleon graph `K_A`, twice the edge count `2 E(K_A) = A (A - 1)` is strictly
   below `2 E(K_4) = 12` (equivalently, `K_A` contains zero `K_4` 3-simplices, `A (A - 1) (A - 2) (A - 3) = 0`)
   for `A ≥ 2` if and only if `A = 2 ∨ A = 3` (`K_2` deuteron and `K_3 = ∂Δ²` triton/helion).
2. **Four-Row `[k, k, k, k]` Jucys–Murphy `2 k (k - 4)` Sign Reversal (`rect4RowContentSum_factored`,
   `rect4RowContentSum_eq_double_finset_sum`, & `rect4Row_unique_positive_transition`):**
   The classical Jucys–Murphy cell-content sum `∑_{r=0}^3 ∑_{c=0}^{k-1} (c - r)` on the
   `α`-conjugate four-row rectangular Young diagram `[k, k, k, k]` (`A = 4 k`) factors identically
   as `2 k (k - 4)` over `ℤ` and over any `[CommRing R]`. For `k > 0`, it is strictly negative iff
   `k ∈ {1, 2, 3}` (`A ∈ {4, 8, 12}`), vanishes uniquely at `k = 4` (`A = 16`, `${}^{16}\mathrm{O}`
   stella octangula / `K_4`-of-`K_4` closure), and becomes strictly positive iff `k > 4`.
3. **Balanced Four-Row Supermultiplet Content Across All Mass Numbers `A : ℕ`
   (`balancedFourRowContentTwo` & `balancedFourRowContentTwo_pos_iff_seventeen_le`):**
   Filling `A` nucleons into the canonical balanced four-row `SU(4)` spin–isospin diagram
   `n_r(A) = ⌊(A + 3 - r) / 4⌋` (`r ∈ {0, 1, 2, 3}`, satisfying `n_0 + n_1 + n_2 + n_3 = A` for all
   `A`), twice the total content `C_4^(2)(A) = ∑_{r=0}^3 n_r(A) (n_r(A) - 1 - 2 r)` agrees with
   `2 * rect4RowContentSum k` at `A = 4 k`, satisfies `C_4^(2)(A) ≤ 0` for every `A ≤ 16`, and satisfies
   `0 < C_4^(2)(A) ↔ 17 ≤ A` for every `A : ℕ` — deriving the exact `A = 16 / 17` phase transition
   without any numerical cutoff parameter.
4. **Topological Three-Regime Classifier (`NuclearTopologicalPhase` & `classifyNuclearPhase`):**
   Routes every `A ≥ 2` uniquely and exhaustively from `(2 E(K_A) < 2 E(K_4), C_4^(2)(A) ≤ 0)` into
   `openFewBodyK2K3` (`A ∈ {2, 3}`), `ikedaAlphaPolyhedra` (`4 ≤ A ≤ 16`), or `bulkFccHoneycomb`
   (`17 ≤ A`).

-- Ref: [wigner1937] E. Wigner, Phys. Rev. 51 (1937) 106–119.
-- Ref: [ikeda-takigawa-horiuchi1968] K. Ikeda, N. Takigawa, H. Horiuchi, Prog. Theor. Phys. Suppl. E68 (1968) 464–475.
-- Ref: [murphy1992] G. E. Murphy, J. Algebra 152 (1992) 492–513.
-- Ref: [cherednik1992] I. Cherednik, Duke Math. J. 68 (1992) 171–187.
-- Ref: [saito1969] S. Saito, Prog. Theor. Phys. 41 (1969) 705–722.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SimplicialRegimeBoundary

open Finset

/-! ## §1. Simplicial `K_4` Cavity Threshold on Complete `A`-Body Graphs `K_A` -/

/-- Twice the 1-simplex (pair-bond) count `2 E(K_A) = A (A - 1)` of the `A`-nucleon graph `K_A`.
A single closed `K_4` tetrahedron has `2 E(K_4) = 4 * 3 = 12`. -/
def twoSimplicialEdges (A : ℕ) : ℕ :=
  A * (A - 1)

/-- Ordered 3-simplex product `24 * T(K_A) = A (A - 1) (A - 2) (A - 3)`, vanishing iff zero `K_4`
tetrahedra exist on `A` vertices. -/
def twentyFourSimplicialTets (A : ℕ) : ℕ :=
  A * (A - 1) * (A - 2) * (A - 3)

/-- `twoSimplicialEdges 4 = 12` (`E(K_4) = 6` edges in a closed α-tetrahedron). -/
theorem twoSimplicialEdges_four : twoSimplicialEdges 4 = 12 := rfl

/-- Over `ℕ`, `2 E(K_A) < 2 E(K_4) = 12` holds if and only if `A ∈ {0, 1, 2, 3}`. -/
theorem twoSimplicialEdges_lt_twelve_iff (A : ℕ) :
    twoSimplicialEdges A < 12 ↔ A = 0 ∨ A = 1 ∨ A = 2 ∨ A = 3 := by
  unfold twoSimplicialEdges
  rcases lt_or_ge A 4 with hlt | hge
  · constructor
    · intro _; omega
    · intro h
      rcases h with rfl | rfl | rfl | rfl <;> decide
  · have hmul : 12 ≤ A * (A - 1) := by
      have h1 : 4 ≤ A := hge
      have h2 : 3 ≤ A - 1 := by omega
      exact Nat.mul_le_mul h1 h2
    constructor
    · intro hlt12; omega
    · intro h; omega

/-- **Regime I Topological Boundary (`few_body_no_k4_cavity_iff`):**
For every multi-nucleon mass number `A ≥ 2`, the `A`-body simplicial complex has fewer edges than
`K_4` (and zero 3-simplices) if and only if `A = 2` (`K_2` deuteron) or `A = 3` (`K_3` triton/helion). -/
theorem few_body_no_k4_cavity_iff (A : ℕ) (hA : 2 ≤ A) :
    (twoSimplicialEdges A < twoSimplicialEdges 4 ↔ A = 2 ∨ A = 3) ∧
      (twentyFourSimplicialTets A = 0 ↔ A = 2 ∨ A = 3) := by
  constructor
  · rw [twoSimplicialEdges_four, twoSimplicialEdges_lt_twelve_iff]
    omega
  · unfold twentyFourSimplicialTets
    rcases lt_or_ge A 4 with hlt | hge
    · have h23 : A = 2 ∨ A = 3 := by omega
      constructor
      · intro _; exact h23
      · intro h; rcases h with rfl | rfl <;> decide
    · have hp1 : 0 < A := by omega
      have hp2 : 0 < A - 1 := by omega
      have hp3 : 0 < A - 2 := by omega
      have hp4 : 0 < A - 3 := by omega
      have hpos : 0 < A * (A - 1) * (A - 2) * (A - 3) :=
        Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hp1 hp2) hp3) hp4
      constructor
      · intro hz; omega
      · intro h; omega

/-! ## §2. Four-Row `[k, k, k, k]` Jucys–Murphy `2 k (k - 4)` Zero-Crossing at `A = 16` (`k = 4`) -/

/-- Four-row rectangular Young diagram `[k, k, k, k]` (`A = 4 k` α-conjugate backbone)
classical Jucys–Murphy content sum `∑_{r=0}^3 ∑_{c=0}^{k-1} (c - r)` over `ℤ`. -/
def rect4RowContentSum (k : ℤ) : ℤ :=
  2 * (k * (k - 1)) - k * (0 + 1 + 2 + 3)

/-- Generic `[CommRing R]` polynomial lift of the four-row `[k, k, k, k]` Jucys–Murphy
symmetric-core quadratic (`∑_{r=0}^3 ∑_{c=0}^{k-1} (c - r) = 2 * k * (k - 4)`). -/
def rect4RowContentRing {R : Type*} [CommRing R] (k : R) : R :=
  2 * (k * (k - 1)) - k * (0 + 1 + 2 + 3)

/-- Alias `jmFourRowSymCore` for the generic `[CommRing R]` four-row Jucys–Murphy symmetric-core
quadratic `2 * k * (k - 4)`. -/
abbrev jmFourRowSymCore {R : Type*} [CommRing R] (k : R) : R :=
  rect4RowContentRing k

/-- Closed `p`-shell four-tetrahedra (`4 α = ¹⁶O`, `K_4`-of-`K_4` stella octangula) saturation
invariants: `4` α-tetrahedra of `4` nucleons give `A = 16`, with `2 E(K_4) = 12` (`6` inter-α
hinges matching `E(K_4) = 6`) and vanishing `rect4RowContentSum 4 = 0`. -/
theorem pShell_four_tetrahedra_saturation :
    4 * 4 = 16 ∧ twoSimplicialEdges 4 = 12 ∧ rect4RowContentSum 4 = 0 := by
  exact ⟨rfl, rfl, rfl⟩

/-- Helper identity: `2 * ∑_{c=0}^{k-1} c = k * (k - 1)` over `ℤ`. -/
lemma two_mul_sum_range_int (k : ℕ) :
    (2 : ℤ) * (∑ c ∈ Finset.range k, (c : ℤ)) = (k : ℤ) * ((k : ℤ) - 1) := by
  induction k with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, mul_add, ih, Nat.cast_succ]
    ring

/-- **Exact Double-Sum Identity (`rect4RowContentSum_eq_double_finset_sum`):**
`rect4RowContentSum k` equals the explicit four-row cell-content sum
`∑_{r ∈ range 4} ∑_{c ∈ range k} (c - r)`. -/
theorem rect4RowContentSum_eq_double_finset_sum (k : ℕ) :
    (∑ r ∈ Finset.range 4, ∑ c ∈ Finset.range k, ((c : ℤ) - (r : ℤ))) =
      rect4RowContentSum (k : ℤ) := by
  have h2 :
      (2 : ℤ) * (∑ r ∈ Finset.range 4, ∑ c ∈ Finset.range k, ((c : ℤ) - (r : ℤ))) =
        2 * rect4RowContentSum (k : ℤ) := by
    have hrow : ∀ r : ℕ,
        (2 : ℤ) * (∑ c ∈ Finset.range k, ((c : ℤ) - (r : ℤ))) =
          (k : ℤ) * ((k : ℤ) - 1) - 2 * (k : ℤ) * (r : ℤ) := by
      intro r
      rw [Finset.sum_sub_distrib, mul_sub, two_mul_sum_range_int, Finset.sum_const,
        Finset.card_range, nsmul_eq_mul]
      ring
    rw [Finset.mul_sum, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
      Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, hrow 0, hrow 1,
      hrow 2, hrow 3]
    unfold rect4RowContentSum
    simp only [Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat]
    ring
  omega

/-- **Factored `[CommRing R]` Identity (`rect4RowContentRing_factored`):**
over every commutative ring `R`, `rect4RowContentRing k = 2 * k * (k - 4)`. -/
theorem rect4RowContentRing_factored {R : Type*} [CommRing R] (k : R) :
    rect4RowContentRing k = 2 * k * (k - 4) := by
  unfold rect4RowContentRing
  ring

/-- **Factored `[CommRing R]` Identity (`jmFourRowSymCore_factored`):**
over every commutative ring `R`, `jmFourRowSymCore k = 2 * k * (k - 4)`. -/
theorem jmFourRowSymCore_factored {R : Type*} [CommRing R] (k : R) :
    jmFourRowSymCore k = 2 * k * (k - 4) :=
  rect4RowContentRing_factored k

/-- **Factored `ℤ` Identity (`rect4RowContentSum_factored`):**
`rect4RowContentSum k = 2 * k * (k - 4)` for all `k : ℤ`. -/
theorem rect4RowContentSum_factored (k : ℤ) :
    rect4RowContentSum k = 2 * k * (k - 4) := by
  unfold rect4RowContentSum
  ring

/-- **Unique Positive Transition at `k = 4` (`A = 16`) (`rect4Row_unique_positive_transition`):**
For every positive α-cluster multiplicity `k > 0`:
- `rect4RowContentSum k < 0 ↔ k < 4` (`k ∈ {1, 2, 3}`, `A ∈ {4, 8, 12}` discrete α-polyhedra),
- `rect4RowContentSum k = 0 ↔ k = 4` (`A = 16`, `${}^{16}\mathrm{O}` `K_4`-of-`K_4` zero-crossing),
- `0 < rect4RowContentSum k ↔ 4 < k` (`k ≥ 5`, bulk `Λ_FCC` tetrahedral-octahedral honeycomb). -/
theorem rect4Row_unique_positive_transition (k : ℤ) (hk_pos : 0 < k) :
    (rect4RowContentSum k < 0 ↔ k < 4) ∧
      (rect4RowContentSum k = 0 ↔ k = 4) ∧
      (0 < rect4RowContentSum k ↔ 4 < k) := by
  rw [rect4RowContentSum_factored]
  have h2k_pos : 0 < 2 * k := by omega
  have h2k_nn : 0 ≤ 2 * k := by omega
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hneg
      rcases lt_or_ge k 4 with hlt | hge
      · exact hlt
      · have hnn : 0 ≤ 2 * k * (k - 4) := mul_nonneg h2k_nn (by omega)
        omega
    · intro hlt
      have hk123 : k = 1 ∨ k = 2 ∨ k = 3 := by omega
      rcases hk123 with rfl | rfl | rfl <;> decide
  · constructor
    · intro hzero
      rcases lt_trichotomy k 4 with hlt | hEq | hgt
      · have hk123 : k = 1 ∨ k = 2 ∨ k = 3 := by omega
        rcases hk123 with rfl | rfl | rfl <;> omega
      · exact hEq
      · have hp : 0 < 2 * k * (k - 4) := mul_pos h2k_pos (by omega)
        omega
    · intro hEq
      rw [hEq]
      decide
  · constructor
    · intro hpos
      rcases lt_or_ge 4 k with hgt | hle
      · exact hgt
      · have hk1234 : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
        rcases hk1234 with rfl | rfl | rfl | rfl <;> omega
    · intro hgt
      exact mul_pos h2k_pos (by omega)

/-! ## §3. Balanced Four-Row Supermultiplet Content Across All Mass Numbers `A : ℕ` -/

/-- Canonical balanced four-row `SU(4)` Young diagram row lengths `(n₀, n₁, n₂, n₃)` for any mass
number `A : ℕ` (`n₀ ≥ n₁ ≥ n₂ ≥ n₃` with `n₀ - n₃ ≤ 1` and `n₀ + n₁ + n₂ + n₃ = A`). -/
def balancedFourRowPart (A : ℕ) : ℕ × ℕ × ℕ × ℕ :=
  ((A + 3) / 4, (A + 2) / 4, (A + 1) / 4, A / 4)

/-- The four balanced row lengths sum identically to `A` for every `A : ℕ`. -/
theorem balancedFourRowPart_sum_eq (A : ℕ) :
    let (n0, n1, n2, n3) := balancedFourRowPart A
    n0 + n1 + n2 + n3 = A := by
  dsimp only [balancedFourRowPart]
  omega

/-- Twice the classical Jucys–Murphy cell-content sum `∑_{r=0}^3 ∑_{c=0}^{n_r - 1} (c - r)` on the
balanced four-row `SU(4)` Young diagram of mass number `A : ℕ` (defined with zero numerical cutoff
parameters). -/
def balancedFourRowContentTwo (A : ℕ) : ℤ :=
  let (n0, n1, n2, n3) := balancedFourRowPart A
  (n0 : ℤ) * ((n0 : ℤ) - 1) +
    (n1 : ℤ) * ((n1 : ℤ) - 3) +
    (n2 : ℤ) * ((n2 : ℤ) - 5) +
    (n3 : ℤ) * ((n3 : ℤ) - 7)

/-- On every `α`-conjugate mass number `A = 4 k`, twice the balanced content
`balancedFourRowContentTwo (4 * k)` equals `2 * rect4RowContentSum k = 4 * k * (k - 4)`. -/
theorem balancedFourRowContentTwo_at_mul_four (k : ℕ) :
    balancedFourRowContentTwo (4 * k) = 2 * rect4RowContentSum (k : ℤ) := by
  unfold balancedFourRowContentTwo balancedFourRowPart rect4RowContentSum
  have h0 : (4 * k + 3) / 4 = k := by omega
  have h1 : (4 * k + 2) / 4 = k := by omega
  have h2 : (4 * k + 1) / 4 = k := by omega
  have h3 : (4 * k) / 4 = k := by omega
  rw [h0, h1, h2, h3]
  ring

/-- **Exact Mass-Number Sign Theorem (`balancedFourRowContentTwo_pos_iff_seventeen_le`):**
Across ALL natural numbers `A : ℕ`, the balanced four-row Jucys–Murphy content sum is strictly
positive if and only if `17 ≤ A` (and non-positive `≤ 0` if and only if `A ≤ 16`, hitting exact `0`
at the closed four-row `[4, 4, 4, 4]` boundary `A = 16`). -/
theorem balancedFourRowContentTwo_pos_iff_seventeen_le (A : ℕ) :
    (0 < balancedFourRowContentTwo A ↔ 17 ≤ A) ∧
      (balancedFourRowContentTwo A ≤ 0 ↔ A ≤ 16) ∧
      balancedFourRowContentTwo 16 = 0 ∧
      balancedFourRowContentTwo 17 = 8 := by
  have h17 : ∀ m : ℕ, 17 ≤ m → 0 < balancedFourRowContentTwo m := by
    intro m hm
    dsimp only [balancedFourRowContentTwo, balancedFourRowPart]
    have hn0 : (5 : ℤ) ≤ ((m + 3) / 4 : ℕ) := by exact_mod_cast (by omega : 5 ≤ (m + 3) / 4)
    have hn1 : (4 : ℤ) ≤ ((m + 2) / 4 : ℕ) := by exact_mod_cast (by omega : 4 ≤ (m + 2) / 4)
    have hn2 : (4 : ℤ) ≤ ((m + 1) / 4 : ℕ) := by exact_mod_cast (by omega : 4 ≤ (m + 1) / 4)
    have hn3 : (4 : ℤ) ≤ (m / 4 : ℕ) := by exact_mod_cast (by omega : 4 ≤ m / 4)
    set x0 : ℤ := (((m + 3) / 4 : ℕ) : ℤ)
    set x1 : ℤ := (((m + 2) / 4 : ℕ) : ℤ)
    set x2 : ℤ := (((m + 1) / 4 : ℕ) : ℤ)
    set x3 : ℤ := ((m / 4 : ℕ) : ℤ)
    have hp0 : 20 ≤ x0 * (x0 - 1) := by
      have hnn : 0 ≤ (x0 - 5) * (x0 + 4) := mul_nonneg (by omega) (by omega)
      have hid : x0 * (x0 - 1) - 20 = (x0 - 5) * (x0 + 4) := by ring
      omega
    have hp1 : 4 ≤ x1 * (x1 - 3) := by
      have hnn : 0 ≤ (x1 - 4) * (x1 + 1) := mul_nonneg (by omega) (by omega)
      have hid : x1 * (x1 - 3) - 4 = (x1 - 4) * (x1 + 1) := by ring
      omega
    have hp2 : -4 ≤ x2 * (x2 - 5) := by
      have hnn : 0 ≤ (x2 - 4) * (x2 - 1) := mul_nonneg (by omega) (by omega)
      have hid : x2 * (x2 - 5) + 4 = (x2 - 4) * (x2 - 1) := by ring
      omega
    have hp3 : -12 ≤ x3 * (x3 - 7) := by
      have hnn : 0 ≤ (x3 - 4) * (x3 - 3) := mul_nonneg (by omega) (by omega)
      have hid : x3 * (x3 - 7) + 12 = (x3 - 4) * (x3 - 3) := by ring
      omega
    omega
  have hle16 : ∀ m : ℕ, m ≤ 16 → balancedFourRowContentTwo m ≤ 0 := by
    intro m hm
    have hcases :
        m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨
        m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 ∨ m = 13 ∨ m = 14 ∨ m = 15 ∨ m = 16 := by omega
    rcases hcases with
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  refine ⟨?_, ?_, by decide, by decide⟩
  · constructor
    · intro hpos
      rcases lt_or_ge A 17 with hlt | hge
      · have hnp : balancedFourRowContentTwo A ≤ 0 := hle16 A (by omega)
        omega
      · exact hge
    · exact h17 A
  · constructor
    · intro hnp
      rcases le_or_gt A 16 with hle | hgt
      · exact hle
      · have hp : 0 < balancedFourRowContentTwo A := h17 A (by omega)
        omega
    · exact hle16 A

/-! ## §4. Purely Topological Three-Regime Nuclear Phase Selector (`NuclearTopologicalPhase`) -/

/-- Three topologically disjoint multi-nucleon structural regimes selected solely by the simplicial
`K_4` edge threshold `2 E(K_A) < 2 E(K_4)` and the balanced four-row Jucys–Murphy content sign
`C_4^(2)(A) ≤ 0` (zero numerical mass-number cutoffs). -/
inductive NuclearTopologicalPhase : Type
  | openFewBodyK2K3
  | ikedaAlphaPolyhedra
  | bulkFccHoneycomb
  deriving DecidableEq, Repr

/-- Parameter-free topological phase classifier for `(Z, N)` (`A = Z + N`):
1. `twoSimplicialEdges A < twoSimplicialEdges 4` (`E(K_A) < E(K_4)`, zero `K_4` cavities) ->
   `openFewBodyK2K3`;
2. `twoSimplicialEdges 4 ≤ twoSimplicialEdges A` and `balancedFourRowContentTwo A ≤ 0` ->
   `ikedaAlphaPolyhedra`;
3. `0 < balancedFourRowContentTwo A` -> `bulkFccHoneycomb`. -/
def classifyNuclearPhase (Z N : ℕ) : NuclearTopologicalPhase :=
  let A := Z + N
  if twoSimplicialEdges A < twoSimplicialEdges 4 then
    NuclearTopologicalPhase.openFewBodyK2K3
  else if balancedFourRowContentTwo A ≤ 0 then
    NuclearTopologicalPhase.ikedaAlphaPolyhedra
  else
    NuclearTopologicalPhase.bulkFccHoneycomb

/-- Charge-symmetry (`(Z, N) ↔ (N, Z)`) and isobaric (`(Z, N + 1) ↔ (Z + 1, N)`) invariance of
`classifyNuclearPhase`. -/
theorem classifyNuclearPhase_mirror_and_isobar_invariant (Z N : ℕ) :
    classifyNuclearPhase Z N = classifyNuclearPhase N Z ∧
      classifyNuclearPhase (Z + 1) N = classifyNuclearPhase Z (N + 1) := by
  unfold classifyNuclearPhase
  have h1 : N + Z = Z + N := Nat.add_comm N Z
  have h2 : (Z + 1) + N = Z + (N + 1) := by omega
  exact ⟨by rw [h1], by rw [h2]⟩

/-- **Exact Three-Regime Topological Classification Theorem
(`classifyNuclearPhase_trichotomy_and_boundaries`):**
For every multi-nucleon pair `(Z, N)` with `A := Z + N ≥ 2`:
1. `classifyNuclearPhase Z N = .openFewBodyK2K3 ↔ A = 2 ∨ A = 3`;
2. `classifyNuclearPhase Z N = .ikedaAlphaPolyhedra ↔ 4 ≤ A ∧ A ≤ 16`;
3. `classifyNuclearPhase Z N = .bulkFccHoneycomb ↔ 17 ≤ A`. -/
theorem classifyNuclearPhase_trichotomy_and_boundaries (Z N : ℕ) (hA : 2 ≤ Z + N) :
    (classifyNuclearPhase Z N = NuclearTopologicalPhase.openFewBodyK2K3 ↔
        Z + N = 2 ∨ Z + N = 3) ∧
      (classifyNuclearPhase Z N = NuclearTopologicalPhase.ikedaAlphaPolyhedra ↔
        4 ≤ Z + N ∧ Z + N ≤ 16) ∧
      (classifyNuclearPhase Z N = NuclearTopologicalPhase.bulkFccHoneycomb ↔
        17 ≤ Z + N) := by
  set A := Z + N
  have hK4 := (few_body_no_k4_cavity_iff A hA).1
  have hJM := balancedFourRowContentTwo_pos_iff_seventeen_le A
  unfold classifyNuclearPhase
  change
    ((if twoSimplicialEdges A < twoSimplicialEdges 4 then NuclearTopologicalPhase.openFewBodyK2K3
      else if balancedFourRowContentTwo A ≤ 0 then NuclearTopologicalPhase.ikedaAlphaPolyhedra
      else NuclearTopologicalPhase.bulkFccHoneycomb) = NuclearTopologicalPhase.openFewBodyK2K3 ↔
        A = 2 ∨ A = 3) ∧
    ((if twoSimplicialEdges A < twoSimplicialEdges 4 then NuclearTopologicalPhase.openFewBodyK2K3
      else if balancedFourRowContentTwo A ≤ 0 then NuclearTopologicalPhase.ikedaAlphaPolyhedra
      else NuclearTopologicalPhase.bulkFccHoneycomb) = NuclearTopologicalPhase.ikedaAlphaPolyhedra ↔
        4 ≤ A ∧ A ≤ 16) ∧
    ((if twoSimplicialEdges A < twoSimplicialEdges 4 then NuclearTopologicalPhase.openFewBodyK2K3
      else if balancedFourRowContentTwo A ≤ 0 then NuclearTopologicalPhase.ikedaAlphaPolyhedra
      else NuclearTopologicalPhase.bulkFccHoneycomb) = NuclearTopologicalPhase.bulkFccHoneycomb ↔
        17 ≤ A)
  by_cases h1 : twoSimplicialEdges A < twoSimplicialEdges 4
  · have h23 : A = 2 ∨ A = 3 := hK4.mp h1
    simp only [h1, ↓reduceIte, reduceCtorEq, false_iff, true_iff]
    exact ⟨h23, by omega, by omega⟩
  · have hge4 : 4 ≤ A := by
      rcases lt_or_ge A 4 with hlt | hge
      · exfalso; exact h1 (hK4.mpr (by omega))
      · exact hge
    by_cases h2 : balancedFourRowContentTwo A ≤ 0
    · have hle16 : A ≤ 16 := hJM.2.1.mp h2
      simp only [h1, h2, ↓reduceIte, reduceCtorEq, false_iff, true_iff]
      exact ⟨by omega, ⟨hge4, hle16⟩, by omega⟩
    · have hpos : 0 < balancedFourRowContentTwo A := by omega
      have hge17 : 17 ≤ A := hJM.1.mp hpos
      simp only [h1, h2, ↓reduceIte, reduceCtorEq, false_iff, true_iff]
      exact ⟨by omega, by omega, hge17⟩

/-! ## §5. Master Packaged Theorem (`simplicial_jm4_regime_boundary_package`) -/

/-- **Master Packaged Theorem (`simplicial_jm4_regime_boundary_package`):**
bundles the Stage-`T2` simplicial `K_4` cavity boundary, `[CommRing R]` and `ℤ` four-row
Jucys–Murphy `2 k (k - 4)` factorization and unique `k = 4` (`A = 16`) zero-crossing, balanced
four-row supermultiplet `A ≤ 16` vs `17 ≤ A` sign transition, and exhaustive three-regime
topological classification. -/
theorem simplicial_jm4_regime_boundary_package :
    (∀ (A : ℕ), 2 ≤ A →
      (twoSimplicialEdges A < twoSimplicialEdges 4 ↔ A = 2 ∨ A = 3) ∧
        (twentyFourSimplicialTets A = 0 ↔ A = 2 ∨ A = 3)) ∧
    ((∀ {R : Type} [CommRing R] (k : R), rect4RowContentRing k = 2 * k * (k - 4)) ∧
      (∀ (k : ℕ),
        (∑ r ∈ Finset.range 4, ∑ c ∈ Finset.range k, ((c : ℤ) - (r : ℤ))) =
          rect4RowContentSum (k : ℤ)) ∧
      (∀ (k : ℤ), 0 < k →
        (rect4RowContentSum k < 0 ↔ k < 4) ∧
          (rect4RowContentSum k = 0 ↔ k = 4) ∧
          (0 < rect4RowContentSum k ↔ 4 < k))) ∧
    (∀ (A : ℕ),
      (let (n0, n1, n2, n3) := balancedFourRowPart A; n0 + n1 + n2 + n3 = A) ∧
        (0 < balancedFourRowContentTwo A ↔ 17 ≤ A) ∧
        (balancedFourRowContentTwo A ≤ 0 ↔ A ≤ 16)) ∧
    (∀ (Z N : ℕ), 2 ≤ Z + N →
      classifyNuclearPhase Z N = classifyNuclearPhase N Z ∧
        (classifyNuclearPhase Z N = NuclearTopologicalPhase.openFewBodyK2K3 ↔
          Z + N = 2 ∨ Z + N = 3) ∧
        (classifyNuclearPhase Z N = NuclearTopologicalPhase.ikedaAlphaPolyhedra ↔
          4 ≤ Z + N ∧ Z + N ≤ 16) ∧
        (classifyNuclearPhase Z N = NuclearTopologicalPhase.bulkFccHoneycomb ↔
          17 ≤ Z + N)) := by
  refine ⟨fun A hA => few_body_no_k4_cavity_iff A hA,
    ⟨fun k => rect4RowContentRing_factored k,
      fun k => rect4RowContentSum_eq_double_finset_sum k,
      fun k hk => rect4Row_unique_positive_transition k hk⟩,
    fun A => ⟨balancedFourRowPart_sum_eq A,
      (balancedFourRowContentTwo_pos_iff_seventeen_le A).1,
      (balancedFourRowContentTwo_pos_iff_seventeen_le A).2.1⟩,
    fun Z N hA => ⟨(classifyNuclearPhase_mirror_and_isobar_invariant Z N).1,
      classifyNuclearPhase_trichotomy_and_boundaries Z N hA⟩⟩

end QOU.Nuclear.SimplicialRegimeBoundary
