/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.BraidedBlockShiftTrace
import HeckeTemperleyLieb.MarkovBondLetter
import HeckeTemperleyLieb.HeckeColimitFamilyTrace
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Tree-Bonded Atomic Braid Trace Factorization over `[CommRing K]` (`qou-5zl1`)

Extends `QOU.Mass.AtomTraceFactorisation`, `QOU.MathlibExt.BraidedBlockShiftTrace`, and
`QOU.Hecke.MarkovBondLetter` to **general tree-bonded, variable-width cabled atomic braids**
carrying `Z` proton blocks, `N` neutron blocks, `E` cabled electron blocks, and arbitrary
two-parameter affine bond letters `c_k • g_{i_k} + d_k • 1` over any commutative ring `K`
(`0 sorry`, `0` custom axioms, `0 Real.*`):

1. **Variable-Width Disjoint-Block Multiplicativity & Strand-Offset Erasure
   (`tr_cabledBlockProd_words`):**
   Allocates block `k` to strands `[off_k, off_k + numGen k]` via
   `cabledOffset numGen (k + 1) = cabledOffset numGen k + numGen k + 1`, with unique inter-block
   bridge generators `bridgeIdx numGen k = off_k + numGen k`. Every internal block word lies in
   `MarkovBondLetter.avoiding T (bridgeIdx numGen m)` for **all** `m : ℕ`
   (`wordVal_mem_avoiding_bridge`), and the trace of the left-to-right product of `M` variable-width
   blocks equals `∏_{k < M} tr(wordVal T 0 (w k))`.

2. **Arbitrary Spanning-Tree Two-Parameter Affine Bond Factorization (`tr_treeBondExpr`):**
   Defines binary/spanning tree expressions `TreeBondExpr K A` joining subtrees by general
   two-parameter affine bond letters `c_k • g_{i_k} + d_k • 1`. Whenever `bondGens` is
   duplicate-free and leaf words avoid `bondGens`, structural induction via
   `MarkovBondLetter.tr_bond_letter` proves:
   $$\mathrm{tr}_z(\mathrm{eval}\;T\;e)
     \;=\; \left(\prod_{(i_k, c_k, d_k) \in e.\mathrm{bonds}} (c_k z + d_k)\right)
           \cdot \mathrm{tr}_z(\mathrm{freeEval}\;e).$$

3. **Closed-Form Three-Species Atomic Factorization (`tr_cabledAtomTree` &
   `tr_cabledAtomTree_colimit`):**
   For any tree-bonded atomic braid `W_atom` built over `M` cabled blocks of species
   `sp : ℕ → AtomicBlockSpecies` (`proton`, `neutron`, `electron`, with counts `Z + N + E = M`),
   $$\mathrm{tr}_z(W_{\mathrm{atom}})
     \;=\; \left(\prod_{b \in \mathrm{bonds}} (b_c z + b_d)\right)
           \cdot P_p(z)^Z \cdot P_n(z)^N \cdot P_e(z)^E$$
   on every `BraidedTower` over `[CommRing K]` and concretely on the Schur–Weyl `HeckeLim`
   colimit (`HeckeColimitFamilyTrace.ocneanuMarkovTraceAt`), together with:
   - **`z = 0` specialization (`tr_cabledAtomTree_of_z_eq_zero`,
     `tr_cabledAtomTree_eq_zero_of_bare_bond`):** collapses the bond product to `∏ b_d`, vanishing
     whenever any bare bond carries `b_d = 0`;
   - **Convention-D specialization (`tr_cabledAtomTree_conventionD_cleared`):** over any
     `[CommRing K]` satisfying `(q² + 1) z = q³` (`0` `[Field]` required), clears denominators as
     $$(q^2 + 1)^{|\mathrm{bonds}|}\,\mathrm{tr}_z(W_{\mathrm{atom}})
       \;=\; \left(\prod_{b \in \mathrm{bonds}} (b_c q^3 + b_d (q^2 + 1))\right)
             \cdot P_p(z)^Z \cdot P_n(z)^N \cdot P_e(z)^E.$$

-- Ref: [jones1987] Jones, Ann. Math. 126, 335 (1987)
-/

set_option autoImplicit false

namespace QOU.Molecular.AtomicBraidTraceFactorization

open scoped BigOperators
open QOU.MathlibExt.OcneanuTrace
open QOU.MathlibExt.DisjointBlockTrace
open QOU.MathlibExt.HeckeSandwichReduces
open QOU.MathlibExt.BraidedBlockShiftTrace
open QOU.Hecke.MarkovBondLetter

/-! ## §1. Variable-Width Cabled Strand Windows & Bridge Separation (`[CommRing K]`) -/

