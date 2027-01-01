import QOU.Core.LayeredGluing.Folded
import Mathlib.Data.Finset.Card

/-!
# The edges of the layered triangulation of a 2-bridge link

`folded w` has `m` layers of two tetrahedra. We name its edges. The fold at the bottom has three edges: the two edges `old x` along which it
is folded, and `low`. The tetrahedron `c` of the layer `j` adds the edge `new j c`. The fold at the top glues four edges to one edge.

* `name_next`: the name of an edge does not change along its cycle, if the four names at the top are taken as one (`merge`).
* `exists_onDifferentEdges`: there are at least as many edges as tetrahedra.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- The names of the edges. -/
inductive Name
  | low
  | old (x : Fin 2)
  | new (j : ℕ) (c : Fin 2)
  deriving DecidableEq

/-- The names after a letter: the edges `f` are added. -/
def rename {α : Type*} (L : Bool) (g : Slope → Fin 2 → α) (f : Fin 2 → α) : Slope → Fin 2 → α
  | .a, x => bif L then g .a x else f (1 - x)
  | .b, x => bif L then f (1 - x) else g .b x
  | .d, x => bif L then g .b x else g .a x

variable {m : ℕ}

/-- The letter number `n`. -/
def letterAt (w : Fin (m + 1) → Bool) (n : ℕ) : Bool := if h : n < m + 1 then w ⟨n, h⟩ else false

/-- **The names of the edges below the layer `n`.** -/
def below (w : Fin (m + 1) → Bool) : ℕ → Slope → Fin 2 → Name
  | 0 => rename (letterAt w 0) (fun _ _ => .low) .old
  | n + 1 => rename (letterAt w (n + 1)) (below w n) (.new n)

/-- The name of the edge of a flag, from the names below the layer and the name of the edge that the tetrahedron adds. -/
def nameOf {α : Type*} (g : Slope → Fin 2 → α) (f : Fin 2 → α) (c : Fin 2) (k l : Fin 4) : α :=
  match edgeOf c k l with
  | none => f c
  | some s => g s.1 s.2

/-- The four edges at the top that the fold glues to each other. -/
def IsTopName (w : Fin (m + 1) → Bool) (u : Name) : Prop :=
  u = below w m .a 0 ∨ u = below w m .a 1 ∨ u = below w m .b 0 ∨ u = below w m .b 1

instance (w : Fin (m + 1) → Bool) (u : Name) : Decidable (IsTopName w u) := by unfold IsTopName; infer_instance

/-- Take the four names at the top as one. -/
def merge (w : Fin (m + 1) → Bool) (u : Name) : Name := if IsTopName w u then below w m .a 0 else u

/-- The name of the edge of a flag. -/
def edgeName (w : Fin (m + 1) → Bool) (φ : Flag (m * 2)) : Name :=
  let x := finProdFinEquiv.symm φ.1
  merge w (nameOf (below w x.1) (.new x.1) x.2 φ.2.1 φ.2.2)

variable {w : Fin (m + 1) → Bool}

theorem name_cell (i : Fin m) (c : Fin 2) (k l : Fin 4) :
    edgeName w (cell i c, k, l) = merge w (nameOf (below w i) (.new i) c k l) := by
  simp only [edgeName, cell, Equiv.symm_apply_apply]

