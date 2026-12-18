/-
Copyright (c) 2026 qou contributors. Released under the CC BY 4.0 license.
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Data.List.Perm.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Braided joining of a finite poset of events (F3)

Preregistered hypothesis F3 of `docs/audits/2026-12-07-braided-fixes-prereg.md`.

* **F3a (Cartier–Foata connectivity).** For a finite poset `α`, any two linear extensions are
  joined by a chain of adjacent transpositions, each swapping two incomparable (spacelike)
  neighbours: `linExt_connected`. The core statement `reflTransGen_swap_of_perm` holds for any
  two duplicate-free, order-respecting lists with the same elements, so it covers a `Finset`
  of a partial order as well.
* **F3b (braided joining).** In a braided monoidal category `C`, with `A : α → C` and
  `T A L = (((𝟙_ C) ⊗ A l₁) ⊗ …) ⊗ A lₙ`, each adjacent swap gives an isomorphism built from
  the braiding whiskered on both sides (`swapIso`), so `T A L ≅ T A L'` for any two linear
  extensions: `linExt_tensor_iso`.
* **F3c.** The two ways of reversing three adjacent pieces through these swaps give the same
  morphism (whiskered Yang–Baxter, `localSwap_yang_baxter`), and the over-swap (`β_ P Q`) and the
  under-swap (`(β_ Q P)⁻¹`) agree in a symmetric category (`localSwap_eq_localSwapUnder`).
  No canonicity is claimed in the braided case: over and under swaps need not agree there, so the
  identification `T A L ≅ T A L'` is fixed only up to the braid that is chosen.
-/

namespace MathlibExt.BraidedEventJoin

open CategoryTheory MonoidalCategory BraidedCategory

/-! ## F3a: linear extensions and incomparable swaps -/

section Order

variable {α : Type*} [PartialOrder α]

/-- `L` respects the order: no element is strictly below one that precedes it. -/
def Respects (L : List α) : Prop := L.Pairwise (fun a b => ¬ b < a)

/-- A linear extension of a finite poset: a duplicate-free, order-respecting list containing
every element. -/
def IsLinExt [Fintype α] (L : List α) : Prop :=
  L.Nodup ∧ (∀ a, a ∈ L) ∧ Respects L