section CabledWindows

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- Cumulative starting strand index of block `k` when block `j` uses `numGen j` internal
adjacent braid generators (occupying `numGen j + 1` strands), leaving 1 bridge generator
`bridgeIdx numGen j` between block `j` and block `j + 1`. -/
def cabledOffset (numGen : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => cabledOffset numGen k + numGen k + 1

/-- Bridge generator index `off_k + numGen k` immediately above block `k`'s strand window. -/
def bridgeIdx (numGen : ℕ → ℕ) (k : ℕ) : ℕ :=
  cabledOffset numGen k + numGen k

theorem cabledOffset_succ (numGen : ℕ → ℕ) (k : ℕ) :
    cabledOffset numGen (k + 1) = bridgeIdx numGen k + 1 := rfl

/-- When every block is a 3-strand block (`numGen = fun _ => 2`), `cabledOffset` recovers `3 * k`
and `bridgeIdx` recovers `3 * k + 2` (`AtomTraceFactorisation` layout). -/
theorem cabledOffset_const_two (k : ℕ) :
    cabledOffset (fun _ => 2) k = 3 * k ∧ bridgeIdx (fun _ => 2) k = 3 * k + 2 := by
  induction k with
  | zero => simp [cabledOffset, bridgeIdx]
  | succ n ih =>
    refine ⟨?_, ?_⟩
    · simp only [cabledOffset, ih.1]; omega
    · simp only [bridgeIdx, cabledOffset, ih.1]; omega

theorem cabledOffset_mono (numGen : ℕ → ℕ) {j k : ℕ} (hjk : j ≤ k) :
    cabledOffset numGen j ≤ cabledOffset numGen k := by
  induction k, hjk using Nat.le_induction with
  | base => exact le_rfl
  | succ m _ ih =>
    simp only [cabledOffset]
    omega

theorem bridgeIdx_lt_cabledOffset_of_lt (numGen : ℕ → ℕ) {m k : ℕ} (hmk : m < k) :
    bridgeIdx numGen m < cabledOffset numGen k := by
  have h1 : m + 1 ≤ k := hmk
  have h2 := cabledOffset_mono numGen h1
  rw [cabledOffset_succ] at h2
  omega

theorem bridgeIdx_strictMono (numGen : ℕ → ℕ) {m k : ℕ} (hmk : m < k) :
    bridgeIdx numGen m < bridgeIdx numGen k := by
  have h1 := bridgeIdx_lt_cabledOffset_of_lt numGen hmk
  have h2 : cabledOffset numGen k ≤ bridgeIdx numGen k := Nat.le_add_right _ _
  exact Nat.lt_of_lt_of_le h1 h2

theorem bridgeIdx_mono (numGen : ℕ → ℕ) {k m : ℕ} (hkm : k ≤ m) :
    bridgeIdx numGen k ≤ bridgeIdx numGen m := by
  rcases eq_or_lt_of_le hkm with rfl | hlt
  · exact le_rfl
  · exact le_of_lt (bridgeIdx_strictMono numGen hlt)

theorem bridgeIdx_injective (numGen : ℕ → ℕ) : Function.Injective (bridgeIdx numGen) := by
  intro m k hEq
  rcases lt_trichotomy m k with hlt | rfl | hgt
  · exact absurd hEq (ne_of_lt (bridgeIdx_strictMono numGen hlt))
  · rfl
  · exact absurd hEq (ne_of_gt (bridgeIdx_strictMono numGen hgt))

variable (T : MarkovTrace K A)

/-- An affine letter `(i, a, b)` inside block `k` (`i < numGen k`) lies in `T.H (bridgeIdx numGen k)`. -/
theorem letterVal_mem_H_bridge (numGen : ℕ → ℕ) (k : ℕ) (l : ℕ × K × K)
    (hl : l.1 < numGen k) :
    letterVal T (cabledOffset numGen k) l ∈ T.H (bridgeIdx numGen k) := by
  have hg : T.g (cabledOffset numGen k + l.1) ∈ T.H (bridgeIdx numGen k) :=
    T.H_mono (show cabledOffset numGen k + l.1 + 1 ≤ bridgeIdx numGen k by
      unfold bridgeIdx; omega) (T.g_mem _)
  exact Subalgebra.add_mem _ (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
    (Subalgebra.smul_mem _ hg _)

/-- Every word inside block `k` (`∀ l ∈ w, l.1 < numGen k`) lies in `T.H (bridgeIdx numGen k)`. -/
theorem wordVal_mem_H_bridge (numGen : ℕ → ℕ) (k : ℕ) :
    ∀ w : List (ℕ × K × K), (∀ l ∈ w, l.1 < numGen k) →
      wordVal T (cabledOffset numGen k) w ∈ T.H (bridgeIdx numGen k)
  | [], _ => Subalgebra.one_mem _
  | l :: w, hw =>
    Subalgebra.mul_mem _
      (letterVal_mem_H_bridge T numGen k l (hw l (List.mem_cons_self ..)))
      (wordVal_mem_H_bridge numGen k w (fun l' hl' => hw l' (List.mem_cons_of_mem _ hl')))

/-- **Universal Bridge Avoidance (`wordVal_mem_avoiding_bridge`):**
Every internal word on block `k` (`∀ l ∈ w, l.1 < numGen k`) avoids **every** inter-block bridge
generator `bridgeIdx numGen m` (`m : ℕ`), whether `m < k` or `k ≤ m`. -/
theorem letterVal_mem_avoiding_bridge (numGen : ℕ → ℕ) (k m : ℕ) (l : ℕ × K × K)
    (hl : l.1 < numGen k) :
    letterVal T (cabledOffset numGen k) l ∈ avoiding T (bridgeIdx numGen m) := by
  have hne : cabledOffset numGen k + l.1 ≠ bridgeIdx numGen m := by
    rcases lt_or_ge m k with hlt | hge
    · have hb := bridgeIdx_lt_cabledOffset_of_lt numGen hlt
      omega
    · have hbm := bridgeIdx_mono numGen hge
      have hlt_k : cabledOffset numGen k + l.1 < bridgeIdx numGen k := by
        unfold bridgeIdx; omega
      omega
  have hg : T.g (cabledOffset numGen k + l.1) ∈ avoiding T (bridgeIdx numGen m) :=
    Algebra.subset_adjoin ⟨cabledOffset numGen k + l.1, hne, rfl⟩
  exact Subalgebra.add_mem _ (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
    (Subalgebra.smul_mem _ hg _)

theorem wordVal_mem_avoiding_bridge (numGen : ℕ → ℕ) (k m : ℕ) :
    ∀ w : List (ℕ × K × K), (∀ l ∈ w, l.1 < numGen k) →
      wordVal T (cabledOffset numGen k) w ∈ avoiding T (bridgeIdx numGen m)
  | [], _ => Subalgebra.one_mem _
  | l :: w, hw =>
    Subalgebra.mul_mem _
      (letterVal_mem_avoiding_bridge T numGen k m l (hw l (List.mem_cons_self ..)))
      (wordVal_mem_avoiding_bridge numGen k m w
        (fun l' hl' => hw l' (List.mem_cons_of_mem _ hl')))

/-- Product `blk 0 * blk 1 * ⋯ * blk (M - 1)` of `M` cabled blocks (`1` when `M = 0`). -/
def cabledBlockProd (blk : ℕ → A) : ℕ → A
  | 0 => 1
  | m + 1 => cabledBlockProd blk m * blk m

theorem cabledBlockProd_mem_H (numGen : ℕ → ℕ) (blk : ℕ → A)
    (hlow : ∀ k, blk k ∈ T.H (bridgeIdx numGen k)) :
    ∀ m, cabledBlockProd blk m ∈ T.H (cabledOffset numGen m)
  | 0 => Subalgebra.one_mem _
  | m + 1 => by
    dsimp only [cabledBlockProd]
    have hm : cabledOffset numGen m ≤ cabledOffset numGen (m + 1) :=
      cabledOffset_mono numGen (Nat.le_succ m)
    have hb : bridgeIdx numGen m ≤ cabledOffset numGen (m + 1) := by
      rw [cabledOffset_succ]; omega
    exact Subalgebra.mul_mem _
      (T.H_mono hm (cabledBlockProd_mem_H numGen blk hlow m))
      (T.H_mono hb (hlow m))

/-- **Variable-Width Disjoint-Block Trace Multiplicativity (`tr_cabledBlockProd`):**
On every braided tower, `tr(blk 0 ⋯ blk (M - 1)) = ∏_{k < M} tr(blk k)`. -/
theorem tr_cabledBlockProd [BraidedTower T] (numGen : ℕ → ℕ) (blk : ℕ → A)
    (hlow : ∀ k, blk k ∈ T.H (bridgeIdx numGen k))
    (hhigh : ∀ k, blk k ∈ shifted T (cabledOffset numGen k)) :
    ∀ M, T.tr (cabledBlockProd blk M) = ∏ k ∈ Finset.range M, T.tr (blk k)
  | 0 => by simp [cabledBlockProd, T.tr_one]
  | m + 1 => by
    have hD := disjointBlock_of_braided T
    have hpre : cabledBlockProd blk m ∈ T.H (cabledOffset numGen m) :=
      cabledBlockProd_mem_H T numGen blk hlow m
    rw [cabledBlockProd, hD (cabledOffset numGen m) _ hpre _ (hhigh m),
      tr_cabledBlockProd numGen blk hlow hhigh m, Finset.prod_range_succ]

/-- **Variable-Width Block Multiplicativity + Offset Erasure (`tr_cabledBlockProd_words`):**
For `M` cabled words `w k` (`∀ l ∈ w k, l.1 < numGen k`), the trace of their product at offsets
`cabledOffset numGen k` equals the product of their traces evaluated at offset `0`. -/
theorem tr_cabledBlockProd_words [BraidedTower T] (numGen : ℕ → ℕ)
    (w : ℕ → List (ℕ × K × K)) (hw : ∀ k, ∀ l ∈ w k, l.1 < numGen k) (M : ℕ) :
    T.tr (cabledBlockProd (fun k => wordVal T (cabledOffset numGen k) (w k)) M) =
      ∏ k ∈ Finset.range M, T.tr (wordVal T 0 (w k)) := by
  rw [tr_cabledBlockProd T numGen
    (fun k => wordVal T (cabledOffset numGen k) (w k))
    (fun k => wordVal_mem_H_bridge T numGen k (w k) (hw k))
    (fun k => wordVal_mem_shifted T (cabledOffset numGen k) (w k)) M]
  refine Finset.prod_congr rfl (fun k _ => ?_)
  exact tr_wordVal_shift T (numGen k) (w k) (fun l hl => Nat.le_of_lt (hw k l hl))
    (cabledOffset numGen k)

end CabledWindows

/-! ## §2. General Spanning-Tree Two-Parameter Affine Bond Factorization -/

section TreeBonds

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- Binary tree expression joining cabled block expressions across two-parameter affine bond
letters `c • g_i + d • 1`. Covers linear nuclear chains, star-cabled electron shells, and
branched cluster trees uniformly. -/
inductive TreeBondExpr (K A : Type*) where
  | leaf (x : A) : TreeBondExpr K A
  | bond (left : TreeBondExpr K A) (genIdx : ℕ) (c d : K) (right : TreeBondExpr K A) :
      TreeBondExpr K A

namespace TreeBondExpr

/-- Evaluate `e` inside `A` using `T.g` for bond generators. -/
def eval (T : MarkovTrace K A) : TreeBondExpr K A → A
  | .leaf x => x
  | .bond L i c d R => eval T L * (c • T.g i + d • (1 : A)) * eval T R

/-- Evaluate `e` with every bond letter deleted (replaced by `1`), leaving the product of leaves. -/
def freeEval : TreeBondExpr K A → A
  | .leaf x => x
  | .bond L _ _ _ R => freeEval L * freeEval R

/-- Ordered list of bond triples `(genIdx, c, d)` in `e`. -/
def bonds : TreeBondExpr K A → List (ℕ × K × K)
  | .leaf _ => []
  | .bond L i c d R => (i, c, d) :: (bonds L ++ bonds R)

/-- List of bridge generator indices used by `e`. -/
def bondGens (e : TreeBondExpr K A) : List ℕ :=
  (e.bonds).map Prod.fst

omit [CommRing K] [Ring A] [Algebra K A] in
theorem bondGens_leaf (x : A) : (TreeBondExpr.leaf (K := K) x).bondGens = [] := rfl

omit [CommRing K] [Ring A] [Algebra K A] in
theorem bondGens_bond (L : TreeBondExpr K A) (i : ℕ) (c d : K) (R : TreeBondExpr K A) :
    (TreeBondExpr.bond L i c d R).bondGens = i :: (L.bondGens ++ R.bondGens) := by
  simp [bondGens, bonds, List.map_append]

/-- Predicate stating that every leaf of `e` lies in `avoiding T j`. -/
def LeavesAvoid (T : MarkovTrace K A) (j : ℕ) : TreeBondExpr K A → Prop
  | .leaf x => x ∈ avoiding T j
  | .bond L _ _ _ R => LeavesAvoid T j L ∧ LeavesAvoid T j R

theorem eval_mem_avoiding (T : MarkovTrace K A) {j : ℕ} :
    ∀ e : TreeBondExpr K A, LeavesAvoid T j e → j ∉ e.bondGens → eval T e ∈ avoiding T j
  | .leaf _, hleaf, _ => hleaf
  | .bond L i c d R, ⟨hL, hR⟩, hnot => by
    rw [bondGens_bond] at hnot
    have hne : j ≠ i := fun hEq => hnot (hEq ▸ List.mem_cons_self ..)
    have hjL : j ∉ L.bondGens := fun hm =>
      hnot (List.mem_cons_of_mem _ (List.mem_append_left _ hm))
    have hjR : j ∉ R.bondGens := fun hm =>
      hnot (List.mem_cons_of_mem _ (List.mem_append_right _ hm))
    have heL := eval_mem_avoiding T L hL hjL
    have heR := eval_mem_avoiding T R hR hjR
    have hg : T.g i ∈ avoiding T j := Algebra.subset_adjoin ⟨i, hne.symm, rfl⟩
    have hlet : c • T.g i + d • (1 : A) ∈ avoiding T j :=
      Subalgebra.add_mem _ (Subalgebra.smul_mem _ hg _)
        (Subalgebra.smul_mem _ (Subalgebra.one_mem _) _)
    exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ heL hlet) heR

