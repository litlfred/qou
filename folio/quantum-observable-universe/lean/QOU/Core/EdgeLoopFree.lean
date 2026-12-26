/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealGluingCycles

/-!
# QOU.Core.EdgeLoopFree — loops of face crossings around a point have trivial label

Let `G` be a well-formed gluing of ideal tetrahedra and let `p i k` be face-pairing elements in
**any** group `H`, for which every edge cycle has trivial holonomy. Develop with labels in `H`:
a state `(i, h)` is a copy of tetrahedron `i` labelled by `h`, and crossing its face `k` gives
`(partner i k, h · (p i k)⁻¹)` (`hCross`).

Fix a point and call a face of a state **active** if the point lies on it. The faces of an ideal
tetrahedron through one point satisfy three rules (`ActiveFaces`): a face is active from both of
its sides; two active faces of a tetrahedron stay active after crossing one of them, since they
meet in an edge; and no three faces are active. From these rules alone:

* `next_iterate_ne_rev`: walking around an edge never returns to it through the other of its two
  faces, that is, `next^t φ` is not the reversed flag. (Reversal conjugates `next` to its
  inverse, so a return would fold in the middle: at a flag equal to its own reversal, or at a
  face glued to itself.)
* `eq_of_activeRel`: **two states joined by crossings of active faces, with the same tetrahedron
  and the same active faces, are equal.** So the label in `H` of a loop around the point is `1`.

This is the local half of the presentation part of Poincaré's polyhedron theorem.

-- Ref: [ratcliffe] §11.2 (cycle relations); [epstein-petronio1994]
-/

namespace QOU.Core.EdgeLoopFree

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

variable {n : ℕ} {G : Gluing n}

/-- The reversed flag: the same edge of the same tetrahedron, left through the other face. -/
def rev (φ : Flag n) : Flag n := (φ.1, φ.2.2, φ.2.1)

/-- Reversal conjugates `next` to its inverse. -/
theorem next_rev_next (hwf : G.WellFormed) (φ : Flag n) : G.next (rev (G.next φ)) = rev φ := by
  obtain ⟨-, hpi, hopp, hinv, -⟩ := hwf
  obtain ⟨i, k, l⟩ := φ
  have e : G.perm i k k = (G.partner i k).2 := hopp i k
  have h1 := hinv i k l
  have h2 := hinv i k k
  rw [e] at h2
  simp only [Gluing.next, rev, e, hpi, h1, h2]

/-- `next` keeps the two faces of a flag different. -/
theorem next_ne (hwf : G.WellFormed) {φ : Flag n} (h : φ.2.1 ≠ φ.2.2) :
    (G.next φ).2.1 ≠ (G.next φ).2.2 := by
  obtain ⟨-, -, -, hinv, -⟩ := hwf
  intro e
  apply h
  have := congrArg (G.perm (G.partner φ.1 φ.2.1).1 (G.partner φ.1 φ.2.1).2) e
  simp only [Gluing.next] at this
  rw [hinv, hinv] at this
  exact this.symm

