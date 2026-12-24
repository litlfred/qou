/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Nat.Choose.Cast
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Tactic.ComputeDegree
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Zify

/-!
# Cited Lattice-Point Counts: Cuboctahedron Ehrhart Polynomial & FCC (`A₃`) Crystal Ball

Pure combinatorial and polynomial layer over `ℕ`, `ℤ`, `ℚ`, and generic `[CommRing R]`
(`0` `ℝ`/`ℂ` imports, `0 sorry`). The real `convexHull ℝ` general-`d` Ehrhart hypothesis
definitions and Watson's `Γ(1/3)⁶ / π⁴` FCC Green integral live behind the transcendental
boundary in `QOU/Transcendental/MathlibExt/CitedLatticeCountsReal.lean`.

* `fcc3GRing`, `fcc_shell_ring`, `fcc_reciprocity_ring`: over any `[CommRing R]`,
  `3 G(n) = (2n + 1)(5n² + 5n + 3)` satisfies `fcc3GRing n - fcc3GRing (n - 1) = 3(10n² + 2)`
  and Ehrhart–Macdonald reciprocity `fcc3GRing (-n) = -fcc3GRing (n - 1)`.
* `fcc3G`, `fcc_shell`, `fcc_reciprocity`, `a3_coordinator`: integer and `A₃` coordinator
  polynomial identities (Conway–Sloane 1997, Ardila et al. 2011).
* `cub`, `cub_count_all_unconditional`, `cuboctahedronEhrhart_holds`: exact cuboctahedron lattice
  count `3 · #cub R = (2R + 1)(5R² + 5R + 3)` and its `Polynomial ℚ` Ehrhart witness.
* `tet`, `tet_count_all`, `tet_count_choose`: exact FCC simplex count `#tet R = C(R + 3, 3)`.

TODO upstream: `Mathlib.Combinatorics.Enumerative.LatticePolytope` — FCC cuboctahedron Ehrhart polynomial.

-- Ref: [beck-robins2015] M. Beck, S. Robins, Computing the Continuous Discretely, 2nd ed. (2015), Thm. 3.8.
-- Ref: [conway-sloane1997] J. H. Conway, N. J. A. Sloane, Proc. R. Soc. Lond. A 453 (1997) 2369–2389.
-- Ref: [ardila-beck-hosten-pfeifle-seashore2011] F. Ardila et al., SIAM J. Discrete Math. 25 (2011) 360–378.
-/

set_option autoImplicit false

namespace MathlibExt.CitedLattice

open Finset

/-! ## The FCC crystal ball over `[CommRing R]` and `ℤ` (Conway–Sloane 1997, p. 2374) -/

/-- Three times the FCC crystal-ball polynomial `(2n + 1)(5n² + 5n + 3)` over any `[CommRing R]`. -/
def fcc3GRing {R : Type*} [CommRing R] (n : R) : R :=
  (2 * n + 1) * (5 * n ^ 2 + 5 * n + 3)

/-- FCC coordination-shell difference `3G(n) - 3G(n - 1) = 3(10n² + 2)` over any `[CommRing R]`. -/
theorem fcc_shell_ring {R : Type*} [CommRing R] (n : R) :
    fcc3GRing n - fcc3GRing (n - 1) = 3 * (10 * n ^ 2 + 2) := by
  unfold fcc3GRing; ring

/-- FCC Ehrhart–Macdonald reciprocity `3G(-n) = -3G(n - 1)` over any `[CommRing R]`. -/
theorem fcc_reciprocity_ring {R : Type*} [CommRing R] (n : R) :
    fcc3GRing (-n) = -fcc3GRing (n - 1) := by
  unfold fcc3GRing; ring

/-- Three times the FCC crystal-ball number: `3·G(n) = (2n+1)(5n²+5n+3)`.
Ref: [conway-sloane1997] p. 2374. Cited result: conway-sloane1997#display:p2374-fcc -/
def fcc3G (n : ℤ) : ℤ := (2 * n + 1) * (5 * n ^ 2 + 5 * n + 3)

