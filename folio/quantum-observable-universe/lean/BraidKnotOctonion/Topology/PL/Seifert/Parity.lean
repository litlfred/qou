/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Fans
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Data.Sym.Sym2

set_option autoImplicit false

/-!
# The Euler characteristic of a surface with one boundary curve is odd

* `sign_eq_of_fibers` : let `f` be a permutation of `X`, and let its cycles be the fibres of a map from `X` onto a set with `n` elements. Then
  `sign f = (-1) ^ (|X| + n)`.
* `eul_mod_four` : **a triangulated oriented surface whose boundary is one loop has odd Euler characteristic**: `2 χ ≡ 2 mod 4`.

*Proof.* Let `X` be the set of the directed edges, both directions of each edge. Three permutations act on `X`: `r` goes to the next edge of
the face on the left, where the outside of the boundary is one more face; `s` reverses each edge; and `s r⁻¹` turns around the vertex where
the edge begins. Their cycles are the `F + 1` faces, the `E` edges and the `V` vertices. The sign is multiplicative and `|X| = 2 E`, so
`V + E + F + 1` is even.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Shelling

open Finset Equiv Equiv.Perm

/-- The sign of a permutation with one cycle. -/
lemma sign_of_transitive {X : Type*} [Fintype X] [DecidableEq X] [Nonempty X] (f : Perm X) (h : ∀ x y, f.SameCycle x y) :
    sign f = -(-1) ^ Fintype.card X := by
  rcases subsingleton_or_nontrivial X with hs | hn
  · obtain ⟨x⟩ := ‹Nonempty X›
    rw [Subsingleton.elim f 1, Perm.sign_one, Fintype.card_eq_one_iff.2 ⟨x, fun y => Subsingleton.elim _ _⟩]; simp
  · have hne : ∀ x, f x ≠ x := fun x hx => by
      obtain ⟨y, hy⟩ := exists_ne x
      exact hy (((h x y).eq_of_left hx).symm)
    obtain ⟨x⟩ := ‹Nonempty X›
    have hc : f.IsCycle := ⟨x, hne x, fun y _ => h x y⟩
    rw [hc.sign, show f.support = univ from eq_univ_of_forall fun x => mem_support.2 (hne x), card_univ]

