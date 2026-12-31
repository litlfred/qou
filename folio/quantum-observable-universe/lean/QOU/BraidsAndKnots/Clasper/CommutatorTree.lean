import Mathlib.Algebra.Group.Commutator
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.Clasper.CommutatorTree`

Stage 1 of the formalisation of Habiro's theorem on Brunnian links (bean `qou-q64u`; plan and
verbatim statements in `docs/audits/2026-12-31-habiro-clasper-plan.md`): the group-level model
of tree claspers.

In Habiro's calculus a *`C_k`-tree* is a strict tree clasper with `k + 1` disk-leaves, and a
`C_k`-move is surgery along it. For a string link or a pure braid, surgery along a simple
`C_k`-tree inserts an iterated commutator of `k` generators `A_{ij}` of the pure braid group
(`k = 1`: one generator, a crossing change; `k = 2`: `[A_{ij}, A_{jl}]`). This file takes that
as the definition, in any group `G` with a family `g : ι → G` of generators:

* `CTree ι`: binary trees with leaves labelled by `ι`; `CTree.eval g t` is the iterated group
  commutator along `t`; `CTree.numLeaves t` is the degree.
* `ckSubgroup g k`: the normal closure of the values of trees with at least `k` leaves.
* `CkRel g k a b`: `a⁻¹ b ∈ ckSubgroup g k`, the group-level `C_k`-equivalence.

## Results

* `CkRel.equivalence`, `CkRel.mono` (`C_{k+1}`-equivalence implies `C_k`-equivalence),
  `CkRel.mul_left`, `CkRel.mul_right` (it is a congruence), `leaf_mem_ckSubgroup` (a generator
  is a `C_1`-tree: a crossing change is a `C_1`-move).
* `lcs_commutator_le`: `[Γ_i, Γ_j] ≤ Γ_{i+j+1}` for the lower central series
  `Γ_n = (⊤ : Subgroup G).lowerCentralSeries n` (`Γ_0 = G`), from the three subgroups lemma.
* `CTree.eval_mem_lcs`: the value of a tree with `k` leaves lies in `Γ_{k-1}`.
* `ckSubgroup_le_lcs`: `ckSubgroup g k ≤ Γ_{k-1}`. So `C_k`-equivalent elements are congruent
  modulo the `k`-th term of the lower central series (in the convention `Γ₁ = G` of the
  literature).

Not in this file: the identification of this model with claspers in a 3-manifold (cited in the
audit); closed braids and Markov moves; the converse inclusion `Γ_{k-1} ≤ ckSubgroup g k` when
`g` generates `G`.

-- Ref: [habiro2000claspers] Claspers and finite type invariants of links, §3
-- Ref: [habiro2007brunnian] Brunnian links, claspers and Goussarov–Vassiliev finite type invariants, §2.2
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.Clasper

open scoped commutatorElement

/-- Binary trees with leaves labelled by `ι`. -/
inductive CTree (ι : Type*) : Type _
  | leaf : ι → CTree ι
  | node : CTree ι → CTree ι → CTree ι

namespace CTree

variable {ι : Type*} {G : Type*} [Group G]

/-- Number of leaves: the degree of the tree. -/
def numLeaves : CTree ι → ℕ
  | leaf _ => 1
  | node l r => numLeaves l + numLeaves r

theorem numLeaves_pos (t : CTree ι) : 0 < t.numLeaves := by
  induction t with
  | leaf _ => exact Nat.one_pos
  | node l r ihl _ => exact Nat.add_pos_left ihl _

/-- The iterated group commutator along a tree. -/
def eval (g : ι → G) : CTree ι → G
  | leaf i => g i
  | node l r => ⁅eval g l, eval g r⁆

end CTree

variable {ι : Type*} {G : Type*} [Group G]

/-- Normal closure of the values of trees with at least `k` leaves. -/
def ckSubgroup (g : ι → G) (k : ℕ) : Subgroup G :=
  Subgroup.normalClosure {x | ∃ t : CTree ι, k ≤ t.numLeaves ∧ t.eval g = x}

instance ckSubgroup_normal (g : ι → G) (k : ℕ) : (ckSubgroup g k).Normal :=
  Subgroup.normalClosure_normal

theorem ckSubgroup_antitone (g : ι → G) : Antitone (ckSubgroup g) := by
  intro k k' hkk'
  apply Subgroup.normalClosure_mono
  rintro x ⟨t, ht, rfl⟩
  exact ⟨t, le_trans hkk' ht, rfl⟩

/-- A tree value lies in the subgroup of its degree. -/
theorem eval_mem_ckSubgroup (g : ι → G) (t : CTree ι) : t.eval g ∈ ckSubgroup g t.numLeaves :=
  Subgroup.subset_normalClosure ⟨t, le_rfl, rfl⟩

/-- A generator is the value of a tree with one leaf: a crossing change is a `C_1`-move. -/
theorem leaf_mem_ckSubgroup (g : ι → G) (i : ι) : g i ∈ ckSubgroup g 1 :=
  eval_mem_ckSubgroup g (CTree.leaf i)

/-- Group-level `C_k`-equivalence: `a⁻¹ b` is a product of conjugates of values of trees with at
least `k` leaves and their inverses. -/
def CkRel (g : ι → G) (k : ℕ) (a b : G) : Prop := a⁻¹ * b ∈ ckSubgroup g k

theorem CkRel.refl (g : ι → G) (k : ℕ) (a : G) : CkRel g k a a := by
  unfold CkRel; rw [inv_mul_cancel]; exact Subgroup.one_mem _

theorem CkRel.symm {g : ι → G} {k : ℕ} {a b : G} (h : CkRel g k a b) : CkRel g k b a := by
  unfold CkRel at *
  have := Subgroup.inv_mem _ h
  rwa [mul_inv_rev, inv_inv] at this

theorem CkRel.trans {g : ι → G} {k : ℕ} {a b c : G} (h₁ : CkRel g k a b) (h₂ : CkRel g k b c) :
    CkRel g k a c := by
  unfold CkRel at *
  have := Subgroup.mul_mem _ h₁ h₂
  rwa [mul_assoc, mul_inv_cancel_left] at this

theorem CkRel.equivalence (g : ι → G) (k : ℕ) : Equivalence (CkRel g k) :=
  ⟨CkRel.refl g k, CkRel.symm, CkRel.trans⟩

/-- `C_{k'}`-equivalence implies `C_k`-equivalence for `k ≤ k'`. -/
theorem CkRel.mono {g : ι → G} {k k' : ℕ} (hkk' : k ≤ k') {a b : G} (h : CkRel g k' a b) :
    CkRel g k a b :=
  ckSubgroup_antitone g hkk' h

theorem CkRel.mul_left {g : ι → G} {k : ℕ} {a b : G} (h : CkRel g k a b) (c : G) :
    CkRel g k (c * a) (c * b) := by
  unfold CkRel at *
  rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left]

theorem CkRel.mul_right {g : ι → G} {k : ℕ} {a b : G} (h : CkRel g k a b) (c : G) :
    CkRel g k (a * c) (b * c) := by
  unfold CkRel at *
  have := (ckSubgroup_normal g k).conj_mem _ h c⁻¹
  simpa [mul_assoc] using this

/-! ## Lower central series -/

/-- Three subgroups lemma with a normal target: if `⁅⁅H₂, H₃⁆, H₁⁆` and `⁅⁅H₃, H₁⁆, H₂⁆` lie in a
normal subgroup `N`, so does `⁅⁅H₁, H₂⁆, H₃⁆`. -/
theorem commutator_commutator_le_of_rotate {H₁ H₂ H₃ N : Subgroup G} [N.Normal]
    (h1 : ⁅⁅H₂, H₃⁆, H₁⁆ ≤ N) (h2 : ⁅⁅H₃, H₁⁆, H₂⁆ ≤ N) : ⁅⁅H₁, H₂⁆, H₃⁆ ≤ N := by
  have key : ∀ K : Subgroup G, K ≤ N ↔ K.map (QuotientGroup.mk' N) = ⊥ := by
    intro K
    rw [Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk']
  rw [key, Subgroup.map_commutator, Subgroup.map_commutator] at h1 h2 ⊢
  exact Subgroup.commutator_commutator_eq_bot_of_rotate h1 h2

/-- `[Γ_i, Γ_j] ≤ Γ_{i+j+1}` for the lower central series of `G` (`Γ_0 = G`). -/
theorem lcs_commutator_le (i j : ℕ) :
    ⁅(⊤ : Subgroup G).lowerCentralSeries i, (⊤ : Subgroup G).lowerCentralSeries j⁆ ≤
      (⊤ : Subgroup G).lowerCentralSeries (i + j + 1) := by
  induction j generalizing i with
  | zero => exact le_of_eq rfl
  | succ j ih =>
    rw [Subgroup.lowerCentralSeries_succ, Subgroup.commutator_comm]
    have hN : (⊤ : Subgroup G).lowerCentralSeries (i + (j + 1) + 1) =
        (⊤ : Subgroup G).lowerCentralSeries (i + j + 1 + 1) := by
      congr 1
    rw [hN]
    apply commutator_commutator_le_of_rotate
    · -- ⁅⁅⊤, Γ_i⁆, Γ_j⁆ ≤ Γ_{i+j+2}
      rw [Subgroup.commutator_comm (⊤ : Subgroup G), ← Subgroup.lowerCentralSeries_succ]
      have := ih (i + 1)
      have hidx : i + 1 + j + 1 = i + j + 1 + 1 := by omega
      rwa [hidx] at this
    · -- ⁅⁅Γ_i, Γ_j⁆, ⊤⁆ ≤ Γ_{i+j+2}
      rw [Subgroup.lowerCentralSeries_succ]
      exact Subgroup.commutator_mono (ih i) le_rfl

/-- The value of a tree with `k` leaves lies in `Γ_{k-1}`. -/
theorem CTree.eval_mem_lcs (g : ι → G) (t : CTree ι) :
    t.eval g ∈ (⊤ : Subgroup G).lowerCentralSeries (t.numLeaves - 1) := by
  induction t with
  | leaf i => exact Subgroup.mem_top _
  | node l r ihl ihr =>
    have hl := l.numLeaves_pos
    have hr := r.numLeaves_pos
    have hmem : ⁅l.eval g, r.eval g⁆ ∈
        (⊤ : Subgroup G).lowerCentralSeries ((l.numLeaves - 1) + (r.numLeaves - 1) + 1) :=
      lcs_commutator_le _ _ (Subgroup.commutator_mem_commutator ihl ihr)
    have hidx : (l.numLeaves - 1) + (r.numLeaves - 1) + 1 = (l.numLeaves + r.numLeaves) - 1 := by
      omega
    simpa only [CTree.eval, CTree.numLeaves, hidx] using hmem

/-- `C_k`-trees lie in the `k`-th term of the lower central series: `ckSubgroup g k ≤ Γ_{k-1}`. -/
theorem ckSubgroup_le_lcs (g : ι → G) (k : ℕ) :
    ckSubgroup g k ≤ (⊤ : Subgroup G).lowerCentralSeries (k - 1) := by
  apply Subgroup.normalClosure_le_normal
  rintro x ⟨t, ht, rfl⟩
  exact Subgroup.lowerCentralSeries_antitone _ (Nat.sub_le_sub_right ht 1) (t.eval_mem_lcs g)

/-- `C_k`-equivalent elements are congruent modulo `Γ_{k-1}`. -/
theorem CkRel.mem_lcs {g : ι → G} {k : ℕ} {a b : G} (h : CkRel g k a b) :
    a⁻¹ * b ∈ (⊤ : Subgroup G).lowerCentralSeries (k - 1) :=
  ckSubgroup_le_lcs g k h

end QOU.BraidsAndKnots.Clasper