/-- **FCC shell (coordination sequence) `S(n) = G(n) − G(n−1) = 10n² + 2`.**
Cited result: conway-sloane1997#display:p2374-fcc -/
theorem fcc_shell (n : ℤ) : fcc3G n - fcc3G (n - 1) = 3 * (10 * n ^ 2 + 2) :=
  fcc_shell_ring n

/-- **FCC reciprocity `G(−n) = −G(n−1)`** (Conway–Sloane Thm. 2.4 for `d = 3`, with `i(n) = G(n−1)`
because the FCC lattice is well-coordinated, Thm. 2.6).
Cited result: conway-sloane1997#theorem:2.4 (part; missing:
lattices other than the FCC lattice) -/
theorem fcc_reciprocity (n : ℤ) : fcc3G (-n) = -fcc3G (n - 1) :=
  fcc_reciprocity_ring n

/-- **Conway–Sloane (3.7)/(3.8) for `A₃`:** `S(n) = Σₖ C(3,k)² C(n−k+2, 2) = 10n² + 2` for `n ≥ 1`.
Cited result: conway-sloane1997#equation:3.7 (part; missing:
dimensions other than 3); arxiv-0809.5123v1#theorem:13 -/
theorem a3_coordinator (n : ℕ) (hn : 1 ≤ n) :
    ∑ k ∈ range 4, (Nat.choose 3 k) ^ 2 * Nat.choose (n + 2 - k) 2 = 10 * n ^ 2 + 2 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [sum_range_succ, sum_range_zero, show Nat.choose 3 0 = 1 from rfl,
    show Nat.choose 3 1 = 3 from rfl, show Nat.choose 3 2 = 3 from rfl,
    show Nat.choose 3 3 = 1 from rfl, zero_add]
  have e0 : m + 1 + 2 - 0 = m + 3 := by omega
  have e1 : m + 1 + 2 - 1 = m + 2 := by omega
  have e2 : m + 1 + 2 - 2 = m + 1 := by omega
  have e3 : m + 1 + 2 - 3 = m := by omega
  rw [e0, e1, e2, e3]
  have key : ∀ k : ℕ, ((k.choose 2 : ℕ) : ℚ) = k * (k - 1) / 2 := fun k => Nat.cast_choose_two ℚ k
  have : ((1 ^ 2 * (m + 3).choose 2 + 3 ^ 2 * (m + 2).choose 2 + 3 ^ 2 * (m + 1).choose 2
      + 1 ^ 2 * m.choose 2 : ℕ) : ℚ) = ((10 * (m + 1) ^ 2 + 2 : ℕ) : ℚ) := by
    push_cast [key]; ring
  exact_mod_cast this

/-! ## The cuboctahedron count, for every `R` -/

/-- `|a − b|` on `ℕ`. -/
def ad (a b : ℕ) : ℕ := (a - b) + (b - a)