/-- **The sign from the number of the cycles.** -/
theorem sign_eq_of_fibers {V : Type*} [DecidableEq V] (n : ℕ) : ∀ {X : Type} [Fintype X] [DecidableEq X] (f : Perm X) (o : X → V),
    (∀ x, o (f x) = o x) → (∀ x y, o x = o y → f.SameCycle x y) → (univ.image o).card = n → sign f = (-1) ^ (Fintype.card X + n) := by
  induction n with
  | zero =>
    intro X _ _ f o _ _ hn
    have hX : IsEmpty X := ⟨fun x => by
      have := card_eq_zero.1 hn ▸ mem_image_of_mem o (mem_univ x); simp at this⟩
    rw [Subsingleton.elim f 1, Perm.sign_one, Fintype.card_eq_zero]; simp
  | succ n ih =>
    intro X _ _ f o ho htr hn
    obtain ⟨v, hv⟩ := card_pos.1 (by omega : 0 < (univ.image o).card)
    obtain ⟨x₀, -, hx₀⟩ := mem_image.1 hv
    have hp : ∀ x, o (f x) = v ↔ o x = v := fun x => by rw [ho]
    have hp' : ∀ x, (fun x => ¬o x = v) (f x) ↔ (fun x => ¬o x = v) x := fun x => by simp only [ho]
    have e : f = Perm.subtypeCongr (p := fun x => o x = v) (f.subtypePerm hp) (f.subtypePerm hp') := by
      ext x
      by_cases h : o x = v
      · exact (Perm.subtypeCongr.left_apply (p := fun x => o x = v) (f.subtypePerm hp) (f.subtypePerm hp') h).symm
      · exact (Perm.subtypeCongr.right_apply (p := fun x => o x = v) (f.subtypePerm hp) (f.subtypePerm hp') h).symm
    haveI : Nonempty {x // o x = v} := ⟨⟨x₀, hx₀⟩⟩
    have h1 : sign (f.subtypePerm hp) = -(-1) ^ Fintype.card {x // o x = v} :=
      sign_of_transitive _ fun x y => by rw [sameCycle_subtypePerm]; exact htr _ _ (x.2.trans y.2.symm)
    have h2 : sign (f.subtypePerm hp') = (-1) ^ (Fintype.card {x // ¬o x = v} + n) :=
      ih (f.subtypePerm hp') (fun x => o x.1) (fun x => ho x.1) (fun x y h => by rw [sameCycle_subtypePerm]; exact htr _ _ h) (by
        have : (univ.image fun x : {x // ¬o x = v} => o x.1) = (univ.image o).erase v := by
          ext w
          simp only [mem_image, mem_univ, true_and, mem_erase, Subtype.exists]
          constructor
          · rintro ⟨x, h, rfl⟩; exact ⟨h, x, rfl⟩
          · rintro ⟨h, x, rfl⟩; exact ⟨x, h, rfl⟩
        rw [this, card_erase_of_mem hv, hn]; rfl)
    have h3 := Fintype.card_subtype_compl fun x => o x = v
    have h4 := Fintype.card_subtype_le fun x => o x = v
    rw [e, sign_subtypeCongr, h1, h2, neg_mul, ← pow_add, show Fintype.card X + (n + 1) =
      (Fintype.card {x // o x = v} + (Fintype.card {x // ¬o x = v} + n)) + 1 by omega, pow_succ, mul_neg_one]

section surface

variable {V T : Type} [DecidableEq V] [Fintype T] [DecidableEq T]

/-- **Twice the Euler characteristic of a surface whose boundary is one loop is `2` modulo `4`.** -/
theorem eul_mod_four {tri : T → Fin 3 → V} (hinj : ∀ t, Function.Injective (tri t))
    (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1))) (hfan : ∀ v, FanOn tri univ v) (hloop : IsLoop (bd tri univ)) :
    ∃ χ : ℤ, eul tri univ = 2 * χ ∧ Odd χ := by
  set B := bd tri univ with hB
  have mD : ∀ {t k}, (tri t k, tri t (k + 1)) ∈ dirs tri univ := fun {t k} => mem_dirs.2 ⟨t, mem_univ _, k, rfl⟩
  have co : ∀ {t k u l}, (tri t k, tri t (k + 1)) = (tri u l, tri u (l + 1)) → t = u ∧ k = l := fun {t k u l} h => by
    have := @hcoh (t, k) (u, l) h; exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩
  have mB : ∀ {a b}, (a, b) ∈ B ↔ (a, b) ∈ dirs tri univ ∧ (b, a) ∉ dirs tri univ := mem_bd
  -- the directed edges, in both directions
  let D : Finset (V × V) := dirs tri univ ∪ B.image Prod.swap
  have hD : ∀ {a b}, (a, b) ∈ D ↔ (a, b) ∈ dirs tri univ ∨ (b, a) ∈ B := fun {a b} => by
    rw [mem_union, mem_image_swap]; exact Iff.rfl
  have hDs : ∀ {a b}, (a, b) ∈ D → (b, a) ∈ D := fun {a b} h => by
    rcases hD.1 h with h | h
    · by_cases h' : (b, a) ∈ dirs tri univ
      · exact hD.2 (Or.inl h')
      · exact hD.2 (Or.inr (mB.2 ⟨h, h'⟩))
    · exact hD.2 (Or.inl (mB.1 h).1)
  have hDne : ∀ {a b}, (a, b) ∈ D → a ≠ b := fun {a b} h => by
    have key : ∀ {a b}, (a, b) ∈ dirs tri univ → a ≠ b := fun {a b} h => by
      obtain ⟨t, -, k, e⟩ := mem_dirs.1 h
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
      exact fun h => absurd (hinj t h) ((by decide : ∀ k : Fin 3, k ≠ k + 1) k)
    rcases hD.1 h with h | h
    exacts [key h, (key (mB.1 h).1).symm]
  let X := {e // e ∈ D}
  -- the next edge of the face on the left
  let N : V × V → V × V → Prop := fun x y => (∃ t k, x = (tri t k, tri t (k + 1)) ∧ y = (tri t (k + 1), tri t (k + 1 + 1))) ∨
    ((x.2, x.1) ∈ B ∧ y.1 = x.2 ∧ (y.2, y.1) ∈ B)
  have hNex : ∀ x : X, ∃ y : X, N x.1 y.1 := by
    rintro ⟨⟨a, b⟩, h⟩
    rcases hD.1 h with h | h
    · obtain ⟨t, -, k, e⟩ := mem_dirs.1 h
      exact ⟨⟨_, hD.2 (Or.inl (mD (t := t) (k := k + 1)))⟩, Or.inl ⟨t, k, e.symm, rfl⟩⟩
    · obtain ⟨c, hc⟩ := hloop.prev h
      exact ⟨⟨(b, c), hD.2 (Or.inr hc)⟩, Or.inr ⟨h, rfl, hc⟩⟩
  have notdir : ∀ {a b}, (b, a) ∈ B → (a, b) ∉ dirs tri univ := fun h => (mB.1 h).2
  have hNinj : ∀ {x x' y}, N x y → N x' y → x = x' := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨c, d⟩ (⟨t, k, e1, e2⟩ | ⟨h1, h2, h3⟩) (⟨t', k', e1', e2'⟩ | ⟨h1', h2', h3'⟩)
    · obtain ⟨rfl, h⟩ := co (e2.symm.trans e2')
      obtain rfl := add_right_cancel h
      exact e1.trans e1'.symm
    · exact (notdir h3' (e2 ▸ mD)).elim
    · exact (notdir h3 (e2' ▸ mD)).elim
    · simp only at h1 h2 h1' h2'
      subst h2; subst h2'
      rw [hloop.out h1 h1']
  have hNfun : ∀ {x y y'}, N x y → N x y' → y = y' := by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨c', d'⟩ (⟨t, k, e1, e2⟩ | ⟨h1, h2, h3⟩) (⟨t', k', e1', e2'⟩ | ⟨h1', h2', h3'⟩)
    · obtain ⟨rfl, rfl⟩ := co (e1.symm.trans e1')
      exact e2.trans e2'.symm
    · exact (notdir h1' (e1 ▸ mD)).elim
    · exact (notdir h1 (e1' ▸ mD)).elim
    · simp only at h2 h3 h2' h3'
      subst h2; subst h2'
      rw [hloop.inn h3 h3']
  choose r₀ hr₀ using hNex
  let r : Perm X := Equiv.ofBijective r₀ (Finite.injective_iff_bijective.1 fun x y h => Subtype.ext (hNinj (hr₀ x) (h ▸ hr₀ y)))
  have hr : ∀ x : X, N x.1 (r x).1 := hr₀
  have hr' : ∀ x y : X, N x.1 y.1 → r x = y := fun x y h => Subtype.ext (hNfun (hr x) h)
  -- the reversal
  let s : Perm X := ⟨fun x => ⟨(x.1.2, x.1.1), hDs x.2⟩, fun x => ⟨(x.1.2, x.1.1), hDs x.2⟩, fun _ => rfl, fun _ => rfl⟩
  have hs : ∀ x : X, (s x).1 = (x.1.2, x.1.1) := fun _ => rfl
  -- the number of the directed edges
  set F := Fintype.card T
  set n := B.card
  have cX : Fintype.card X = 3 * F + n := by
    change Fintype.card {e // e ∈ D} = _
    rw [Fintype.card_coe, card_union_of_disjoint, card_image_of_injective _ Prod.swap_injective, show (dirs tri univ).card = 3 * F by
      unfold dirs
      rw [card_image_of_injective _ hcoh, card_product, card_univ, card_univ, Fintype.card_fin, mul_comm]]
    rw [disjoint_left]
    rintro ⟨a, b⟩ h h'
    exact notdir (mem_image_swap.1 h') h
  -- the edges
  obtain ⟨E, e1, e2⟩ : ∃ E, Fintype.card X = 2 * E ∧ sign s = (-1) ^ E := by
    let o : X → Sym2 V := fun x => s(x.1.1, x.1.2)
    have two : ∀ x y : X, o x = o y → y = x ∨ y = s x := fun x y h => by
      rcases Sym2.eq_iff.1 h with ⟨g1, g2⟩ | ⟨g1, g2⟩
      · exact Or.inl (Subtype.ext (Prod.ext g1.symm g2.symm))
      · exact Or.inr (Subtype.ext (Prod.ext g2.symm g1.symm))
    have os : ∀ x, o (s x) = o x := fun x => Sym2.eq_swap
    have c1 : Fintype.card X = 2 * (univ.image o).card := by
      rw [← card_univ, card_eq_sum_card_image o univ, sum_const_nat (m := 2), mul_comm]
      intro b hb
      obtain ⟨x, -, rfl⟩ := mem_image.1 hb
      rw [show (univ.filter fun y => o y = o x) = {x, s x} by
        ext y
        simp only [mem_filter, mem_univ, true_and, mem_insert, mem_singleton]
        constructor
        · exact fun h => two x y h.symm
        · rintro (rfl | rfl)
          exacts [rfl, os x]]
      exact card_pair fun h => hDne x.2 (congrArg (fun y : X => y.1.1) h)
    refine ⟨_, c1, ?_⟩
    rw [sign_eq_of_fibers _ s o os (fun x y h => by
      rcases two x y h with rfl | rfl
      exacts [.refl _ _, sameCycle_apply_right.2 (.refl _ _)]) rfl, c1, pow_add, pow_mul]
    simp
  -- the faces
  have e3 : sign r = (-1) ^ (Fintype.card X + (F + 1)) := by
    have hg : ∀ x : X, ∃ g : Option T, (∀ t k, x.1 = (tri t k, tri t (k + 1)) → g = some t) ∧ (x.1 ∉ dirs tri univ → g = none) := by
      intro x
      by_cases h : x.1 ∈ dirs tri univ
      · obtain ⟨t, -, k, e⟩ := mem_dirs.1 h
        exact ⟨some t, fun u l h' => by rw [(co (e.trans h')).1], fun h' => (h' h).elim⟩
      · exact ⟨none, fun t k h' => (h (h' ▸ mD)).elim, fun _ => rfl⟩
    choose g g1 g2 using hg
    refine sign_eq_of_fibers _ r g (fun x => ?_) (fun x y h => ?_) ?_
    · rcases hr x with ⟨t, k, h1, h2⟩ | ⟨h1, h2, h3⟩
      · rw [g1 _ _ _ h1, g1 _ _ _ h2]
      · rw [g2 _ (notdir h1), g2 _ (notdir h3)]
    · rcases hD.1 x.2 with hx | hx
      · obtain ⟨t, -, k, e⟩ := mem_dirs.1 hx
        have hy : y.1 ∈ dirs tri univ := by
          by_contra hy
          rw [g1 _ _ _ e.symm, g2 _ hy] at h; exact absurd h (by simp)
        obtain ⟨u, -, l, e'⟩ := mem_dirs.1 hy
        rw [g1 _ _ _ e.symm, g1 _ _ _ e'.symm] at h
        obtain rfl := Option.some.inj h
        have step : ∀ (x : X) (k : Fin 3), x.1 = (tri t k, tri t (k + 1)) → (r x).1 = (tri t (k + 1), tri t (k + 1 + 1)) := fun x k h =>
          hNfun (hr x) (Or.inl ⟨t, k, h, rfl⟩)
        have s1 := step x k e.symm
        have s2 := step _ _ s1
        rcases (by decide : ∀ k l : Fin 3, l = k ∨ l = k + 1 ∨ l = k + 1 + 1) k l with rfl | rfl | rfl
        · rw [show y = x from Subtype.ext (e'.symm.trans e)]
        · rw [show y = r x from Subtype.ext (e'.symm.trans s1.symm)]; exact sameCycle_apply_right.2 (.refl _ _)
        · rw [show y = r (r x) from Subtype.ext (e'.symm.trans s2.symm)]
          exact sameCycle_apply_right.2 (sameCycle_apply_right.2 (.refl _ _))
      · have hy : y.1 ∉ dirs tri univ := fun hy => by
          obtain ⟨u, -, l, e'⟩ := mem_dirs.1 hy
          rw [g1 y _ _ e'.symm, g2 _ (notdir hx)] at h; exact absurd h (by simp)
        have hy' := (hD.1 y.2).resolve_left hy
        have hR := B.finite_toSet.subset (t := {e : V × V | e ∈ B ∧ ∃ h : (e.2, e.1) ∈ D, r.SameCycle x ⟨_, h⟩}) fun _ h => h.1
        have hall : hR.toFinset = B := hloop.conn _ (fun e he => (hR.mem_toFinset.1 he).1) ⟨_, hR.mem_toFinset.2 ⟨hx, x.2, .refl _ _⟩⟩ (by
          intro a b c h1 h2
          obtain ⟨h3, h4, h5⟩ := hR.mem_toFinset.1 h1
          have h6 : (c, b) ∈ D := hD.2 (Or.inr h2)
          refine hR.mem_toFinset.2 ⟨h2, h6, ?_⟩
          rw [← sameCycle_apply_right, hr' ⟨(c, b), h6⟩ ⟨(b, a), h4⟩ (Or.inr ⟨h2, rfl, h3⟩)]; exact h5)
        rw [← hall] at hy'
        exact (hR.mem_toFinset.1 hy').2.choose_spec
    · rw [show univ.image g = univ from eq_univ_of_forall fun o => ?_, card_univ, Fintype.card_option]
      rcases o with - | t
      · obtain ⟨⟨a, b⟩, h⟩ := hloop.nonempty
        exact mem_image.2 ⟨⟨(b, a), hD.2 (Or.inr h)⟩, mem_univ _, g2 _ (notdir h)⟩
      · exact mem_image.2 ⟨⟨_, hD.2 (Or.inl (mD (t := t) (k := 0)))⟩, mem_univ _, g1 _ _ _ rfl⟩
  -- the vertices
  have e4 : sign (s * r⁻¹) = (-1) ^ (Fintype.card X + (verts tri univ).card) := by
    have hσ : ∀ y z : X, N y.1 z.1 → ((s * r⁻¹) z).1 = (y.1.2, y.1.1) := fun y z h => by
      rw [Perm.mul_apply, ← hr' y z h, Perm.inv_def, Equiv.symm_apply_apply]; exact hs y
    have hσ' : ∀ z : X, ∃ y : X, N y.1 z.1 := fun z => ⟨r⁻¹ z, by have := hr (r⁻¹ z); rwa [Perm.inv_def, Equiv.apply_symm_apply] at this⟩
    refine sign_eq_of_fibers _ (s * r⁻¹) (fun x => x.1.1) (fun x => ?_) (fun x y h => ?_) ?_
    · obtain ⟨y, hy⟩ := hσ' x
      change ((s * r⁻¹) x).1.1 = x.1.1
      rw [hσ y x hy]
      rcases hy with ⟨t, k, h1, h2⟩ | ⟨h1, h2, h3⟩
      · rw [h1, h2]
      · exact h2.symm
    · set σ := s * r⁻¹
      set v := x.1.1 with hv
      -- an edge outside of the triangles turns to an edge of a triangle
      have turn : ∀ z : X, z.1 ∉ dirs tri univ → (σ z).1 ∈ dirs tri univ := fun z hz => by
        obtain ⟨y, hy⟩ := hσ' z
        rw [hσ y z hy]
        rcases hy with ⟨t, k, h1, h2⟩ | ⟨h1, h2, h3⟩
        · exact (hz (h2 ▸ mD)).elim
        · exact (mB.1 h1).1
      -- the triangles at `v` whose first edge is in the cycle of `x`
      have hR := Set.toFinite {t : T | ∃ k, tri t k = v ∧ σ.SameCycle x ⟨_, hD.2 (Or.inl (mD (t := t) (k := k)))⟩}
      have key : ∀ z : X, z.1.1 = v → σ.SameCycle x z → z.1 ∈ dirs tri univ → ∃ t, t ∈ hR.toFinset := fun z h1 h2 h3 => by
        obtain ⟨t, -, k, e⟩ := mem_dirs.1 h3
        exact ⟨t, hR.mem_toFinset.2 ⟨k, by rw [← h1, ← e], by convert h2 using 1; exact Subtype.ext e⟩⟩
      have fstσ : ∀ z : X, (σ z).1.1 = z.1.1 := fun z => by
        obtain ⟨y, hy⟩ := hσ' z
        rw [hσ y z hy]
        rcases hy with ⟨t, k, h1, h2⟩ | ⟨h1, h2, h3⟩
        · rw [h1, h2]
        · exact h2.symm
      obtain ⟨t₀, ht₀⟩ : ∃ t, t ∈ hR.toFinset := by
        by_cases hx : x.1 ∈ dirs tri univ
        · exact key x rfl (.refl _ _) hx
        · exact key (σ x) (fstσ x) (sameCycle_apply_right.2 (.refl _ _)) (turn x hx)
      have hall : ∀ t, (∃ k, tri t k = v) → t ∈ hR.toFinset := fun t ht => hfan v hR.toFinset (subset_univ _)
        ⟨t₀, ht₀, (hR.mem_toFinset.1 ht₀).imp fun _ h => h.1⟩ (by
          rintro i hi j - ⟨w, hwv, -, ⟨a, ha⟩, ⟨l, hl⟩, b, hb⟩
          obtain ⟨k, hk, hc⟩ := hR.mem_toFinset.1 hi
          -- the turn at `v` in a triangle
          have tur : ∀ (t : T) (k : Fin 3), (σ ⟨_, hD.2 (Or.inl (mD (t := t) (k := k + 1)))⟩).1 = (tri t (k + 1), tri t k) := fun t k =>
            hσ ⟨_, hD.2 (Or.inl (mD (t := t) (k := k)))⟩ _ (Or.inl ⟨t, k, rfl, rfl⟩)
          obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k + 2, (by decide : ∀ k : Fin 3, k = k + 2 + 1) k⟩
          obtain ⟨l', rfl⟩ : ∃ l', l = l' + 1 := ⟨l + 2, (by decide : ∀ k : Fin 3, k = k + 2 + 1) l⟩
          have ca : ∀ m a : Fin 3, a = m + 1 ∨ a = m ∨ a = m + 1 + 1 := by decide
          have ha' := ca k' a
          have hb' := ca l' b
          rcases ha' with rfl | rfl | rfl
          · exact (hwv (ha.symm.trans hk)).elim
          · rcases hb' with rfl | rfl | rfl
            · exact (hwv (hb.symm.trans hl)).elim
            · -- the same last edge
              obtain ⟨rfl, -⟩ := co (t := i) (k := a) (u := j) (l := b) (by rw [ha, hb, hk, hl])
              exact hi
            · -- the turn in `i` ends at the first edge of `j`
              refine hR.mem_toFinset.2 ⟨_, hl, ?_⟩
              have := sameCycle_apply_right.2 hc
              convert this using 1
              refine Subtype.ext ?_
              rw [tur]
              first
              | exact Prod.ext (hk.trans hl.symm) (ha.trans hb.symm)
              | exact Prod.ext (hl.trans hk.symm) (hb.trans ha.symm)
          · rcases hb' with rfl | rfl | rfl
            · exact (hwv (hb.symm.trans hl)).elim
            · -- the turn in `j` ends at the first edge of `i`
              refine hR.mem_toFinset.2 ⟨_, hl, ?_⟩
              rw [← sameCycle_apply_right]
              convert hc using 1
              refine Subtype.ext ?_
              rw [tur]
              first
              | exact Prod.ext (hk.trans hl.symm) (ha.trans hb.symm)
              | exact Prod.ext (hl.trans hk.symm) (hb.trans ha.symm)
            · obtain ⟨rfl, -⟩ := co (t := i) (k := k' + 1) (u := j) (l := l' + 1) (by rw [ha, hb, hk, hl])
              exact hi) t (mem_univ _) ht
      have dirc : ∀ z : X, z.1.1 = v → z.1 ∈ dirs tri univ → σ.SameCycle x z := fun z h1 h2 => by
        obtain ⟨t, -, k, e⟩ := mem_dirs.1 h2
        have hk : tri t k = v := by rw [← h1, ← e]
        obtain ⟨k', hk', hc⟩ := hR.mem_toFinset.1 (hall t ⟨k, hk⟩)
        obtain rfl := hinj t (hk'.trans hk.symm)
        convert hc using 1
        exact Subtype.ext e.symm
      by_cases hy : y.1 ∈ dirs tri univ
      · exact dirc y h.symm hy
      · exact sameCycle_apply_right.1 (dirc (σ y) ((fstσ y).trans h.symm) (turn y hy))
    · congr 1
      ext v
      simp only [mem_image, mem_univ, true_and, verts, mem_product, Prod.exists]
      constructor
      · rintro ⟨⟨⟨a, b⟩, h⟩, rfl⟩
        rcases hD.1 h with h | h
        · obtain ⟨t, -, k, e⟩ := mem_dirs.1 h; exact ⟨t, k, congrArg Prod.fst e⟩
        · obtain ⟨t, -, k, e⟩ := mem_dirs.1 (mB.1 h).1; exact ⟨t, k + 1, congrArg Prod.snd e⟩
      · rintro ⟨t, k, rfl⟩
        exact ⟨⟨_, hD.2 (Or.inl (mD (t := t) (k := k)))⟩, rfl⟩
  -- the signs
  rw [Perm.sign_mul, Perm.sign_inv, e2, e3, e1, ← pow_add] at e4
  have h1 : Even (E + (2 * E + (F + 1)) + (2 * E + (verts tri univ).card)) := by
    rw [← neg_one_pow_eq_one_iff_even (R := ℤˣ) (by decide), pow_add, e4, ← pow_add, ← two_mul, pow_mul]; simp
  obtain ⟨m, hm⟩ := h1
  have h2 : (2 * E : ℤ) = 3 * F + n := by rw [e1] at cX; exact_mod_cast cX
  have h3 : (E + (2 * E + (F + 1)) + (2 * E + (verts tri univ).card) : ℤ) = m + m := by exact_mod_cast hm
  refine ⟨(verts tri univ).card - E + F, ?_, m - 3 * E - 1, ?_⟩
  · unfold eul
    rw [card_univ]
    change 2 * ((verts tri univ).card : ℤ) - F - n = _
    linarith
  · linarith

end surface

end QOU.MathlibExt.PL.Shelling