/-- **Walking around an edge never comes back to it reversed.** -/
theorem next_iterate_ne_rev (hwf : G.WellFormed) :
    ∀ (t : ℕ) (φ : Flag n), φ.2.1 ≠ φ.2.2 → G.next^[t] φ ≠ rev φ
  | 0, φ, h, e => h (congrArg (fun x : Flag n => x.2.1) e)
  | 1, φ, h, e => by
    obtain ⟨hself, -, hopp, -, -⟩ := hwf
    obtain ⟨i, k, l⟩ := φ
    simp only [Function.iterate_one, Gluing.next, rev, Prod.mk.injEq] at e
    exact hself i k (Prod.ext e.1 (by rw [← hopp]; exact e.2.2))
  | t + 2, φ, h, e => by
    apply next_iterate_ne_rev hwf t (G.next φ) (next_ne hwf h)
    apply G.next_injective hwf
    rw [next_rev_next hwf, ← e, ← Function.iterate_succ_apply, ← Function.iterate_succ_apply' G.next]

variable {H : Type*} [Group H] (G) (p : Fin n → Fin 4 → H)

/-- Crossing the face `k` of a labelled tetrahedron. -/
def hCross (s : Fin n × H) (k : Fin 4) : Fin n × H := ((G.partner s.1 k).1, s.2 * (p s.1 k)⁻¹)

/-- **The faces through a point**: the three rules for active faces. -/
structure ActiveFaces (Act : Fin n × H → Fin 4 → Prop) : Prop where
  back : ∀ {s k}, Act s k → Act (hCross G p s k) (G.partner s.1 k).2
  turn : ∀ {s k l}, Act s k → Act s l → k ≠ l → Act (hCross G p s k) (G.perm s.1 k l)
  two : ∀ {s a b c}, Act s a → Act s b → Act s c → a = b ∨ a = c ∨ b = c

/-- Joined by crossings of active faces. -/
def ActiveRel (Act : Fin n × H → Fin 4 → Prop) : Fin n × H → Fin n × H → Prop :=
  Relation.EqvGen fun a b => ∃ k, Act a k ∧ b = hCross G p a k

variable {G p}

/-- Crossing back through the partner face. -/
theorem hCross_back (hwf : G.WellFormed)
    (hpp : ∀ i k, p (G.partner i k).1 (G.partner i k).2 = (p i k)⁻¹) (s : Fin n × H)
    (k : Fin 4) : hCross G p (hCross G p s k) (G.partner s.1 k).2 = s := by
  obtain ⟨-, hpi, -, -, -⟩ := hwf
  simp only [hCross, hpp, hpi, inv_inv, inv_mul_cancel_right]

/-- A set of states closed under crossings of active faces contains everything joined to one of
its members. -/
theorem activeRel_mem (hwf : G.WellFormed)
    (hpp : ∀ i k, p (G.partner i k).1 (G.partner i k).2 = (p i k)⁻¹)
    {Act : Fin n × H → Fin 4 → Prop} (hA : ActiveFaces G p Act) (C : Set (Fin n × H))
    (hC : ∀ a ∈ C, ∀ k, Act a k → hCross G p a k ∈ C) {s s' : Fin n × H}
    (h : ActiveRel G p Act s s') : s ∈ C ↔ s' ∈ C := by
  induction h with
  | rel a b h =>
    obtain ⟨k, hk, rfl⟩ := h
    refine ⟨fun ha => hC a ha k hk, fun hb => ?_⟩
    have := hC _ hb _ (hA.back hk)
    rwa [hCross_back hwf hpp] at this
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- **Loops around a point have trivial label.** If every edge cycle has trivial holonomy in `H`,
two states joined by crossings of active faces that have the same tetrahedron and the same active
faces are equal. -/
theorem eq_of_activeRel (hwf : G.WellFormed)
    (hpp : ∀ i k, p (G.partner i k).1 (G.partner i k).2 = (p i k)⁻¹)
    (hcyc : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∃ N, 0 < N ∧ G.next^[N] φ = φ ∧
      (∀ m, 0 < m → m < N → G.next^[m] φ ≠ φ) ∧ cycleHol G (fun x => p x.1 x.2) φ N = 1)
    {Act : Fin n × H → Fin 4 → Prop} (hA : ActiveFaces G p Act) {s s' : Fin n × H}
    (h : ActiveRel G p Act s s') (h1 : s.1 = s'.1) (h2 : ∀ k, Act s k → Act s' k) : s = s' := by
  have hwf' := hwf
  obtain ⟨hself, hpi, hopp, hinv, -⟩ := hwf'
  by_cases h0 : ∃ k, Act s k
  swap
  · -- no active face
    push_neg at h0
    exact ((activeRel_mem hwf hpp hA {s} (by
      rintro a rfl k hk; exact absurd hk (h0 k)) h).1 rfl).symm
  obtain ⟨k, hk⟩ := h0
  by_cases h3 : ∃ l, Act s l ∧ k ≠ l
  swap
  · -- one active face
    push_neg at h3
    have ht : ∀ l, Act (hCross G p s k) l → l = (G.partner s.1 k).2 := by
      intro l hl
      by_contra hne
      have h4 := hA.turn (hA.back hk) hl (Ne.symm hne)
      rw [hCross_back hwf hpp] at h4
      have h5 := h3 _ h4
      apply hne
      have h6 : G.perm (G.partner s.1 k).1 (G.partner s.1 k).2 (G.partner s.1 k).2 = k := by
        have h := hinv s.1 k k
        rwa [hopp s.1 k] at h
      have hj : (G.partner (G.partner s.1 k).1 (G.partner s.1 k).2) = (s.1, k) := hpi _ _
      have h7 := hinv (G.partner s.1 k).1 (G.partner s.1 k).2 l
      have h8 := hinv (G.partner s.1 k).1 (G.partner s.1 k).2 (G.partner s.1 k).2
      rw [hj] at h7 h8
      rw [h6] at h8
      change k = G.perm (G.partner s.1 k).1 (G.partner s.1 k).2 l at h5
      rw [← h5] at h7
      exact h7.symm.trans h8
    have hmem := (activeRel_mem hwf hpp hA {s, hCross G p s k} (by
      rintro a (rfl | rfl) l hl
      · rw [← h3 l hl]; exact Or.inr rfl
      · rw [ht l hl, hCross_back hwf hpp]; exact Or.inl rfl) h).1 (Or.inl rfl)
    rcases hmem with rfl | rfl
    · rfl
    · exfalso
      exact hself s.1 k (Prod.ext h1.symm (ht k (h2 k hk)).symm)
  -- two active faces: the ring around their common edge
  obtain ⟨l, hl, hkl⟩ := h3
  set φ : Flag n := (s.1, k, l) with hφ
  obtain ⟨N, hN, hper, hmin, hhol⟩ := hcyc φ hkl
  set P : Fin n × Fin 4 → H := fun x => p x.1 x.2 with hP
  let ring : ℕ → Fin n × H := fun m => ((G.next^[m] φ).1, s.2 * cycleHol G P φ m)
  have ring0 : ring 0 = s := by simp [ring, cycleHol_zero, hφ]
  have ringS : ∀ m, ring (m + 1) = hCross G p (ring m) (G.next^[m] φ).2.1 := by
    intro m
    simp only [ring, hCross, cycleHol_succ, Function.iterate_succ_apply', mul_assoc]
    rfl
  have ringN : ring N = s := by simp only [ring, hper, hhol, mul_one]; rfl
  have act : ∀ m, (G.next^[m] φ).2.1 ≠ (G.next^[m] φ).2.2 ∧
      Act (ring m) (G.next^[m] φ).2.1 ∧ Act (ring m) (G.next^[m] φ).2.2 := by
    intro m
    induction m with
    | zero => rw [ring0]; exact ⟨hkl, hk, hl⟩
    | succ m ih =>
      obtain ⟨hne, ha, hb⟩ := ih
      rw [ringS, Function.iterate_succ_apply']
      refine ⟨next_ne hwf hne, hA.turn ha hb hne, ?_⟩
      have := hA.back ha
      change Act _ (G.perm _ _ _)
      rw [hopp]; exact this
  have ringB : ∀ m, hCross G p (ring (m + 1)) (G.next^[m + 1] φ).2.2 = ring m := by
    intro m
    rw [ringS, Function.iterate_succ_apply']
    change hCross G p _ (G.perm _ _ _) = _
    rw [hopp]
    exact hCross_back hwf hpp (ring m) _
  have hmem := (activeRel_mem hwf hpp hA (Set.range ring) (by
    rintro _ ⟨m, rfl⟩ f hf
    obtain ⟨hne, ha, hb⟩ := act m
    rcases hA.two ha hb hf with h | rfl | rfl
    · exact absurd h hne
    · exact ⟨m + 1, ringS m⟩
    · rcases m with _ | m
      · refine ⟨N - 1, ?_⟩
        rw [← ringB (N - 1), Nat.sub_add_cancel hN, ringN, hper, ring0]
        rfl
      · exact ⟨m, (ringB m).symm⟩) h).1 ⟨0, ring0⟩
  obtain ⟨t, rfl⟩ := hmem
  -- the ring is periodic, so `t < N` without loss
  have per : ∀ m, G.next^[m + N] φ = G.next^[m] φ ∧ ring (m + N) = ring m := by
    intro m
    have e : ∀ m, G.next^[m + N] φ = G.next^[m] φ := fun m => by
      rw [Function.iterate_add_apply, hper]
    refine ⟨e m, ?_⟩
    induction m with
    | zero => rw [Nat.zero_add, ringN, ring0]
    | succ m ih => rw [Nat.add_right_comm, ringS, ringS, ih, e]
  obtain ⟨hne, ha, hb⟩ := act t
  have hk' := h2 k hk
  have hl' := h2 l hl
  -- the flag at step `t` is the flag we started from, or its reversal
  have hflag : G.next^[t] φ = φ := by
    have e1 : (G.next^[t] φ).1 = s.1 := h1.symm
    rcases hA.two ha hb hk' with h | h | h
    · exact absurd h hne
    · rcases hA.two ha hb hl' with h' | h' | h'
      · exact absurd h' hne
      · exact absurd (h.symm.trans h') hkl
      · exact Prod.ext e1 (Prod.ext h h')
    · rcases hA.two ha hb hl' with h' | h' | h'
      · exact absurd h' hne
      · exact absurd (Prod.ext e1 (Prod.ext h' h) : G.next^[t] φ = rev φ)
          (next_iterate_ne_rev hwf t φ hkl)
      · exact absurd (h.symm.trans h') hkl
  have key : ∀ t, G.next^[t] φ = φ → ring t = s := by
    intro t
    induction t using Nat.strong_induction_on with
    | _ t ih =>
      intro ht
      by_cases htN : t < N
      · rcases Nat.eq_zero_or_pos t with rfl | h0
        · exact ring0
        · exact absurd ht (hmin t h0 htN)
      · obtain ⟨u, rfl⟩ : ∃ u, t = u + N := ⟨t - N, by omega⟩
        rw [(per u).1] at ht
        rw [(per u).2]
        exact ih u (by omega) ht
  exact (key t hflag).symm

end QOU.Core.EdgeLoopFree