/-- Cuboctahedron sites `{x ∈ ℤ³ : Σxᵢ even, |xᵢ| ≤ R, Σ|xᵢ| ≤ 2R}`, as `aᵢ = xᵢ + R ∈ [0, 2R]`. -/
def cub (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  ((List.range (2 * R + 1)).flatMap fun a => (List.range (2 * R + 1)).flatMap fun b =>
    (List.range (2 * R + 1)).map fun c => (a, b, c)).filter
    fun p => (p.1 + p.2.1 + p.2.2 + R) % 2 == 0 && ad p.1 R + ad p.2.1 R + ad p.2.2 R ≤ 2 * R

set_option maxRecDepth 8000 in
/-- Kernel count at `R = 0, 1, 2, 3`: `1, 13, 55, 147`. -/
theorem cub_length_small :
    (cub 0).length = 1 ∧ (cub 1).length = 13 ∧ (cub 2).length = 55 ∧ (cub 3).length = 147 := by
  decide

/-- **The cuboctahedron's Ehrhart statement** over `Polynomial ℚ`: the count is a polynomial of
degree at most `3` in `R`, for all `R ≥ 0`.
Cited result: beck-robins2015#theorem:3.8; conway-sloane1997#display:p2374-fcc -/
def CuboctahedronEhrhart : Prop :=
  ∃ p : Polynomial ℚ, p.natDegree ≤ 3 ∧ ∀ R : ℕ, ((cub R).length : ℚ) = p.eval (R : ℚ)

/-- **The FCC crystal-ball count for every `R`, from Ehrhart plus four kernel values:**
`3 · #cub R = (2R+1)(5R²+5R+3)`. -/
theorem cub_count_all (hE : CuboctahedronEhrhart) (R : ℕ) :
    3 * (cub R).length = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  obtain ⟨p, hdeg, hp⟩ := hE
  set G : Polynomial ℚ := Polynomial.C (1 / 3 : ℚ) *
    ((2 * Polynomial.X + 1) * (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3)) with hG
  have hGdeg : G.natDegree ≤ 3 := by
    rw [hG]
    refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    refine (Polynomial.natDegree_mul_le).trans ?_
    have h1 : (2 * Polynomial.X + 1 : Polynomial ℚ).natDegree ≤ 1 := by
      compute_degree
    have h2 : (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3 : Polynomial ℚ).natDegree ≤ 2 := by
      compute_degree
    omega
  have hsmall := cub_length_small
  have hagree : ∀ x ∈ ({0, 1, 2, 3} : Finset ℚ), p.eval x = G.eval x := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have := hp 0; simp only [hsmall.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 1; simp only [hsmall.2.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 2; simp only [hsmall.2.2.1] at this; push_cast at this; rw [← this]; norm_num [hG]
    · have := hp 3; simp only [hsmall.2.2.2] at this; push_cast at this; rw [← this]; norm_num [hG]
  have hpG : p = G := by
    apply Polynomial.eq_of_degree_sub_lt_of_eval_finset_eq ({0, 1, 2, 3} : Finset ℚ)
    · calc (p - G).degree ≤ 3 := by
            refine (Polynomial.degree_sub_le _ _).trans (max_le ?_ ?_) <;>
              exact Polynomial.degree_le_of_natDegree_le (by assumption)
        _ < ({0, 1, 2, 3} : Finset ℚ).card := by norm_num
    · exact hagree
  have h := hp R
  rw [hpG, hG] at h
  simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_add, Polynomial.eval_pow,
    Polynomial.eval_X, Polynomial.eval_ofNat, Polynomial.eval_one] at h
  have h3 : ((3 * (cub R).length : ℕ) : ℚ) = (((2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) : ℕ) : ℚ) := by
    push_cast; rw [h]; ring
  exact_mod_cast h3

/-! ### Step 1: the list count as a triple sum -/

/-- Sum of `List.map` over `List.range` equals `Finset.sum` over `Finset.range`. -/
theorem list_sum_map_range (n : ℕ) (f : ℕ → ℕ) :
    ((List.range n).map f).sum = ∑ i ∈ range n, f i := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.map_append, List.sum_append, ih, sum_range_succ]; simp

/-- `List.countP` as the sum of `{0, 1}` indicators. -/
theorem countP_eq_sum {α : Type*} (l : List α) (p : α → Bool) :
    l.countP p = (l.map fun x => if p x then 1 else 0).sum := by
  induction l with
  | nil => simp
  | cons x l ih => by_cases h : p x <;> simp [h, ih, add_comm]

/-- The indicator, in the original coordinates. -/
def cubInd (R a b c : ℕ) : ℕ :=
  if (a + b + c + R) % 2 = 0 ∧ ad a R + ad b R + ad c R ≤ 2 * R then 1 else 0

/-- `(cub R).length` as a triple `Finset.range` sum. -/
theorem cub_length_eq_sum (R : ℕ) :
    (cub R).length = ∑ a ∈ range (2 * R + 1), ∑ b ∈ range (2 * R + 1),
      ∑ c ∈ range (2 * R + 1), cubInd R a b c := by
  rw [cub, ← List.countP_eq_length_filter, List.countP_flatMap, list_sum_map_range]
  refine sum_congr rfl fun a _ => ?_
  simp only [Function.comp_apply]
  rw [List.countP_flatMap, list_sum_map_range]
  refine sum_congr rfl fun b _ => ?_
  simp only [Function.comp_apply]
  rw [List.countP_map, countP_eq_sum, list_sum_map_range]
  refine sum_congr rfl fun c _ => ?_
  simp [cubInd, Function.comp_apply]

/-! ### Step 2: fold_abs `a ↦ |a − R|` -/

/-- Weights: `sgnW 0 = 1`, `sgnW (t+1) = 2` (the two signs of a nonzero coordinate). -/
def sgnW : ℕ → ℕ
  | 0 => 1
  | _ + 1 => 2

/-- Folding `a ∈ [0, 2R]` onto `i = |a - R| ∈ [0, R]` with sign multiplicity `sgnW i`. -/
theorem fold_abs (R : ℕ) (g : ℕ → ℕ) :
    ∑ a ∈ range (2 * R + 1), g (ad a R) = ∑ i ∈ range (R + 1), sgnW i * g i := by
  rw [show 2 * R + 1 = R + (R + 1) by ring, sum_range_add]
  have h1 : ∑ a ∈ range R, g (ad a R) = ∑ t ∈ range R, g (t + 1) := by
    rw [← sum_range_reflect (fun t => g (t + 1)) R]
    refine sum_congr rfl fun a ha => ?_
    have := mem_range.mp ha
    congr 1; unfold ad; omega
  have h2 : ∑ x ∈ range (R + 1), g (ad (R + x) R) = ∑ x ∈ range (R + 1), g x :=
    sum_congr rfl fun x _ => by congr 1; unfold ad; omega
  rw [h1, h2, sum_range_succ', sum_range_succ' (fun i => sgnW i * g i)]
  simp only [sgnW, one_mul, two_mul, sum_add_distrib]
  ring

/-- The indicator in folded coordinates `i, j, k ≤ R`. -/
def foldInd (R i j k : ℕ) : ℕ := if (i + j + k) % 2 = 0 ∧ i + j + k ≤ 2 * R then 1 else 0

/-- Parity and `L¹`-radius indicator in folded coordinates. -/
theorem cubInd_eq (R a b c : ℕ) : cubInd R a b c = foldInd R (ad a R) (ad b R) (ad c R) := by
  unfold cubInd foldInd
  have : ((a + b + c + R) % 2 = 0 ↔ (ad a R + ad b R + ad c R) % 2 = 0) := by unfold ad; omega
  simp only [this]

/-- The folded weighted sum. -/
def foldSum (R : ℕ) : ℕ :=
  ∑ i ∈ range (R + 1), sgnW i * ∑ j ∈ range (R + 1), sgnW j * ∑ k ∈ range (R + 1), sgnW k * foldInd R i j k

/-- `(cub R).length` equals `foldSum R`. -/
theorem cub_length_eq_foldSum (R : ℕ) : (cub R).length = foldSum R := by
  rw [cub_length_eq_sum, foldSum]
  simp only [cubInd_eq]
  rw [← fold_abs R (fun i => ∑ j ∈ range (R + 1), sgnW j * ∑ k ∈ range (R + 1), sgnW k * foldInd R i j k)]
  refine sum_congr rfl fun a _ => ?_
  rw [← fold_abs R (fun j => ∑ k ∈ range (R + 1), sgnW k * foldInd R (ad a R) j k)]
  refine sum_congr rfl fun b _ => ?_
  rw [← fold_abs R (fun k => foldInd R (ad a R) (ad b R) k)]

/-! ### Step 3: the innermost sum -/

/-- Number of `x ∈ [−m, m]` with `x ≡ p (mod 2)`. -/
def parCount (m p : ℕ) : ℕ := if m % 2 = p then m + 1 else m

/-- Parity-filtered weighted sum over `0..m`. -/
theorem wsum_parity (p : ℕ) (hp : p < 2) : ∀ m : ℕ,
    ∑ k ∈ range (m + 1), sgnW k * (if k % 2 = p then 1 else 0) = parCount m p
  | 0 => by interval_cases p <;> simp [sgnW, parCount]
  | m + 1 => by
    rw [sum_range_succ, wsum_parity p hp m, show sgnW (m + 1) = 2 from rfl]
    unfold parCount
    split_ifs <;> omega

/-- Truncation of a sum over `range (R + 1)` at `m ≤ R`. -/
theorem sum_trunc (R m : ℕ) (hm : m ≤ R) (h : ℕ → ℕ) :
    ∑ k ∈ range (R + 1), (if k ≤ m then h k else 0) = ∑ k ∈ range (m + 1), h k := by
  rw [show R + 1 = (m + 1) + (R - m) by omega, sum_range_add]
  rw [sum_congr rfl fun k hk => if_pos (by have := mem_range.mp hk; omega)]
  rw [sum_eq_zero fun x _ => if_neg (by omega), add_zero]

/-- Closed form of the innermost sum. -/
theorem inner_eq (R s : ℕ) (hs : s ≤ 2 * R) :
    ∑ k ∈ range (R + 1), sgnW k * (if (s + k) % 2 = 0 ∧ s + k ≤ 2 * R then 1 else 0)
      = parCount (min R (2 * R - s)) (s % 2) := by
  rw [← wsum_parity (s % 2) (Nat.mod_lt _ (by norm_num)) (min R (2 * R - s)),
    ← sum_trunc R (min R (2 * R - s)) (min_le_left _ _)]
  refine sum_congr rfl fun k hk => ?_
  have := mem_range.mp hk
  split_ifs <;> first | rfl | omega

/-! ### Step 4: the middle sum -/

/-- Total sign weight `∑_{j ≤ n} sgnW j = 2n + 1`. -/
theorem sgnW_sum (n : ℕ) : ∑ j ∈ range (n + 1), sgnW j = 2 * n + 1 := by
  induction n with
  | zero => simp [sgnW]
  | succ n ih => rw [sum_range_succ, ih]; simp [sgnW]; ring

/-- Tail arithmetic progression sum `∑_{x < i} 2(R - x) + i² = i(2R + 1)`. -/
theorem tail_sum (R : ℕ) : ∀ i, i ≤ R → (∑ x ∈ range i, 2 * (R - x)) + i * i = i * (2 * R + 1)
  | 0, _ => by simp
  | i + 1, h => by
    rw [sum_range_succ]
    have := tail_sum R i (by omega)
    zify [show i ≤ R by omega] at this ⊢
    linear_combination this

/-- The middle closed form `midSum(i) = R(2(R−i)+1) + (R−i+1) + i(2R+1−i)`. -/
def midSum (R i : ℕ) : ℕ := R * (2 * (R - i) + 1) + (R - i + 1) + i * (2 * R + 1 - i)

/-- Evaluation of the middle sum to `midSum R i`. -/
theorem middle_eq (R i : ℕ) (hi : i ≤ R) :
    ∑ j ∈ range (R + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2) = midSum R i := by
  rw [show R + 1 = (R - i + 1) + i by omega, sum_range_add]
  have hA : ∑ j ∈ range (R - i + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2)
      = R * (2 * (R - i) + 1) + (R - i + 1) := by
    have hpt : ∀ j ∈ range (R - i + 1), sgnW j * parCount (min R (2 * R - (i + j))) ((i + j) % 2)
        = R * sgnW j + sgnW j * (if j % 2 = (R - i) % 2 then 1 else 0) := by
      intro j hj
      have := mem_range.mp hj
      rw [show min R (2 * R - (i + j)) = R by omega]
      unfold parCount
      have hiff : (R % 2 = (i + j) % 2 ↔ j % 2 = (R - i) % 2) := by omega
      by_cases hc : R % 2 = (i + j) % 2
      · rw [if_pos hc, if_pos (hiff.mp hc)]; ring
      · rw [if_neg hc, if_neg (fun h => hc (hiff.mpr h))]; ring
    rw [sum_congr rfl hpt, sum_add_distrib, ← mul_sum, sgnW_sum,
      wsum_parity _ (Nat.mod_lt _ (by norm_num)), parCount, if_pos rfl]
  have hB : ∑ x ∈ range i, sgnW (R - i + 1 + x) * parCount (min R (2 * R - (i + (R - i + 1 + x))))
      ((i + (R - i + 1 + x)) % 2) = ∑ x ∈ range i, 2 * (R - x) := by
    refine sum_congr rfl fun x hx => ?_
    have := mem_range.mp hx
    rw [show R - i + 1 + x = (R - i + x) + 1 by omega]
    simp only [sgnW]
    rw [show min R (2 * R - (i + (R - i + x + 1))) = R - 1 - x by omega]
    unfold parCount
    rw [if_pos (by omega)]
    congr 1; omega
  rw [hA, hB]
  have ht := tail_sum R i hi
  unfold midSum
  zify [hi, show i ≤ 2 * R + 1 by omega] at ht ⊢
  linear_combination ht

/-! ### Step 5: the outer sum -/

/-- Reduction of `foldSum R` to the single outer sum over `midSum R i`. -/
theorem foldSum_eq_sum_midSum (R : ℕ) : foldSum R = ∑ i ∈ range (R + 1), sgnW i * midSum R i := by
  unfold foldSum
  refine sum_congr rfl fun i hi => ?_
  have hiR := Nat.lt_succ_iff.mp (mem_range.mp hi)
  congr 1
  rw [← middle_eq R i hiR]
  refine sum_congr rfl fun j hj => ?_
  have hjR := Nat.lt_succ_iff.mp (mem_range.mp hj)
  congr 1
  rw [← inner_eq R (i + j) (by omega)]
  refine sum_congr rfl fun k _ => ?_
  simp only [foldInd, add_assoc]

/-- Quadratic Faulhaber summation helper. -/
theorem poly_sum (A : ℤ) (n : ℕ) :
    3 * ∑ t ∈ range n, (A - 4 * (t : ℤ) - 2 * (t : ℤ) ^ 2)
      = 3 * n * A - 6 * n * (n - 1) - n * (n - 1) * (2 * n - 1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

/-- Algebraic simplification of `sgnW (t + 1) * midSum R (t + 1)` for `t < R`. -/
theorem midSum_succ (R t : ℕ) (ht : t < R) :
    ((sgnW (t + 1) * midSum R (t + 1) : ℕ) : ℤ) = 2 * (2 * R ^ 2 + 2 * R) - 4 * t - 2 * t ^ 2 := by
  obtain ⟨r, rfl⟩ : ∃ r, R = t + 1 + r := ⟨R - (t + 1), by omega⟩
  simp only [sgnW, midSum]
  rw [show t + 1 + r - (t + 1) = r by omega, show 2 * (t + 1 + r) + 1 - (t + 1) = t + 2 * r + 2 by omega]
  push_cast
  ring

/-- Closed form `3 · foldSum R = (2R + 1)(5R² + 5R + 3)` over `ℤ`. -/
theorem three_foldSum (R : ℕ) : (3 * foldSum R : ℤ) = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  have hT : (foldSum R : ℤ) = (midSum R 0 : ℤ)
      + ∑ t ∈ range R, ((2 * (2 * R ^ 2 + 2 * R) : ℤ) - 4 * t - 2 * t ^ 2) := by
    rw [foldSum_eq_sum_midSum, sum_range_succ', Nat.cast_add, add_comm]
    simp only [sgnW, one_mul]
    push_cast
    congr 1
    exact sum_congr rfl fun t ht => by
      have := midSum_succ R t (mem_range.mp ht); push_cast [sgnW] at this; exact this
  have h0 : (midSum R 0 : ℤ) = 2 * R ^ 2 + 2 * R + 1 := by
    simp only [midSum, Nat.sub_zero, zero_mul, add_zero]; push_cast; ring
  rw [hT, mul_add, poly_sum, h0]
  ring

/-- **The FCC crystal-ball (cuboctahedron) count for every `R`, unconditionally:**
`3 · #cub R = (2R+1)(5R²+5R+3)`. Cited result: conway-sloane1997#display:p2374-fcc -/
theorem cub_count_all_unconditional (R : ℕ) :
    3 * (cub R).length = (2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) := by
  have h := three_foldSum R
  rw [← cub_length_eq_foldSum] at h
  exact_mod_cast h

/-- **Ehrhart's theorem for the cuboctahedron, proved** (no hypothesis): the count is the cubic
`(2R+1)(5R²+5R+3)/3`. This discharges `CuboctahedronEhrhart`.
Cited result: beck-robins2015#theorem:3.8 (part; missing:
integral polytopes other than the cuboctahedron)
(instantiated); conway-sloane1997#display:p2374-fcc -/
theorem cuboctahedronEhrhart_holds : CuboctahedronEhrhart := by
  refine ⟨Polynomial.C (1 / 3 : ℚ) *
    ((2 * Polynomial.X + 1) * (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3)), ?_, fun R => ?_⟩
  · refine (Polynomial.natDegree_C_mul_le _ _).trans ?_
    refine (Polynomial.natDegree_mul_le).trans ?_
    have h1 : (2 * Polynomial.X + 1 : Polynomial ℚ).natDegree ≤ 1 := by compute_degree
    have h2 : (5 * Polynomial.X ^ 2 + 5 * Polynomial.X + 3 : Polynomial ℚ).natDegree ≤ 2 := by
      compute_degree
    omega
  · have h := cub_count_all_unconditional R
    have hq : ((3 * (cub R).length : ℕ) : ℚ) = (((2 * R + 1) * (5 * R ^ 2 + 5 * R + 3) : ℕ) : ℚ) := by
      rw [h]
    push_cast at hq
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_add, Polynomial.eval_pow,
      Polynomial.eval_X, Polynomial.eval_ofNat, Polynomial.eval_one]
    linear_combination hq / 3

/-! ## The FCC simplex site count, for every `R` -/

/-- Simplex sites `a(1,1,0) + b(1,0,1) + c(0,1,1)`, `a + b + c ≤ R` (F8's `tet`). -/
def tet (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  (List.range (R + 1)).flatMap fun a => (List.range (R + 1 - a)).flatMap fun b =>
    (List.range (R + 1 - a - b)).map fun c => (a + b, a + c, b + c)

/-- Triangular sum `2 ∑_{b < m} (m - b) = m(m + 1)`. -/
theorem tri_sum : ∀ m : ℕ, 2 * ∑ b ∈ range m, (m - b) = m * (m + 1)
  | 0 => by simp
  | m + 1 => by
    rw [sum_range_succ']
    have := tri_sum m
    simp only [Nat.sub_zero, show ∀ b, m + 1 - (b + 1) = m - b from fun b => by omega]
    rw [mul_add, this]; ring

/-- The nested count `Σ_{a<n} Σ_{b<n−a} (n−a−b)` is the tetrahedral number. -/
theorem tet_sum : ∀ n : ℕ,
    6 * ∑ a ∈ range n, ∑ b ∈ range (n - a), (n - a - b) = n * (n + 1) * (n + 2)
  | 0 => by simp
  | n + 1 => by
    rw [sum_range_succ']
    have ih := tet_sum n
    have ht := tri_sum (n + 1)
    simp only [Nat.sub_zero, show ∀ a, n + 1 - (a + 1) = n - a from fun a => by omega] at ht ⊢
    rw [mul_add, ih]
    linear_combination 3 * ht

/-- **FCC simplex sites for every `R`:** `#tet R = C(R+3, 3)`, i.e. `6 · #tet R = (R+1)(R+2)(R+3)`. -/
theorem tet_count_all (R : ℕ) : 6 * (tet R).length = (R + 1) * (R + 2) * (R + 3) := by
  have h := tet_sum (R + 1)
  have hlen : (tet R).length = ∑ a ∈ range (R + 1), ∑ b ∈ range (R + 1 - a), (R + 1 - a - b) := by
    simp only [tet, List.length_flatMap, List.length_map, List.length_range, list_sum_map_range]
  rw [hlen, h]

/-- Binomial form `(tet R).length = C(R + 3, 3)`. -/
theorem tet_count_choose (R : ℕ) : (tet R).length = Nat.choose (R + 3) 3 := by
  have h := tet_count_all R
  have hc : 6 * Nat.choose (R + 3) 3 = (R + 1) * (R + 2) * (R + 3) := by
    have := Nat.choose_mul_factorial_mul_factorial (show 3 ≤ R + 3 by omega)
    rw [show R + 3 - 3 = R by omega, show Nat.factorial 3 = 6 from rfl] at this
    have hf : Nat.factorial (R + 3) = (R + 3) * (R + 2) * (R + 1) * Nat.factorial R := by
      simp [Nat.factorial_succ]; ring
    rw [hf] at this
    have hpos := Nat.factorial_pos R
    nlinarith [this]
  omega

end MathlibExt.CitedLattice