theorem freeEval_mem_avoiding (T : MarkovTrace K A) {j : ℕ} :
    ∀ e : TreeBondExpr K A, LeavesAvoid T j e → freeEval e ∈ avoiding T j
  | .leaf _, hleaf => hleaf
  | .bond L _ _ _ R, ⟨hL, hR⟩ =>
    Subalgebra.mul_mem _ (freeEval_mem_avoiding T L hL) (freeEval_mem_avoiding T R hR)

/-- **Contextual Spanning-Tree Bond Factorization (`tr_mul_eval_mul`):**
For any `e : TreeBondExpr K A` with duplicate-free `bondGens` whose leaves avoid `e.bondGens`,
and any surrounding factors `p, s : A` avoiding `e.bondGens`,
`tr(p * eval T e * s) = (∏_{(i,c,d) ∈ e.bonds} (c z + d)) * tr(p * freeEval e * s)`. -/
theorem tr_mul_eval_mul (T : MarkovTrace K A) [BraidedTower T] :
    ∀ (e : TreeBondExpr K A) (p s : A),
      e.bondGens.Nodup →
      (∀ j ∈ e.bondGens, LeavesAvoid T j e) →
      (∀ j ∈ e.bondGens, p ∈ avoiding T j ∧ s ∈ avoiding T j) →
      T.tr (p * eval T e * s) =
        ((e.bonds.map fun b => b.2.1 * T.z + b.2.2).prod) * T.tr (p * freeEval e * s)
  | .leaf _, p, s, _, _, _ => by
    simp [eval, freeEval, bonds]
  | .bond L i c d R, p, s, hnodup, hleaves, hps => by
    have hcons : (i :: (L.bondGens ++ R.bondGens)).Nodup := by
      rwa [bondGens_bond] at hnodup
    obtain ⟨hi_not, hLR_nodup⟩ := List.nodup_cons.mp hcons
    have hiL : i ∉ L.bondGens := fun hm => hi_not (List.mem_append_left _ hm)
    have hiR : i ∉ R.bondGens := fun hm => hi_not (List.mem_append_right _ hm)
    have hnodupL : L.bondGens.Nodup := (List.nodup_append.mp hLR_nodup).1
    have hnodupR : R.bondGens.Nodup := (List.nodup_append.mp hLR_nodup).2.1
    have hdisj := (List.nodup_append.mp hLR_nodup).2.2
    have hi_mem : i ∈ (TreeBondExpr.bond L i c d R).bondGens := by
      rw [bondGens_bond]; exact List.mem_cons_self ..
    have hleaf_i := hleaves i hi_mem
    have hp_i : p ∈ avoiding T i := (hps i hi_mem).1
    have hs_i : s ∈ avoiding T i := (hps i hi_mem).2
    have heL_i : eval T L ∈ avoiding T i := eval_mem_avoiding T L hleaf_i.1 hiL
    have heR_i : eval T R ∈ avoiding T i := eval_mem_avoiding T R hleaf_i.2 hiR
    have hrew1 :
        p * eval T (.bond L i c d R) * s =
          (p * eval T L) * (c • T.g i + d • (1 : A)) * (eval T R * s) := by
      simp only [eval, mul_assoc]
    have hstep1 :=
      tr_bond_letter T (Subalgebra.mul_mem _ hp_i heL_i) (Subalgebra.mul_mem _ heR_i hs_i) c d
    have hmemL : ∀ {j}, j ∈ L.bondGens → j ∈ (TreeBondExpr.bond L i c d R).bondGens := by
      intro j hj; rw [bondGens_bond]; exact List.mem_cons_of_mem _ (List.mem_append_left _ hj)
    have hmemR : ∀ {j}, j ∈ R.bondGens → j ∈ (TreeBondExpr.bond L i c d R).bondGens := by
      intro j hj; rw [bondGens_bond]; exact List.mem_cons_of_mem _ (List.mem_append_right _ hj)
    have hleavesL : ∀ j ∈ L.bondGens, LeavesAvoid T j L := fun j hj =>
      (hleaves j (hmemL hj)).1
    have hleavesR : ∀ j ∈ R.bondGens, LeavesAvoid T j R := fun j hj =>
      (hleaves j (hmemR hj)).2
    have hpsL : ∀ j ∈ L.bondGens, p ∈ avoiding T j ∧ (eval T R * s) ∈ avoiding T j := by
      intro j hj
      have hj_all := hmemL hj
      have hj_notR : j ∉ R.bondGens := fun hr => hdisj j hj j hr rfl
      have heR_j : eval T R ∈ avoiding T j :=
        eval_mem_avoiding T R (hleaves j hj_all).2 hj_notR
      exact ⟨(hps j hj_all).1, Subalgebra.mul_mem _ heR_j (hps j hj_all).2⟩
    have hpsR : ∀ j ∈ R.bondGens, (p * freeEval L) ∈ avoiding T j ∧ s ∈ avoiding T j := by
      intro j hj
      have hj_all := hmemR hj
      have hfL_j : freeEval L ∈ avoiding T j :=
        freeEval_mem_avoiding T L (hleaves j hj_all).1
      exact ⟨Subalgebra.mul_mem _ (hps j hj_all).1 hfL_j, (hps j hj_all).2⟩
    have ihL := tr_mul_eval_mul T L p (eval T R * s) hnodupL hleavesL hpsL
    have ihR := tr_mul_eval_mul T R (p * freeEval L) s hnodupR hleavesR hpsR
    rw [hrew1, hstep1]
    rw [show (p * eval T L) * (eval T R * s) = p * eval T L * (eval T R * s) from rfl, ihL]
    rw [show p * freeEval L * (eval T R * s) = (p * freeEval L) * eval T R * s by
      simp only [mul_assoc], ihR]
    simp only [bonds, freeEval, List.map_cons, List.prod_cons, List.map_append, List.prod_append,
      mul_assoc]

