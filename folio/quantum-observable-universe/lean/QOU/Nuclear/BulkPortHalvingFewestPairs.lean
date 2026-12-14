import Mathlib.Tactic
import QOU.Nuclear.BulkEdgeShare

/-!
# The fewest-pairs rule: an instance of `BulkBondPortHalving` in the saturated bulk

Corpus premises (unchanged): a node is a `(3,3)` web with `6` ports, `3` out and `3` in
(`BondPortNeutrality`); a bond carries one oriented strand (one port at each end) or one conjugate
pair (two ports, one each way); a node uses all its ports when it can (saturation, P2).

A saturated assignment at a node of degree `d` is `a` single strands out, `b` single strands in and
`c` pairs on distinct edges, with `a + c = 3` and `b + c = 3`. Using all `3 + 3` ports makes the node
neutral by itself.

* `pairs_lower_bound`: every saturated assignment has `c + d ≥ 6`, so at least `6 − d` pairs.
* `fewest_pairs_count`: the fewest-pairs assignment has `c + min d 6 = 6`.
* `singles_only_iff`: a node saturates with single strands alone iff `d ≥ 6`.
* `k4_all_pairs`: at degree `3` (the corpus `K₄`) every edge is a pair, so a `K₄` bond uses `2` ports
  per end, which is P1 (`bond_uses_one_pair`).
* `fcc_*`: on the FCC lattice, orienting along three of the six bond lines gives every node `3` out and
  `3` in, all on nearest neighbours, so a bulk bond uses `1` port per end.
* `fewestPairs_portHalving`, `fewestPairs_half_share`: hence `BulkBondPortHalving 2 1`, and the
  saturated bulk share is `1/2` (`2·s = 1`), the classical count `6/12`.
* `line_choice_half`: over the `20` choices of three lines, each line is used in `10`; the choice does
  not move the share.

Scope: the saturated bulk only. On a finite complex, nodes with `3 < d < 6` need `6 − d` pairs and the
rule does not say on which edges (see the audit). No measured value; division-free; no `sorry`.
-/

namespace QOU.Nuclear.BulkPortHalvingFewestPairs

/-- A saturated port assignment at a node of degree `d`. -/
structure SatAssign (d : ℕ) where
  a : ℕ
  b : ℕ
  c : ℕ
  out_sat : a + c = 3
  in_sat : b + c = 3
  edges : a + b + c ≤ d

theorem single_out_eq_in {d : ℕ} (x : SatAssign d) : x.a = x.b := by
  have := x.out_sat; have := x.in_sat; omega

/-- At least `6 − d` pairs. -/
theorem pairs_lower_bound {d : ℕ} (x : SatAssign d) : 6 ≤ d + x.c := by
  have := x.out_sat; have := x.in_sat; have := x.edges; omega

/-- The fewest-pairs assignment (degree `d ≥ 3`). -/
def fewest (d : ℕ) (hd : 3 ≤ d) : SatAssign d where
  a := min 3 (d - 3)
  b := min 3 (d - 3)
  c := 3 - min 3 (d - 3)
  out_sat := by omega
  in_sat := by omega
  edges := by omega

theorem fewest_pairs_count (d : ℕ) (hd : 3 ≤ d) : (fewest d hd).c + min d 6 = 6 := by
  simp only [fewest]; omega

theorem fewest_is_fewest {d : ℕ} (hd : 3 ≤ d) (x : SatAssign d) : (fewest d hd).c ≤ x.c := by
  have := pairs_lower_bound x; simp only [fewest]; omega

/-- Single strands alone saturate a node iff its degree is at least `6`. -/
theorem singles_only_iff (d : ℕ) : (∃ x : SatAssign d, x.c = 0) ↔ 6 ≤ d := by
  constructor
  · rintro ⟨x, hx⟩; have := pairs_lower_bound x; omega
  · intro hd; exact ⟨fewest d (by omega), by simp only [fewest]; omega⟩

/-- `K₄` (degree `3`): every edge carries a pair. -/
theorem k4_all_pairs (x : SatAssign 3) : x.a = 0 ∧ x.b = 0 ∧ x.c = 3 := by
  have := x.out_sat; have := x.in_sat; have := x.edges; omega

/-! ## The FCC bulk -/

/-- The FCC lattice: integer points with even coordinate sum. -/
def Fcc (v : ℤ × ℤ × ℤ) : Prop := (v.1 + v.2.1 + v.2.2) % 2 = 0

/-- The twelve nearest-neighbour vectors `±eᵢ ± eⱼ`. -/
def IsNN (w : ℤ × ℤ × ℤ) : Prop :=
  (|w.1| + |w.2.1| + |w.2.2| = 2) ∧ |w.1| ≤ 1 ∧ |w.2.1| ≤ 1 ∧ |w.2.2| ≤ 1

/-- Three of the six bond lines. -/
def dir : Fin 3 → ℤ × ℤ × ℤ
  | 0 => (1, 1, 0)
  | 1 => (1, 0, 1)
  | 2 => (0, 1, 1)

theorem fcc_dir_nn (i : Fin 3) : IsNN (dir i) ∧ IsNN (-dir i) := by
  fin_cases i <;> simp [dir, IsNN]

theorem fcc_dir_injective : Function.Injective dir := by
  intro i j h; fin_cases i <;> fin_cases j <;> simp_all [dir]

/-- Out-neighbours and in-neighbours are different. -/
theorem fcc_out_ne_in (i j : Fin 3) : dir i ≠ -dir j := by
  fin_cases i <;> fin_cases j <;> simp [dir]

/-- The orientation stays on the lattice. -/
theorem fcc_dir_preserves (v : ℤ × ℤ × ℤ) (i : Fin 3) : Fcc v ↔ Fcc (v + dir i) := by
  unfold Fcc
  fin_cases i <;> simp only [dir, Prod.fst_add, Prod.snd_add] <;> omega

/-- Every bulk node gets `3` out and `3` in single strands: the fewest-pairs assignment at `d = 12`
has no pair. -/
theorem fcc_bulk_singles : (fewest 12 (by norm_num)).c = 0 ∧ (fewest 12 (by norm_num)).a = 3 ∧
    (fewest 12 (by norm_num)).b = 3 := by
  simp [fewest]

/-! ## The instance and the share -/

/-- Ports per bond end: a pair uses `2`, a single strand `1`. Under fewest pairs the `K₄` bond is a
pair (`k4_all_pairs`) and the bulk bond a single strand (`fcc_bulk_singles`). -/
instance fewestPairs_portHalving {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    QOU.Nuclear.BulkEdgeShare.BulkBondPortHalving (2 : K) 1 := ⟨by norm_num⟩

/-- **The saturated bulk share is `1/2`** (`P = 6` ports, `K₄` at `p = 2`, bulk at `p = 1`). -/
theorem fewestPairs_half_share {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {s : K} (hsat : 12 * s * 1 = 6) : 2 * s = 1 :=
  QOU.Nuclear.BulkEdgeShare.half_share_of_port_halving (pAlpha := (2 : K)) (pBulk := 1) (P := 6)
    one_pos (by norm_num) hsat

/-- Over the `20` choices of three of the six lines, each line lies in `10` of them. -/
theorem line_choice_half (l : Fin 6) :
    ((Finset.univ.powersetCard 3).filter (fun S : Finset (Fin 6) => l ∈ S)).card * 2 =
      (Finset.univ.powersetCard 3 : Finset (Finset (Fin 6))).card := by
  fin_cases l <;> decide

end QOU.Nuclear.BulkPortHalvingFewestPairs