/-- Going up through a face, or down, does not change the name. -/
theorem nameOf_cross {α : Type*} (L : Bool) (g : Slope → Fin 2 → α) (f f' : Fin 2 → α) (c : Fin 2) (k l : Fin 4) (hkl : k ≠ l) :
    (isTop k = true → nameOf (rename L g f) f' (cross L c k).1 ((cross L c k).2 l) ((cross L c k).2 k) = nameOf g f c k l) ∧
      (isTop k = false → nameOf g f (cross L c k).1 ((cross L c k).2 l) ((cross L c k).2 k) = nameOf (rename L g f) f' c k l) := by
  constructor <;> intro hk <;> cases L <;> fin_cases c <;> fin_cases k <;>
    first
    | exact absurd hk (by decide)
    | (fin_cases l <;> first | exact absurd rfl hkl | rfl)

/-- The fold at the bottom does not change the name. -/
theorem nameOf_fold_bottom {α : Type*} (L : Bool) (z : α) (f f' : Fin 2 → α) (c : Fin 2) {k l : Fin 4} (hkl : k ≠ l) (hk : isTop k = false) :
    nameOf (rename L (fun _ _ => z) f) f' (fold L c k).1 ((fold L c k).2 l) ((fold L c k).2 k) = nameOf (rename L (fun _ _ => z) f) f' c k l := by
  cases L <;> fin_cases c <;> fin_cases k <;>
    first
    | exact absurd hk (by decide)
    | (fin_cases l <;> first | exact absurd rfl hkl | rfl)

/-- The fold at the top keeps the name or stays among the four edges at the top. -/
theorem nameOf_fold_top {α : Type*} (L : Bool) (g : Slope → Fin 2 → α) (f : Fin 2 → α) (c : Fin 2) {k l : Fin 4} (hkl : k ≠ l) (hk : isTop k = true) :
    let T : α → Prop := fun u => u = rename L g f .a 0 ∨ u = rename L g f .a 1 ∨ u = rename L g f .b 0 ∨ u = rename L g f .b 1
    nameOf g f (fold L c k).1 ((fold L c k).2 l) ((fold L c k).2 k) = nameOf g f c k l ∨
      T (nameOf g f (fold L c k).1 ((fold L c k).2 l) ((fold L c k).2 k)) ∧ T (nameOf g f c k l) := by
  cases L <;> fin_cases c <;> fin_cases k <;>
    first
    | exact absurd hk (by decide)
    | (fin_cases l <;>
        first
        | exact absurd rfl hkl
        | exact .inl rfl
        | (refine .inr ⟨?_, ?_⟩ <;>
            first | exact .inl rfl | exact .inr (.inl rfl) | exact .inr (.inr (.inl rfl)) | exact .inr (.inr (.inr rfl))))

theorem merge_eq {u v : Name} (h : u = v ∨ IsTopName w u ∧ IsTopName w v) : merge w u = merge w v := by
  rcases h with rfl | ⟨h, h'⟩
  · rfl
  · rw [merge, merge, if_pos h, if_pos h']

/-- **The name of an edge does not change along its cycle.** -/
theorem name_next {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) :
    ((folded w).next φ).2.1 ≠ ((folded w).next φ).2.2 ∧ edgeName w ((folded w).next φ) = edgeName w φ := by
  obtain ⟨t, k, l⟩ := φ
  obtain ⟨i, c, rfl⟩ := exists_cell t
  have hφ : k ≠ l := hφ
  constructor
  · intro h
    have h : ((folded w).perm (cell i c) k) l = ((folded w).perm (cell i c) k) k := h
    rw [folded_perm] at h
    have d := (side_side (w := w) i c k).2.2.1
    exact hφ ((d k).symm.trans ((congrArg _ h.symm).trans (d l)))
  have hs : isTop k = true → sideLetter w i k = letterAt w (i + 1) := fun hk => by
    rw [sideLetter, if_pos hk, letterAt, dif_pos (by omega)]; rfl
  have hs' : isTop k = false → sideLetter w i k = letterAt w i := fun hk => by
    rw [sideLetter, if_neg (by rw [hk]; decide), letterAt, dif_pos (by omega)]; rfl
  have hn : (folded w).next (cell i c, k, l) = (cell (side w i c k).1 (side w i c k).2.1, (side w i c k).2.2 l, (side w i c k).2.2 k) := by
    simp only [Gluing.next, folded_partner, folded_perm]
  rw [hn, name_cell, name_cell]
  cases hk : isTop k
  · -- down
    rcases Nat.eq_zero_or_pos i.1 with h0 | h0
    · have ha : across i k = none := by rw [across, if_neg (by rw [hk]; decide), if_pos h0]
      have hy : side w i c k = (i, fold (letterAt w i) c k) := by simp only [side, ha, hs' hk]
      rw [hy, h0]
      exact congrArg _ (nameOf_fold_bottom _ _ _ _ _ hφ hk)
    · have ha : across i k = some ⟨i - 1, by omega⟩ := by rw [across, if_neg (by rw [hk]; decide), if_neg h0.ne']
      have hy : side w i c k = (⟨i - 1, by omega⟩, cross (letterAt w i) c k) := by simp only [side, ha, hs' hk]
      rw [hy]
      have e : below w i = rename (letterAt w i) (below w (i.1 - 1)) (.new (i.1 - 1)) := by
        obtain ⟨n, hn⟩ : ∃ n, i.1 = n + 1 := ⟨i.1 - 1, by omega⟩
        rw [hn]; rfl
      rw [e]
      exact congrArg _ ((nameOf_cross _ _ _ _ c k l hφ).2 hk)
  · -- up
    by_cases h1 : i.1 + 1 < m
    · have ha : across i k = some ⟨i + 1, h1⟩ := by rw [across, if_pos hk, dif_pos h1]
      have hy : side w i c k = (⟨i + 1, h1⟩, cross (letterAt w (i + 1)) c k) := by simp only [side, ha, hs hk]
      rw [hy]
      exact congrArg _ ((nameOf_cross _ _ _ _ c k l hφ).1 hk)
    · have ha : across i k = none := by rw [across, if_pos hk, dif_neg h1]
      have hy : side w i c k = (i, fold (letterAt w (i + 1)) c k) := by simp only [side, ha, hs hk]
      rw [hy]
      have hm : m = i.1 + 1 := by omega
      refine merge_eq ((nameOf_fold_top _ _ _ c hφ hk).imp_right ?_)
      have e : below w m = rename (letterAt w (i.1 + 1)) (below w i) (.new i) := (congrArg (below w) hm).trans rfl
      unfold IsTopName
      rw [e]
      exact id

/-- **There are at least as many edges as tetrahedra.** -/
theorem exists_onDifferentEdges (hm : 0 < m) : ∃ e : Fin (m * 2) → Flag (m * 2), (∀ t, (e t).2.1 ≠ (e t).2.2) ∧ OnDifferentEdges (folded w) e := by
  let A : Finset Name := {.low, .old 0, .old 1} ∪ (Finset.range m ×ˢ Finset.univ).image fun x : ℕ × Fin 2 => .new x.1 x.2
  let B : Finset Name := A \ {below w m .a 1, below w m .b 0, below w m .b 1}
  have hA : A.card = m * 2 + 3 := by
    rw [Finset.card_union_of_disjoint, Finset.card_image_of_injective, Finset.card_product, Finset.card_range, Finset.card_univ, Fintype.card_fin, add_comm]
    · congr 1
    · rintro ⟨a, b⟩ ⟨c, d⟩ h
      cases h; rfl
    · rw [Finset.disjoint_left]
      intro u hu hu'
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hu'
      simp at hu
  have hB : m * 2 ≤ B.card := by
    have h1 := Finset.le_card_sdiff {below w m .a 1, below w m .b 0, below w m .b 1} A
    have h2 : ({below w m .a 1, below w m .b 0, below w m .b 1} : Finset Name).card ≤ 3 := Finset.card_le_three
    have h3 : B.card = (A \ {below w m .a 1, below w m .b 0, below w m .b 1}).card := rfl
    omega
  -- every name belongs to a flag
  have hex : ∀ u ∈ B, ∃ φ : Flag (m * 2), φ.2.1 ≠ φ.2.2 ∧ edgeName w φ = u := by
    intro u hu
    obtain ⟨hu, hu'⟩ := Finset.mem_sdiff.1 hu
    have hmu : merge w u = u := by
      unfold merge
      split_ifs with h
      · rcases h with h | h
        · exact h.symm
        · exact absurd (by simpa using h) hu'
      · rfl
    suffices ∃ (i : Fin m) (c : Fin 2) (k l : Fin 4), k ≠ l ∧ nameOf (below w i) (.new i) c k l = u by
      obtain ⟨i, c, k, l, h1, h2⟩ := this
      exact ⟨(cell i c, k, l), h1, by rw [name_cell, h2, hmu]⟩
    rcases Finset.mem_union.1 hu with hu | hu
    · refine ⟨⟨0, hm⟩, ?_⟩
      change ∃ c k l, k ≠ l ∧ nameOf (rename (letterAt w 0) (fun _ _ => .low) .old) (.new 0) c k l = u
      generalize letterAt w 0 = L
      clear hmu hu'
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      cases L <;> rcases hu with rfl | rfl | rfl
      · exact ⟨0, 2, 3, by decide, rfl⟩
      · exact ⟨0, 0, 3, by decide, rfl⟩
      · exact ⟨0, 1, 2, by decide, rfl⟩
      · exact ⟨0, 2, 3, by decide, rfl⟩
      · exact ⟨0, 0, 2, by decide, rfl⟩
      · exact ⟨0, 1, 3, by decide, rfl⟩
    · obtain ⟨⟨j, c⟩, hj, rfl⟩ := Finset.mem_image.1 hu
      exact ⟨⟨j, Finset.mem_range.1 (Finset.mem_product.1 hj).1⟩, c, 0, 1, by decide, by fin_cases c <;> rfl⟩
  obtain ⟨C, hC, hC'⟩ := Finset.exists_subset_card_eq hB
  let g : Fin (m * 2) ≃ C := (finCongr hC'.symm).trans C.equivFin.symm
  choose f hf hf' using fun t => hex (g t) (hC (g t).2)
  refine ⟨f, hf, fun s t hst => ?_⟩
  have key : ∀ n, ((folded w).next^[n] (f s)).2.1 ≠ ((folded w).next^[n] (f s)).2.2 ∧ edgeName w ((folded w).next^[n] (f s)) = edgeName w (f s) := by
    intro n
    induction n with
    | zero => exact ⟨hf s, rfl⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact ⟨(name_next ih.1).1, (name_next ih.1).2.trans ih.2⟩
  have hflip : edgeName w (AngledGluing.flip (f t)) = edgeName w (f t) := by
    have : ∀ (c' : Fin 2) (k l : Fin 4), edgeOf c' l k = edgeOf c' k l := by decide
    generalize f t = φ
    change merge w (nameOf _ _ _ φ.2.2 φ.2.1) = merge w (nameOf _ _ _ φ.2.1 φ.2.2)
    rw [nameOf, nameOf, this]
    rfl
  have hne : edgeName w (f t) ≠ edgeName w (f s) := by
    rw [hf', hf']
    exact fun h => hst (g.injective (Subtype.ext h)).symm
  constructor <;> intro h <;> obtain ⟨n, hn⟩ := (mem_cycleFlags folded_wellFormed).1 h <;> have h := (key n).2 <;> rw [hn] at h
  · exact hne h
  · exact hne (hflip.symm.trans h)

end QOU.Core.LayeredGluing