/-- **Top-Level Spanning-Tree Bond Factorization (`tr_treeBondExpr`):**
`tr(eval T e) = (∏_{(i,c,d) ∈ e.bonds} (c z + d)) * tr(freeEval e)`. -/
theorem tr_treeBondExpr (T : MarkovTrace K A) [BraidedTower T] (e : TreeBondExpr K A)
    (hnodup : e.bondGens.Nodup)
    (hleaves : ∀ j ∈ e.bondGens, LeavesAvoid T j e) :
    T.tr (eval T e) =
      ((e.bonds.map fun b => b.2.1 * T.z + b.2.2).prod) * T.tr (freeEval e) := by
  have h := tr_mul_eval_mul T e 1 1 hnodup hleaves
    (fun _ _ => ⟨Subalgebra.one_mem _, Subalgebra.one_mem _⟩)
  simpa only [one_mul, mul_one] using h

end TreeBondExpr

end TreeBonds

/-! ## §3. Closed-Form Three-Species Atomic Braid Factorization (`P_p^Z · P_n^N · P_e^E`) -/

section AtomicThreeSpecies

/-- Constituent block species of a cabled atomic braid word (`proton`, `neutron`, `electron`). -/
inductive AtomicBlockSpecies where
  | proton : AtomicBlockSpecies
  | neutron : AtomicBlockSpecies
  | electron : AtomicBlockSpecies
  deriving DecidableEq, Repr

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- Select the internal braid word `(wp, wn, we)` by `AtomicBlockSpecies`. -/
def speciesWord (wp wn we : List (ℕ × K × K)) : AtomicBlockSpecies → List (ℕ × K × K)
  | .proton => wp
  | .neutron => wn
  | .electron => we

