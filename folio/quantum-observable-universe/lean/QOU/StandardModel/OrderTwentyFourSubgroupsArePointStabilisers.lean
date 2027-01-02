import QOU.StandardModel.StrandsAreBringEllipticQuotients
import Mathlib.GroupTheory.GroupAction.Quotient

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Every subgroup of order 24 in `S₅` is a point stabiliser

Bean `qou-h0zz` (owner, 2026-11-28: "Links to lit so can prove gaps?"). This closes the
cited step in `StrandsAreBringEllipticQuotients.lean`: "every index-five subgroup of `S₅` is a
point stabiliser". Since `|S₅| = 120`, index five means order `24`.

## Proof

Let `H ≤ S₅` have order `24` and let `O` be the orbit of `0`.

1. Orbit–stabiliser: `|O|` divides `24`, so `|O| ≠ 5`. `H` is not transitive.
2. `H` maps `O` and its complement to themselves.
3. If `|O|` is `2` or `3`, the permutations preserving `O` number `|O|! (5 − |O|)! = 12`
   (`setStab_card_two_three`), so `|H| ≤ 12`, a contradiction.
4. If `|O|` is `1` or `4`, either `O` or its complement is a single point, and every
   permutation preserving `O` fixes it (`setStab_fixes_point`).

So `H` fixes a point `i`, and `H = Stab(i)` because both have `24` elements.

## Consequence

A transitive `S₅`-set of size five has point stabilisers of order `24`, so (by this result) each
is some `Stab(i)`; such a set `X` is therefore `S₅ / Stab(i)`, which is `Fin 5` with the natural
action. In particular the strands, the five elliptic quotients `B/A₄`, and
any other five-point `S₅`-set from Bring's surface carry stabilisers from the same list of five.

Finite group theory only. No empirical value enters.
-/

namespace QOU.StandardModel.IndexFive

open Equiv Finset QOU.StandardModel.StrandQuotients

/-- Permutations preserving a set `s` of strands. -/
def setStab (s : Finset (Fin 5)) : Finset (Perm (Fin 5)) :=
  univ.filter (fun g => ∀ j, j ∈ s ↔ g j ∈ s)

theorem setStab_card_two_three :
    ∀ s : Finset (Fin 5), s.card = 2 ∨ s.card = 3 → (setStab s).card = 12 := by
  decide +kernel

theorem setStab_fixes_point :
    ∀ s : Finset (Fin 5), s.card = 1 ∨ s.card = 4 →
      ∃ i : Fin 5, ∀ g ∈ setStab s, g i = i := by
  decide +kernel

