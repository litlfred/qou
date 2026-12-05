/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Topology.Sets.Opens

/-!
# Cutting one set of an open family in two (index bookkeeping)

Moved to Core from `QOU/Transcendental/BraidKnotOctonion/CechSplit.lean` (per-theorem
strangler, bean qou-tnz4), under the same names. These are lattice and membership facts about
the frame `Opens X`: the nonempty-intersection predicates `N3`, `N4`, the split family
`splitFam U v A B` indexed by `Option ι`, its refinement map `splitR v`, and where a point of
`A`, `B` or `U i` lands. No limit, norm or connectedness enters.

The link condition (`split_link`, which needs preconnectedness) and the bijection on Čech `H²`
stay in the Transcendental file.
-/

set_option autoImplicit false

open TopologicalSpace
namespace QOU.CentralExtension.Cech

variable {X : Type} [TopologicalSpace X]

/-- Triple intersection is nonempty. -/
abbrev N3 {κ : Type} (W : κ → Opens X) (i j k : κ) : Prop :=
  ((W i ⊓ W j ⊓ W k : Opens X) : Set X).Nonempty

/-- Quadruple intersection is nonempty. -/
abbrev N4 {κ : Type} (W : κ → Opens X) (i j k l : κ) : Prop :=
  ((W i ⊓ W j ⊓ W k ⊓ W l : Opens X) : Set X).Nonempty

theorem n3_iff {κ : Type} (W : κ → Opens X) (i j k : κ) :
    N3 W i j k ↔ ∃ t, t ∈ W i ∧ t ∈ W j ∧ t ∈ W k := by
  simp only [N3, Set.Nonempty, Opens.coe_inf, Set.mem_inter_iff, SetLike.mem_coe, and_assoc]

theorem n4_iff {κ : Type} (W : κ → Opens X) (i j k l : κ) :
    N4 W i j k l ↔ ∃ t, t ∈ W i ∧ t ∈ W j ∧ t ∈ W k ∧ t ∈ W l := by
  simp only [N4, Set.Nonempty, Opens.coe_inf, Set.mem_inter_iff, SetLike.mem_coe, and_assoc]

variable {ι : Type}

open Classical in
/-- The family obtained by cutting `U v` into `A` (index `none`) and `B`
(index `some v`). -/
noncomputable def splitFam (U : ι → Opens X) (v : ι) (A B : Opens X) : Option ι → Opens X
  | none => A
  | some i => if i = v then B else U i

/-- The index map of the refinement `splitFam U v A B → U`. -/
def splitR (v : ι) : Option ι → ι := fun x => x.elim v id

variable {U : ι → Opens X} {v : ι} {A B : Opens X}

@[simp] theorem splitR_none : splitR v none = v := rfl
@[simp] theorem splitR_some (i : ι) : splitR v (some i) = i := rfl
@[simp] theorem splitFam_none : splitFam U v A B none = A := rfl
@[simp] theorem splitFam_some_v : splitFam U v A B (some v) = B := by simp [splitFam]

theorem splitFam_some_ne {i : ι} (h : i ≠ v) : splitFam U v A B (some i) = U i := by
  simp [splitFam, h]

theorem splitFam_le (hA : A ≤ U v) (hB : B ≤ U v) (x : Option ι) :
    splitFam U v A B x ≤ U (splitR v x) := by
  cases x with
  | none => exact hA
  | some i =>
    by_cases h : i = v
    · subst h; simpa using hB
    · rw [splitFam_some_ne h]; rfl

theorem mem_splitFam_of {t : X} (x : Option ι) (htA : t ∈ A) (htB : t ∈ B)
    (htU : t ∈ U (splitR v x)) : t ∈ splitFam U v A B x := by
  cases x with
  | none => exact htA
  | some i =>
    by_cases h : i = v
    · subst h; simpa using htB
    · rw [splitFam_some_ne h]; exact htU

theorem mem_splitFam_some_of {t : X} (i : ι) (htB : t ∈ B) (htU : t ∈ U i) :
    t ∈ splitFam U v A B (some i) := by
  by_cases h : i = v
  · subst h; simpa using htB
  · rw [splitFam_some_ne h]; exact htU

theorem mem_A_or_B (hcov : U v ≤ A ⊔ B) {t : X} (ht : t ∈ U v) : t ∈ A ∨ t ∈ B := by
  have := hcov ht
  have h2 : t ∈ (A : Set X) ∪ B := by rw [← Opens.coe_sup]; exact this
  exact h2

end QOU.CentralExtension.Cech