/-- Select the internal generator span `(np, nn, ne)` by `AtomicBlockSpecies`. -/
def speciesNumGen (np nn ne : ℕ) : AtomicBlockSpecies → ℕ
  | .proton => np
  | .neutron => nn
  | .electron => ne

omit [CommRing K] in
theorem speciesWord_bound (np nn ne : ℕ) (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (s : AtomicBlockSpecies) :
    ∀ l ∈ speciesWord wp wn we s, l.1 < speciesNumGen np nn ne s := by
  cases s
  · exact hp
  · exact hn
  · exact he

/-- Count of blocks of a given `AtomicBlockSpecies` among `0 … M - 1`. -/
def speciesCount (sp : ℕ → AtomicBlockSpecies) (M : ℕ) (target : AtomicBlockSpecies) : ℕ :=
  ((Finset.range M).filter (fun k => sp k = target)).card

/-- Exact block-count conservation `Z + N + E = M`. -/
theorem speciesCount_sum_eq (sp : ℕ → AtomicBlockSpecies) (M : ℕ) :
    speciesCount sp M .proton + speciesCount sp M .neutron + speciesCount sp M .electron = M := by
  induction M with
  | zero => simp [speciesCount]
  | succ m ih =>
    unfold speciesCount at ih ⊢
    rw [Finset.range_add_one, Finset.filter_insert, Finset.filter_insert, Finset.filter_insert]
    cases sp m <;>
      simp only [↓reduceIte, reduceCtorEq, Finset.mem_filter, Finset.mem_range,
        lt_self_iff_false, false_and, not_false_eq_true, Finset.card_insert_of_notMem] <;>
      omega

/-- Product of `M` three-species trace values collapses to `P_p ^ Z * P_n ^ N * P_e ^ E`. -/
theorem prod_species_traces (sp : ℕ → AtomicBlockSpecies) (Pp Pn Pe : K) :
    ∀ M : ℕ,
      (∏ k ∈ Finset.range M,
        match sp k with
        | .proton => Pp
        | .neutron => Pn
        | .electron => Pe) =
      Pp ^ speciesCount sp M .proton *
        Pn ^ speciesCount sp M .neutron *
        Pe ^ speciesCount sp M .electron
  | 0 => by simp [speciesCount]
  | m + 1 => by
    rw [Finset.prod_range_succ, prod_species_traces sp Pp Pn Pe m]
    unfold speciesCount
    rw [Finset.range_add_one, Finset.filter_insert, Finset.filter_insert, Finset.filter_insert]
    cases sp m <;>
      simp only [↓reduceIte, reduceCtorEq, Finset.mem_filter, Finset.mem_range,
        lt_self_iff_false, false_and, not_false_eq_true, Finset.card_insert_of_notMem, pow_succ] <;>
      ring

/-- Canonical tree-bonded atomic `TreeBondExpr` joining `bonds.length + 1` cabled blocks of
species `sp k ∈ {proton, neutron, electron}` via general two-parameter bond letters `(c_k, d_k)`
at distinct bridge generators `bridgeIdx numGen k`. -/
def cabledAtomChainExpr (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K)) :
    ℕ → List (K × K) → TreeBondExpr K A
  | start, [] =>
      .leaf (wordVal T (cabledOffset (fun k => speciesNumGen np nn ne (sp k)) start)
        (speciesWord wp wn we (sp start)))
  | start, (c, d) :: rest =>
      .bond
        (.leaf (wordVal T (cabledOffset (fun k => speciesNumGen np nn ne (sp k)) start)
          (speciesWord wp wn we (sp start))))
        (bridgeIdx (fun k => speciesNumGen np nn ne (sp k)) start)
        c d
        (cabledAtomChainExpr T sp np nn ne wp wn we (start + 1) rest)