/-- **Every subgroup of order 24 in `S₅` fixes a point.** -/
theorem fixes_point_of_card (H : Subgroup (Perm (Fin 5))) [DecidablePred (· ∈ H)] (hH : Nat.card H = 24) :
    ∃ i : Fin 5, ∀ g ∈ H, g i = i := by
  set O : Finset (Fin 5) := univ.filter (fun j => ∃ g ∈ H, g 0 = j) with hO
  -- the Mathlib orbit is `O`
  have horb : MulAction.orbit H (0 : Fin 5) = (O : Set (Fin 5)) := by
    ext j
    simp only [MulAction.mem_orbit_iff, Subgroup.smul_def, Perm.smul_def, hO, coe_filter,
      mem_univ, true_and, Set.mem_setOf_eq, Subtype.exists, exists_prop]
  -- (1) |O| divides 24
  have hdvd : O.card ∣ 24 := by
    have h1 := MulAction.index_stabilizer H (0 : Fin 5)
    rw [horb, Set.ncard_coe_finset] at h1
    rw [← h1, ← hH]
    exact Subgroup.index_dvd_card _
  -- (2) H preserves O
  have hpres : ∀ g ∈ H, ∀ j, j ∈ O ↔ g j ∈ O := by
    intro g hg j
    simp only [hO, mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨k, hk, rfl⟩
      exact ⟨g * k, H.mul_mem hg hk, rfl⟩
    · rintro ⟨k, hk, hkj⟩
      refine ⟨g⁻¹ * k, H.mul_mem (H.inv_mem hg) hk, ?_⟩
      rw [Perm.mul_apply, hkj]
      exact Equiv.symm_apply_apply g _
  have hsub : ∀ g ∈ H, g ∈ setStab O := fun g hg => by
    simp only [setStab, mem_filter, mem_univ, true_and]; exact hpres g hg
  have h0 : (0 : Fin 5) ∈ O := by
    simp only [hO, mem_filter, mem_univ, true_and]; exact ⟨1, H.one_mem, rfl⟩
  have hpos : 1 ≤ O.card := card_pos.mpr ⟨0, h0⟩
  have hle : O.card ≤ 5 := by simpa using card_le_univ O
  -- card of H as a finset
  have hHcard : (univ.filter (fun g => g ∈ H)).card = 24 := by
    rw [← hH, Nat.card_eq_fintype_card, Fintype.card_subtype]
  have hcases : O.card = 1 ∨ O.card = 2 ∨ O.card = 3 ∨ O.card = 4 := by
    have : O.card ≠ 5 := by intro h; rw [h] at hdvd; norm_num at hdvd
    omega
  rcases hcases with h | h | h | h
  · obtain ⟨i, hi⟩ := setStab_fixes_point O (Or.inl h)
    exact ⟨i, fun g hg => hi g (hsub g hg)⟩
  · exfalso
    have := card_le_card (show univ.filter (fun g => g ∈ H) ⊆ setStab O from
      fun g hg => hsub g (by simpa using hg))
    rw [hHcard, setStab_card_two_three O (Or.inl h)] at this; omega
  · exfalso
    have := card_le_card (show univ.filter (fun g => g ∈ H) ⊆ setStab O from
      fun g hg => hsub g (by simpa using hg))
    rw [hHcard, setStab_card_two_three O (Or.inr h)] at this; omega
  · obtain ⟨i, hi⟩ := setStab_fixes_point O (Or.inr h)
    exact ⟨i, fun g hg => hi g (hsub g hg)⟩

/-- **Every subgroup of order 24 in `S₅` is a point stabiliser `Stab(i)`.** -/
theorem eq_stab_of_card (H : Subgroup (Perm (Fin 5))) [DecidablePred (· ∈ H)] (hH : Nat.card H = 24) :
    ∃ i : Fin 5, ∀ g, g ∈ H ↔ g ∈ stab i := by
  obtain ⟨i, hi⟩ := fixes_point_of_card H hH
  have hsub : univ.filter (fun g => g ∈ H) ⊆ stab i := fun g hg => by
    replace hg : g ∈ H := by simpa using hg
    simp only [stab, mem_filter, mem_univ, true_and]; exact hi g hg
  have heq : univ.filter (fun g => g ∈ H) = stab i := eq_of_subset_of_card_le hsub (by
    rw [stab_card i, ← hH, Nat.card_eq_fintype_card, Fintype.card_subtype])
  refine ⟨i, fun g => ?_⟩
  rw [← heq]; simp

/-- Index five in `S₅` is order 24. -/
theorem card_of_index_five (H : Subgroup (Perm (Fin 5))) (h : H.index = 5) :
    Nat.card H = 24 := by
  have := H.card_mul_index
  rw [h, Nat.card_eq_fintype_card (α := Perm (Fin 5)), Fintype.card_perm, Fintype.card_fin] at this
  norm_num [Nat.factorial] at this; omega

/-- **Every index-five subgroup of `S₅` is a point stabiliser.** -/
theorem eq_stab_of_index_five (H : Subgroup (Perm (Fin 5))) [DecidablePred (· ∈ H)] (h : H.index = 5) :
    ∃ i : Fin 5, ∀ g, g ∈ H ↔ g ∈ stab i :=
  eq_stab_of_card H (card_of_index_five H h)

/-- A transitive action is the action on the cosets of a point stabiliser. -/
theorem exists_coset_equiv {G Z : Type*} [Group G] [MulAction G Z] [MulAction.IsPretransitive G Z] (z : Z) :
    ∃ e : G ⧸ MulAction.stabilizer G z ≃ Z, ∀ g : G, e g = g • z :=
  ⟨(MulAction.orbitEquivQuotientStabilizer G z).symm.trans
    ((Equiv.subtypeEquivRight fun w => by rw [MulAction.orbit_eq_univ]).trans (Equiv.Set.univ Z)),
    fun g => MulAction.orbitEquivQuotientStabilizer_symm_apply G z g⟩

/-- Two transitive actions of a group with equal point stabilisers are isomorphic. -/
theorem exists_equivariant_equiv {G X Y : Type*} [Group G] [MulAction G X] [MulAction.IsPretransitive G X] [MulAction G Y]
    [MulAction.IsPretransitive G Y] (x : X) (y : Y) (h : MulAction.stabilizer G x = MulAction.stabilizer G y) :
    ∃ e : X ≃ Y, ∀ (g : G) (z : X), e (g • z) = g • e z := by
  obtain ⟨e₁, h₁⟩ := exists_coset_equiv (G := G) x
  obtain ⟨e₂, h₂⟩ := exists_coset_equiv (G := G) y
  let e : X ≃ Y := e₁.symm.trans ((Subgroup.quotientEquivOfEq h).trans e₂)
  have he : ∀ g : G, e (g • x) = g • y := fun g => by
    change e₂ (Subgroup.quotientEquivOfEq h (e₁.symm (g • x))) = _
    rw [← h₁, Equiv.symm_apply_apply, Subgroup.quotientEquivOfEq_mk, h₂]
  refine ⟨e, fun g z => ?_⟩
  obtain ⟨k, rfl⟩ := MulAction.exists_smul_eq G x z
  rw [he, smul_smul, he, mul_smul]

/-- **Every item of the page.** In `S₅` index `5` and order `24` are the same condition; a subgroup
with it is the stabiliser of one of the five strands, and each of these five stabilisers has index
`5`. So for every transitive action of `S₅` on five points each point stabiliser is the stabiliser
of a strand, and the action is isomorphic to the action on the strands. -/
theorem index_five_every_item :
    (∀ H : Subgroup (Perm (Fin 5)), H.index = 5 ↔ Nat.card H = 24) ∧
    (∀ (H : Subgroup (Perm (Fin 5))) [DecidablePred (· ∈ H)], H.index = 5 →
      ∃ i : Fin 5, H = MulAction.stabilizer (Perm (Fin 5)) i) ∧
    (∀ i : Fin 5, (MulAction.stabilizer (Perm (Fin 5)) i).index = 5) ∧
    ∀ {X : Type*} [MulAction (Perm (Fin 5)) X] [MulAction.IsPretransitive (Perm (Fin 5)) X],
      Nat.card X = 5 → ∀ (x : X) [DecidablePred (· ∈ MulAction.stabilizer (Perm (Fin 5)) x)],
      (∃ i : Fin 5, MulAction.stabilizer (Perm (Fin 5)) x = MulAction.stabilizer (Perm (Fin 5)) i) ∧
      ∃ e : X ≃ Fin 5, ∀ (g : Perm (Fin 5)) (z : X), e (g • z) = g (e z) := by
  have h120 : Nat.card (Perm (Fin 5)) = 120 := by
    rw [Nat.card_eq_fintype_card, Fintype.card_perm, Fintype.card_fin]; rfl
  have h1 : ∀ (H : Subgroup (Perm (Fin 5))) [DecidablePred (· ∈ H)], H.index = 5 →
      ∃ i : Fin 5, H = MulAction.stabilizer (Perm (Fin 5)) i := fun H _ h => by
    obtain ⟨i, hi⟩ := eq_stab_of_index_five H h
    refine ⟨i, Subgroup.ext fun g => (hi g).trans ?_⟩
    rw [MulAction.mem_stabilizer_iff]
    simp [stab]
  refine ⟨fun H => ⟨card_of_index_five H, fun h => ?_⟩, fun H _ h => h1 H h, fun i => ?_,
    fun {X} _ _ hX x _ => ?_⟩
  · have := H.card_mul_index
    rw [h, h120] at this; omega
  · rw [MulAction.index_stabilizer_of_transitive, Nat.card_eq_fintype_card, Fintype.card_fin]
  · obtain ⟨i, hi⟩ := h1 _ ((MulAction.index_stabilizer_of_transitive (Perm (Fin 5)) x).trans hX)
    exact ⟨⟨i, hi⟩, exists_equivariant_equiv x i hi⟩

end QOU.StandardModel.IndexFive