/-- One adjacent transposition of two incomparable (spacelike) neighbours. -/
def Swap (L L' : List α) : Prop :=
  ∃ (l₁ l₂ : List α) (a b : α), ¬ a ≤ b ∧ ¬ b ≤ a ∧
    L = l₁ ++ a :: b :: l₂ ∧ L' = l₁ ++ b :: a :: l₂

/-- A swap below a common head is still a swap (put the head into the prefix). -/
theorem Swap.cons {L L' : List α} (x : α) (h : Swap L L') : Swap (x :: L) (x :: L') := by
  obtain ⟨l₁, l₂, a, b, hab, hba, rfl, rfl⟩ := h
  exact ⟨x :: l₁, l₂, a, b, hab, hba, rfl, rfl⟩

theorem reflTransGen_swap_cons {L L' : List α} (x : α)
    (h : Relation.ReflTransGen Swap L L') :
    Relation.ReflTransGen Swap (x :: L) (x :: L') := by
  induction h with
  | refl => exact .refl
  | tail _ hs ih => exact ih.tail (hs.cons x)

/-- Bubbling: an element `x` incomparable to every element of `l₁` moves past all of them
to the front, one incomparable swap at a time. -/
theorem bubble (x : α) (l₂ : List α) :
    ∀ l₁ : List α, (∀ y ∈ l₁, ¬ y ≤ x ∧ ¬ x ≤ y) →
      Relation.ReflTransGen Swap (l₁ ++ x :: l₂) (x :: (l₁ ++ l₂))
  | [], _ => .refl
  | y :: l₁, h => by
    have ih := bubble x l₂ l₁ (fun z hz => h z (List.mem_cons_of_mem _ hz))
    have hy := h y List.mem_cons_self
    refine (reflTransGen_swap_cons y ih).tail ?_
    exact ⟨[], l₁ ++ l₂, y, x, hy.1, hy.2, rfl, rfl⟩

/-- **Cartier–Foata connectivity, list form.** Two duplicate-free order-respecting lists that
are permutations of each other are joined by incomparable adjacent swaps.

Why: write `L' = x :: t'`. In `L = l₁ ++ x :: l₂` every `y ∈ l₁` precedes `x` in `L`, so
`¬ x < y`, and follows `x` in `L'`, so `¬ y < x`; as `y ≠ x` they are incomparable, and `x`
bubbles to the front. The tails `l₁ ++ l₂` and `t'` are again duplicate-free, order-respecting
permutations of each other, so induction finishes. -/
theorem reflTransGen_swap_of_perm :
    ∀ (L' L : List α), L.Nodup → L'.Nodup → Respects L → Respects L' → L.Perm L' →
      Relation.ReflTransGen Swap L L'
  | [], L, _, _, _, _, hp => by
    rw [List.perm_nil.mp hp]
  | x :: t', L, hn, hn', hr, hr', hp => by
    obtain ⟨l₁, l₂, rfl⟩ := List.append_of_mem (hp.symm.subset List.mem_cons_self)
    have hmid : (l₁ ++ x :: l₂).Perm (x :: (l₁ ++ l₂)) := List.perm_middle
    have hpt : (l₁ ++ l₂).Perm t' := (hmid.symm.trans hp).cons_inv
    have hinc : ∀ y ∈ l₁, ¬ y ≤ x ∧ ¬ x ≤ y := by
      intro y hy
      have hyx : y ≠ x := by
        rintro rfl
        have := (List.nodup_append.mp hn).2.2 y hy y List.mem_cons_self
        exact this rfl
      have h1 : ¬ x < y := List.pairwise_append.mp hr |>.2.2 y hy x List.mem_cons_self
      have hyt : y ∈ t' := hpt.subset (List.mem_append_left _ hy)
      have h2 : ¬ y < x := (List.pairwise_cons.mp hr').1 y hyt
      exact ⟨fun h => h2 (lt_of_le_of_ne h hyx), fun h => h1 (lt_of_le_of_ne h hyx.symm)⟩
    refine (bubble x l₂ l₁ hinc).trans (reflTransGen_swap_cons x ?_)
    refine reflTransGen_swap_of_perm t' (l₁ ++ l₂) ?_ (List.nodup_cons.mp hn').2 ?_
      (List.pairwise_cons.mp hr').2 hpt
    · exact (hmid.nodup_iff.mp hn).of_cons
    · exact List.Pairwise.sublist ((List.sublist_cons_self x l₂).append_left l₁) hr

/-- **F3a (Cartier–Foata connectivity).** Any two linear extensions of a finite poset are
joined by a finite chain of adjacent swaps of incomparable elements. They are permutations of
each other (same elements, no duplicates), so `reflTransGen_swap_of_perm` applies. -/
theorem linExt_connected [Fintype α] {L L' : List α} (hL : IsLinExt L) (hL' : IsLinExt L') :
    Relation.ReflTransGen Swap L L' :=
  reflTransGen_swap_of_perm L' L hL.1 hL'.1 hL.2.2 hL'.2.2
    ((List.perm_ext_iff_of_nodup hL.1 hL'.1).2 fun a => ⟨fun _ => hL'.2.1 a, fun _ => hL.2.1 a⟩)

/-- A swap of incomparable neighbours keeps a list order-respecting (sanity check: the chain of
`linExt_connected` can be read as passing through linear extensions). -/
theorem Swap.respects {L L' : List α} (h : Swap L L') (hr : Respects L) : Respects L' := by
  obtain ⟨l₁, l₂, a, b, hab, hba, rfl, rfl⟩ := h
  have hab' : ¬ a < b := fun h => hab h.le
  simp only [Respects, List.pairwise_append, List.pairwise_cons, List.mem_cons,
    forall_eq_or_imp] at hr ⊢
  aesop

end Order

/-! ## F3b: the braided join `T A L` and the swap isomorphisms -/

section Braided

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable {α : Type*} (A : α → C)

/-- Left-folded tensor of the pieces along a list, starting from `X`. -/
def fold (X : C) (L : List α) : C := L.foldl (fun Y a => Y ⊗ A a) X

/-- The braided join `T A L = (((𝟙_ C) ⊗ A l₁) ⊗ …) ⊗ A lₙ`. -/
def T (L : List α) : C := fold A (𝟙_ C) L

/-- Continuing the fold is functorial in the starting object: whisker an iso on the right by
every later piece. -/
def foldIso : {X Y : C} → (X ≅ Y) → (L : List α) → (fold A X L ≅ fold A Y L)
  | _, _, e, [] => e
  | _, _, e, a :: L => foldIso (whiskerRightIso e (A a)) L

/-- The local over-swap `(X ⊗ P) ⊗ Q ≅ (X ⊗ Q) ⊗ P`: reassociate, braid `β_ P Q` whiskered by
`X` on the left, reassociate back. -/
def localSwap (X P Q : C) : (X ⊗ P) ⊗ Q ≅ (X ⊗ Q) ⊗ P :=
  α_ X P Q ≪≫ whiskerLeftIso X (β_ P Q) ≪≫ (α_ X Q P).symm

/-- The local under-swap, using the inverse braiding `(β_ Q P)⁻¹` instead. -/
def localSwapUnder (X P Q : C) : (X ⊗ P) ⊗ Q ≅ (X ⊗ Q) ⊗ P :=
  α_ X P Q ≪≫ whiskerLeftIso X (β_ Q P).symm ≪≫ (α_ X Q P).symm

omit [BraidedCategory C] in
theorem fold_append (X : C) (l₁ l₂ : List α) : fold A X (l₁ ++ l₂) = fold A (fold A X l₁) l₂ :=
  List.foldl_append

/-- The isomorphism of one adjacent swap `l₁ ++ a :: b :: l₂ ↦ l₁ ++ b :: a :: l₂`: the braiding
`β_ (A a) (A b)` whiskered by the prefix `T A l₁` on the left and by the suffix pieces on the
right. -/
def swapIso (l₁ l₂ : List α) (a b : α) :
    T A (l₁ ++ a :: b :: l₂) ≅ T A (l₁ ++ b :: a :: l₂) :=
  eqToIso (fold_append A (𝟙_ C) l₁ (a :: b :: l₂)) ≪≫
    foldIso A (localSwap (fold A (𝟙_ C) l₁) (A a) (A b)) l₂ ≪≫
    eqToIso (fold_append A (𝟙_ C) l₁ (b :: a :: l₂)).symm

/-- The bare shape of an adjacent swap (no order condition is needed to build the iso). -/
def Swap' {α : Type*} (L L' : List α) : Prop :=
  ∃ (l₁ l₂ : List α) (a b : α), L = l₁ ++ a :: b :: l₂ ∧ L' = l₁ ++ b :: a :: l₂

/-- Each step of a chain of swaps gives an isomorphism of braided joins, so does the chain. -/
theorem tensor_iso_of_reflTransGen {L L' : List α} (h : Relation.ReflTransGen Swap' L L') :
    Nonempty (T A L ≅ T A L') := by
  induction h with
  | refl => exact ⟨Iso.refl _⟩
  | tail _ hs ih =>
    obtain ⟨e⟩ := ih
    obtain ⟨l₁, l₂, a, b, rfl, rfl⟩ := hs
    exact ⟨e ≪≫ swapIso A l₁ l₂ a b⟩

/-- **F3b (braided joining).** For any two linear extensions `L`, `L'` of a finite poset, the
braided joins are isomorphic, `T A L ≅ T A L'`, through a composite of whiskered braidings, one
per incomparable swap supplied by `linExt_connected`. -/
theorem linExt_tensor_iso [PartialOrder α] [Fintype α] {L L' : List α}
    (hL : IsLinExt L) (hL' : IsLinExt L') : Nonempty (T A L ≅ T A L') := by
  apply tensor_iso_of_reflTransGen
  refine Relation.ReflTransGen.mono ?_ (linExt_connected hL hL')
  rintro _ _ ⟨l₁, l₂, a, b, -, -, rfl, rfl⟩
  exact ⟨l₁, l₂, a, b, rfl, rfl⟩

/-! ## F3c: Yang–Baxter and symmetric agreement -/

/-- **F3c (whiskered Yang–Baxter).** Reversing three adjacent pieces `P Q R ↦ R Q P` after a
prefix `X`, by swaps at positions 0,1,0 or at positions 1,0,1, gives the same morphism. Why:
after cancelling associators this is `X ◁` (Mathlib's `yang_baxter P Q R`). -/
theorem localSwap_yang_baxter (X P Q R : C) :
    (localSwap X P Q).hom ▷ R ≫ (localSwap (X ⊗ Q) P R).hom ≫ (localSwap X Q R).hom ▷ P =
      (localSwap (X ⊗ P) Q R).hom ≫ (localSwap X P R).hom ▷ Q ≫
        (localSwap (X ⊗ R) P Q).hom := by
  calc _ = 𝟙 _ ⊗≫ X ◁ ((β_ P Q).hom ▷ R ⊗≫ Q ◁ (β_ P R).hom ⊗≫ (β_ Q R).hom ▷ P) ⊗≫ 𝟙 _ := by
          simp only [localSwap, Iso.trans_hom, Iso.symm_hom, whiskerLeftIso_hom]; monoidal
    _ = 𝟙 _ ⊗≫ X ◁ (𝟙 _ ⊗≫ (P ◁ (β_ Q R).hom ⊗≫ (β_ P R).hom ▷ Q ⊗≫ R ◁ (β_ P Q).hom)
          ⊗≫ 𝟙 _) ⊗≫ 𝟙 _ := by rw [yang_baxter']
    _ = _ := by
          simp only [localSwap, Iso.trans_hom, Iso.symm_hom, whiskerLeftIso_hom]; monoidal

/-- **F3c (over = under when symmetric).** In a symmetric category the over-swap and the
under-swap coincide, since `β_ P Q = (β_ Q P)⁻¹` there. (In a braided category nothing here makes them
agree; no canonicity is claimed.) -/
theorem localSwap_eq_localSwapUnder {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [SymmetricCategory C] (X P Q : C) : localSwap X P Q = localSwapUnder X P Q := by
  have : β_ P Q = (β_ Q P).symm := Iso.ext (SymmetricCategory.braiding_swap_eq_inv_braiding Q P)
  simp only [localSwap, localSwapUnder, this]

end Braided

end MathlibExt.BraidedEventJoin