/-- Concrete atomic braid element `W_atom ∈ A` for `bonds.length + 1` cabled proton, neutron,
and electron blocks joined by two-parameter bond letters `c_k • g_{bridge_k} + d_k • 1`. -/
def cabledAtomWord (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K)) (bonds : List (K × K)) : A :=
  TreeBondExpr.eval T (cabledAtomChainExpr T sp np nn ne wp wn we 0 bonds)

theorem cabledAtomChainExpr_bonds (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K)) :
    ∀ (start : ℕ) (bonds : List (K × K)),
      ((cabledAtomChainExpr T sp np nn ne wp wn we start bonds).bonds.map
        fun b => b.2.1 * T.z + b.2.2) =
      bonds.map (fun b => b.1 * T.z + b.2)
  | _, [] => rfl
  | start, (c, d) :: rest => by
    simp [cabledAtomChainExpr, TreeBondExpr.bonds,
      cabledAtomChainExpr_bonds T sp np nn ne wp wn we (start + 1) rest]

theorem cabledAtomChainExpr_bondGens (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K)) :
    ∀ (start : ℕ) (bonds : List (K × K)),
      (cabledAtomChainExpr T sp np nn ne wp wn we start bonds).bondGens =
        (List.range bonds.length).map
          (fun j => bridgeIdx (fun k => speciesNumGen np nn ne (sp k)) (start + j))
  | _, [] => rfl
  | start, (c, d) :: rest => by
    rw [cabledAtomChainExpr, TreeBondExpr.bondGens_bond, TreeBondExpr.bondGens_leaf,
      List.nil_append, cabledAtomChainExpr_bondGens T sp np nn ne wp wn we (start + 1) rest]
    conv_rhs => rw [List.length_cons, List.range_succ_eq_map, List.map_cons, List.map_map]
    simp only [Nat.add_zero]
    congr 1
    refine List.map_congr_left (fun j _ => ?_)
    dsimp [Function.comp]
    congr 1
    omega

theorem cabledAtomChainExpr_freeEval_eq (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K)) :
    ∀ (start : ℕ) (bonds : List (K × K)),
      TreeBondExpr.freeEval (cabledAtomChainExpr T sp np nn ne wp wn we start bonds) =
        ((List.range (bonds.length + 1)).map fun j =>
          wordVal T (cabledOffset (fun k => speciesNumGen np nn ne (sp k)) (start + j))
            (speciesWord wp wn we (sp (start + j)))).prod
  | start, [] => by simp [cabledAtomChainExpr, TreeBondExpr.freeEval]
  | start, _ :: rest => by
    simp only [cabledAtomChainExpr, TreeBondExpr.freeEval]
    rw [cabledAtomChainExpr_freeEval_eq T sp np nn ne wp wn we (start + 1) rest]
    conv_rhs => rw [List.length_cons, List.range_succ_eq_map]
    simp only [List.map_cons, List.prod_cons, Nat.add_zero, List.map_map, Function.comp_def]
    congr 2
    refine List.map_congr_left (fun j _ => ?_)
    have hidx : start + (j + 1) = start + 1 + j := by omega
    rw [hidx]

theorem cabledBlockProd_eq_list_prod (blk : ℕ → A) :
    ∀ M : ℕ, cabledBlockProd blk M = ((List.range M).map blk).prod
  | 0 => rfl
  | m + 1 => by
    rw [cabledBlockProd, cabledBlockProd_eq_list_prod blk m, List.range_succ,
      List.map_append, List.prod_append, List.map_singleton, List.prod_singleton]

