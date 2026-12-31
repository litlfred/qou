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

* `ckSubgroup_eq_lcs`, `ckRel_iff_mem_lcs`: when `g` generates `G`, `ckSubgroup g (n + 1) = Γ_n`,
  so group-level `C_{n+1}`-equivalence is exactly congruence modulo `Γ_n`.

Not in this file: the identification of this model with claspers in a 3-manifold (cited in the
audit); closed braids and Markov moves.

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

/-! ## The converse for a generating family -/

/-- For a tree `t` and the normal subgroup `N = ckSubgroup g (t.numLeaves + 1)`: if `g` generates
`G`, then `t.eval g` is central modulo `N`. -/
theorem CTree.eval_central_mod (g : ι → G) (hg : Subgroup.closure (Set.range g) = ⊤)
    {k : ℕ} (t : CTree ι) (ht : k ≤ t.numLeaves) (b : G) :
    ⁅t.eval g, b⁆ ∈ ckSubgroup g (k + 1) := by
  have hb : b ∈ Subgroup.closure (Set.range g) := by rw [hg]; exact Subgroup.mem_top b
  -- the elements commuting with `t.eval g` modulo `N` form a subgroup containing the generators
  let N := ckSubgroup g (k + 1)
  let C : Subgroup G := (Subgroup.centralizer {(QuotientGroup.mk' N (t.eval g))}).comap
    (QuotientGroup.mk' N)
  have hgen : Set.range g ⊆ C := by
    rintro _ ⟨i, rfl⟩
    have hmem : ⁅t.eval g, g i⁆ ∈ N :=
      ckSubgroup_antitone g (Nat.succ_le_succ ht)
        (eval_mem_ckSubgroup g (CTree.node t (CTree.leaf i)))
    have h1 : (QuotientGroup.mk' N) ⁅t.eval g, g i⁆ = 1 :=
      (QuotientGroup.eq_one_iff _).mpr hmem
    rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm] at h1
    show (QuotientGroup.mk' N) (g i) ∈ Subgroup.centralizer {(QuotientGroup.mk' N (t.eval g))}
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    rw [Set.mem_singleton_iff] at hx
    subst hx
    exact h1
  have hbC : b ∈ C := (Subgroup.closure_le C).mpr hgen hb
  have hcomm : (QuotientGroup.mk' N) (t.eval g) * (QuotientGroup.mk' N) b =
      (QuotientGroup.mk' N) b * (QuotientGroup.mk' N) (t.eval g) :=
    (Subgroup.mem_centralizer_iff.mp hbC) _ (Set.mem_singleton _)
  have h1 : (QuotientGroup.mk' N) ⁅t.eval g, b⁆ = 1 := by
    rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
    exact hcomm
  exact (QuotientGroup.eq_one_iff _).mp h1

/-- If `g` generates `G`, then `⁅ckSubgroup g k, ⊤⁆ ≤ ckSubgroup g (k + 1)`. -/
theorem commutator_ckSubgroup_top_le (g : ι → G) (hg : Subgroup.closure (Set.range g) = ⊤)
    (k : ℕ) : ⁅ckSubgroup g k, (⊤ : Subgroup G)⁆ ≤ ckSubgroup g (k + 1) := by
  let N := ckSubgroup g (k + 1)
  -- the elements central modulo `N` form a normal subgroup containing the tree values
  have hle : ckSubgroup g k ≤ (Subgroup.center (G ⧸ N)).comap (QuotientGroup.mk' N) := by
    apply Subgroup.normalClosure_le_normal
    rintro x ⟨t, ht, rfl⟩
    show (QuotientGroup.mk' N) (t.eval g) ∈ Subgroup.center (G ⧸ N)
    rw [Subgroup.mem_center_iff]
    intro q
    obtain ⟨b, rfl⟩ := QuotientGroup.mk'_surjective N q
    have h1 : (QuotientGroup.mk' N) ⁅t.eval g, b⁆ = 1 :=
      (QuotientGroup.eq_one_iff _).mpr (t.eval_central_mod g hg ht b)
    rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm] at h1
    exact h1.symm
  rw [Subgroup.commutator_le]
  intro a ha b _
  have hc : (QuotientGroup.mk' N) a ∈ Subgroup.center (G ⧸ N) := hle ha
  have h1 : (QuotientGroup.mk' N) ⁅a, b⁆ = 1 := by
    rw [map_commutatorElement, commutatorElement_eq_one_iff_mul_comm]
    exact ((Subgroup.mem_center_iff.mp hc) _).symm
  exact (QuotientGroup.eq_one_iff _).mp h1

/-- If `g` generates `G`, the `n`-th term of the lower central series lies in
`ckSubgroup g (n + 1)`. -/
theorem lcs_le_ckSubgroup (g : ι → G) (hg : Subgroup.closure (Set.range g) = ⊤) (n : ℕ) :
    (⊤ : Subgroup G).lowerCentralSeries n ≤ ckSubgroup g (n + 1) := by
  induction n with
  | zero =>
    rw [Subgroup.lowerCentralSeries_zero, ← hg, Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    exact leaf_mem_ckSubgroup g i
  | succ n ih =>
    rw [Subgroup.lowerCentralSeries_succ]
    exact le_trans (Subgroup.commutator_mono ih le_rfl) (commutator_ckSubgroup_top_le g hg (n + 1))

/-- **For a generating family, `C_k`-trees generate exactly the `k`-th term of the lower central
series**: `ckSubgroup g (n + 1) = Γ_n`. So group-level `C_{n+1}`-equivalence is congruence modulo
`Γ_n`. -/
theorem ckSubgroup_eq_lcs (g : ι → G) (hg : Subgroup.closure (Set.range g) = ⊤) (n : ℕ) :
    ckSubgroup g (n + 1) = (⊤ : Subgroup G).lowerCentralSeries n :=
  le_antisymm (ckSubgroup_le_lcs g (n + 1)) (lcs_le_ckSubgroup g hg n)

/-- For a generating family, `CkRel g (n + 1) a b` iff `a⁻¹ b ∈ Γ_n`. -/
theorem ckRel_iff_mem_lcs (g : ι → G) (hg : Subgroup.closure (Set.range g) = ⊤) (n : ℕ)
    (a b : G) : CkRel g (n + 1) a b ↔ a⁻¹ * b ∈ (⊤ : Subgroup G).lowerCentralSeries n := by
  unfold CkRel
  rw [ckSubgroup_eq_lcs g hg n]

end QOU.BraidsAndKnots.Clasper