theorem cabledAtomChainExpr_leavesAvoid_bridge (T : MarkovTrace K A) (sp : ℕ → AtomicBlockSpecies)
    (np nn ne : ℕ) (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (m : ℕ) :
    ∀ (start : ℕ) (bonds : List (K × K)),
      TreeBondExpr.LeavesAvoid T
        (bridgeIdx (fun k => speciesNumGen np nn ne (sp k)) m)
        (cabledAtomChainExpr T sp np nn ne wp wn we start bonds)
  | start, [] =>
    wordVal_mem_avoiding_bridge T (fun k => speciesNumGen np nn ne (sp k)) start m _
      (speciesWord_bound np nn ne wp wn we hp hn he (sp start))
  | start, _ :: rest =>
    ⟨wordVal_mem_avoiding_bridge T (fun k => speciesNumGen np nn ne (sp k)) start m _
        (speciesWord_bound np nn ne wp wn we hp hn he (sp start)),
     cabledAtomChainExpr_leavesAvoid_bridge T sp np nn ne wp wn we hp hn he m (start + 1) rest⟩

/-- **Main Theorem (`tr_cabledAtomTree` — Exact Closed-Form Atomic Braid Trace Factorization):**
For any tree-bonded atomic braid `W_atom` over `[CommRing K]` with `M = bonds.length + 1` blocks
(`Z` protons, `N` neutrons, `E` cabled electrons) and two-parameter bond letters `(c_k, d_k)`:
$$\mathrm{tr}_z(W_{\mathrm{atom}})
  \;=\; \left(\prod_{(c_k, d_k) \in \mathrm{bonds}} (c_k z + d_k)\right)
        \cdot P_p(z)^Z \cdot P_n(z)^N \cdot P_e(z)^E.$$ -/
theorem tr_cabledAtomTree (T : MarkovTrace K A) [BraidedTower T]
    (sp : ℕ → AtomicBlockSpecies) (np nn ne : ℕ)
    (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (bonds : List (K × K)) :
    T.tr (cabledAtomWord T sp np nn ne wp wn we bonds) =
      ((bonds.map fun b => b.1 * T.z + b.2).prod) *
        (T.tr (wordVal T 0 wp) ^ speciesCount sp (bonds.length + 1) .proton *
         T.tr (wordVal T 0 wn) ^ speciesCount sp (bonds.length + 1) .neutron *
         T.tr (wordVal T 0 we) ^ speciesCount sp (bonds.length + 1) .electron) := by
  let numGen : ℕ → ℕ := fun k => speciesNumGen np nn ne (sp k)
  let expr := cabledAtomChainExpr T sp np nn ne wp wn we 0 bonds
  have hnodup : expr.bondGens.Nodup := by
    rw [cabledAtomChainExpr_bondGens]
    refine List.Nodup.map ?_ List.nodup_range
    intro i j hij
    have h := bridgeIdx_injective numGen hij
    omega
  have hleaves : ∀ j ∈ expr.bondGens, TreeBondExpr.LeavesAvoid T j expr := by
    intro j hj
    rw [cabledAtomChainExpr_bondGens, List.mem_map] at hj
    obtain ⟨m, _, rfl⟩ := hj
    exact cabledAtomChainExpr_leavesAvoid_bridge T sp np nn ne wp wn we hp hn he (0 + m) 0 bonds
  have htree := TreeBondExpr.tr_treeBondExpr T expr hnodup hleaves
  unfold cabledAtomWord
  rw [htree, cabledAtomChainExpr_bonds]
  congr 1
  have hfree :
      TreeBondExpr.freeEval expr =
        cabledBlockProd (fun k => wordVal T (cabledOffset numGen k)
          (speciesWord wp wn we (sp k))) (bonds.length + 1) := by
    rw [cabledAtomChainExpr_freeEval_eq, cabledBlockProd_eq_list_prod]
    simp only [Nat.zero_add]
    rfl
  rw [hfree, tr_cabledBlockProd_words T numGen (fun k => speciesWord wp wn we (sp k))
    (fun k => speciesWord_bound np nn ne wp wn we hp hn he (sp k))]
  have hmatch :
      (∏ k ∈ Finset.range (bonds.length + 1),
        T.tr (wordVal T 0 (speciesWord wp wn we (sp k)))) =
      (∏ k ∈ Finset.range (bonds.length + 1),
        match sp k with
        | .proton => T.tr (wordVal T 0 wp)
        | .neutron => T.tr (wordVal T 0 wn)
        | .electron => T.tr (wordVal T 0 we)) := by
    refine Finset.prod_congr rfl (fun k _ => ?_)
    cases sp k <;> rfl
  rw [hmatch, prod_species_traces]

/-- **`z = 0` Specialization (`tr_cabledAtomTree_of_z_eq_zero`):**
At `z = 0` (the canonical Iwahori–Hecke trace `τ`), the bond prefactor collapses to `∏ d_k`. -/
theorem tr_cabledAtomTree_of_z_eq_zero (T : MarkovTrace K A) [BraidedTower T]
    (hz : T.z = 0) (sp : ℕ → AtomicBlockSpecies) (np nn ne : ℕ)
    (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (bonds : List (K × K)) :
    T.tr (cabledAtomWord T sp np nn ne wp wn we bonds) =
      ((bonds.map Prod.snd).prod) *
        (T.tr (wordVal T 0 wp) ^ speciesCount sp (bonds.length + 1) .proton *
         T.tr (wordVal T 0 wn) ^ speciesCount sp (bonds.length + 1) .neutron *
         T.tr (wordVal T 0 we) ^ speciesCount sp (bonds.length + 1) .electron) := by
  rw [tr_cabledAtomTree T sp np nn ne wp wn we hp hn he bonds, hz]
  congr 1
  induction bonds with
  | nil => rfl
  | cons b rest ih =>
    rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, mul_zero, zero_add, ih]

/-- **Bare-Bond Vanishing at `z = 0` (`tr_cabledAtomTree_eq_zero_of_bare_bond`):**
Whenever `T.z = 0` and at least one bond carries zero identity offset `d_k = 0` (such as a bare
Coulomb crossing `c_k • g_{i_k}`), `tr_0(W_atom) = 0`. -/
theorem tr_cabledAtomTree_eq_zero_of_bare_bond (T : MarkovTrace K A) [BraidedTower T]
    (hz : T.z = 0) (sp : ℕ → AtomicBlockSpecies) (np nn ne : ℕ)
    (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (bonds : List (K × K)) (hbare : ∃ b ∈ bonds, b.2 = 0) :
    T.tr (cabledAtomWord T sp np nn ne wp wn we bonds) = 0 := by
  rw [tr_cabledAtomTree_of_z_eq_zero T hz sp np nn ne wp wn we hp hn he bonds]
  obtain ⟨b, hb_mem, hb0⟩ := hbare
  have hzero : (bonds.map Prod.snd).prod = 0 :=
    List.prod_eq_zero (List.mem_map.mpr ⟨b, hb_mem, hb0⟩)
  rw [hzero, zero_mul]

/-- Helper: `(q² + 1)^|bonds| * ∏ (c_k z + d_k) = ∏ (c_k q³ + d_k (q² + 1))` whenever
`(q² + 1) * z = q³` over any `[CommRing K]`. -/
theorem pow_mul_bond_prod_conventionD {q z : K} (hD : (q ^ 2 + 1) * z = q ^ 3) :
    ∀ bonds : List (K × K),
      (q ^ 2 + 1) ^ bonds.length * (bonds.map fun b => b.1 * z + b.2).prod =
        (bonds.map fun b => b.1 * q ^ 3 + b.2 * (q ^ 2 + 1)).prod
  | [] => by simp
  | (c, d) :: rest => by
    dsimp only [List.length_cons, List.map_cons, List.prod_cons]
    rw [pow_succ (q ^ 2 + 1) rest.length]
    have h1 : (q ^ 2 + 1) * (c * z + d) = c * q ^ 3 + d * (q ^ 2 + 1) := by
      linear_combination c * hD
    have h2 :
        (q ^ 2 + 1) ^ rest.length * (q ^ 2 + 1) *
            ((c * z + d) * (rest.map fun b => b.1 * z + b.2).prod) =
          ((q ^ 2 + 1) * (c * z + d)) *
            ((q ^ 2 + 1) ^ rest.length * (rest.map fun b => b.1 * z + b.2).prod) := by
      ring
    rw [h2, h1, pow_mul_bond_prod_conventionD hD rest]

/-- **Convention-D Specialization over `[CommRing K]` (`tr_cabledAtomTree_conventionD_cleared`):**
Whenever `(q² + 1) * T.z = q³` in `K` (zero `[Field]` assumption required), clearing `(q² + 1)`
across all bonds yields `(q² + 1)^|bonds| · tr_z(W_atom) = ∏ (c_k q³ + d_k (q² + 1)) · P_p^Z P_n^N P_e^E`. -/
theorem tr_cabledAtomTree_conventionD_cleared (T : MarkovTrace K A) [BraidedTower T]
    {q : K} (hD : (q ^ 2 + 1) * T.z = q ^ 3)
    (sp : ℕ → AtomicBlockSpecies) (np nn ne : ℕ)
    (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (bonds : List (K × K)) :
    (q ^ 2 + 1) ^ bonds.length * T.tr (cabledAtomWord T sp np nn ne wp wn we bonds) =
      ((bonds.map fun b => b.1 * q ^ 3 + b.2 * (q ^ 2 + 1)).prod) *
        (T.tr (wordVal T 0 wp) ^ speciesCount sp (bonds.length + 1) .proton *
         T.tr (wordVal T 0 wn) ^ speciesCount sp (bonds.length + 1) .neutron *
         T.tr (wordVal T 0 we) ^ speciesCount sp (bonds.length + 1) .electron) := by
  rw [tr_cabledAtomTree T sp np nn ne wp wn we hp hn he bonds, ← mul_assoc,
    pow_mul_bond_prod_conventionD hD bonds]

end AtomicThreeSpecies

/-! ## §4. Concrete Realization on the Schur–Weyl `HeckeLim` Colimit (`[CommRing K]`) -/

section HeckeColimit

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}
  (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

/-- **Concrete Schur–Weyl `HeckeLim` Colimit Factorization (`tr_cabledAtomTree_colimit`):**
Instantiates `tr_cabledAtomTree` on `ocneanuMarkovTraceAt U hqi` over any `[CommRing K]` with
`q * qi = 1`. -/
theorem tr_cabledAtomTree_colimit
    (sp : ℕ → AtomicBlockSpecies) (np nn ne : ℕ)
    (wp wn we : List (ℕ × K × K))
    (hp : ∀ l ∈ wp, l.1 < np) (hn : ∀ l ∈ wn, l.1 < nn) (he : ∀ l ∈ we, l.1 < ne)
    (bonds : List (K × K)) :
    trFam U (cabledAtomWord (ocneanuMarkovTraceAt U hqi) sp np nn ne wp wn we bonds) =
      ((bonds.map fun b => b.1 * z + b.2).prod) *
        (trFam U (wordVal (ocneanuMarkovTraceAt U hqi) 0 wp)
            ^ speciesCount sp (bonds.length + 1) .proton *
         trFam U (wordVal (ocneanuMarkovTraceAt U hqi) 0 wn)
            ^ speciesCount sp (bonds.length + 1) .neutron *
         trFam U (wordVal (ocneanuMarkovTraceAt U hqi) 0 we)
            ^ speciesCount sp (bonds.length + 1) .electron) :=
  tr_cabledAtomTree (ocneanuMarkovTraceAt U hqi) sp np nn ne wp wn we hp hn he bonds

end HeckeColimit

end QOU.Molecular.AtomicBraidTraceFactorization
