import QOU.Core.IdealGluingCycles

/-!
# QOU.Core.IdealGluingFree — a tile is not moved onto itself around a face or an edge

Develop the tetrahedra of a gluing with holonomies in a group `H`: a *tile* is a pair `(i, h)`, and crossing the face `k`
leads to the tile `cross pair (i, h) k`. Fix a point `p` of the developed picture and let `Z t` be the set of faces of the
tile `t` that contain `p`. Suppose that at most two faces of a tile contain `p`, and that crossing a face through `p` carries
the faces through `p` to faces through `p`. If a chain of such crossings leads from `t` to another copy `t'` of the same
tetrahedron with the same faces through `p`, then `t' = t` (`eq_of_chain`).

**Why.** If two faces of `t` contain `p`, the chain walks around the edge where they meet, so it follows the orbit of a flag
`φ` under `Gluing.next`. At the end it returns to `φ`, and the holonomy is a power of the holonomy around the edge, which is
`1`; or it arrives at the flag `rev φ` of the same edge turned around. The second case is impossible
(`iterate_next_ne_rev`): `rev` reverses the orbit, so half way along it either a flag has two equal faces or a face is
glued to itself. If one face contains `p`, the chain stays in two tiles, and it could only end in the second one if that face
were glued to itself.

In the geometric application `p` is a point of `H³` that an element `γ` of the pairing group fixes, and `t' = γ t`; the
conclusion is that the group acts freely.

**Ground ring**: none. The holonomies lie in any group.

-- Ref: [thurston1978] Ch. 4; [ratcliffe] §10.1 (cycles of a proper side-pairing)
-/

set_option autoImplicit false

namespace QOU.Core.IdealGluingFree

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles

variable {n : ℕ} {G : Gluing n} {H : Type*} [Group H]

/-- The flag of the same edge that leaves through the other face. -/
def rev (φ : Flag n) : Flag n := (φ.1, φ.2.2, φ.2.1)

/-- `rev` reverses the walk around an edge. -/
theorem next_rev_next (hwf : G.WellFormed) (φ : Flag n) : G.next (rev (G.next φ)) = rev φ := by
  obtain ⟨-, hpp, hopp, hinv, -⟩ := hwf
  obtain ⟨i, k, l⟩ := φ
  simp only [Gluing.next, rev, hopp, hpp, Prod.mk.injEq, true_and]
  exact ⟨hinv i k l, trivial⟩

theorem perm_injective (hwf : G.WellFormed) (i : Fin n) (k : Fin 4) : Function.Injective (G.perm i k) := fun a b h => by
  rw [← hwf.2.2.2.1 i k a, h, hwf.2.2.2.1]

theorem next_ne (hwf : G.WellFormed) {φ : Flag n} (h : φ.2.1 ≠ φ.2.2) : (G.next φ).2.1 ≠ (G.next φ).2.2 :=
  fun e => h (perm_injective hwf _ _ e).symm

theorem iterate_next_ne (hwf : G.WellFormed) {φ : Flag n} (h : φ.2.1 ≠ φ.2.2) (m : ℕ) :
    (G.next^[m] φ).2.1 ≠ (G.next^[m] φ).2.2 := by
  induction m with
  | zero => exact h
  | succ m ih => rw [Function.iterate_succ_apply']; exact next_ne hwf ih

/-- **The walk around an edge does not turn the edge around.** -/
theorem iterate_next_ne_rev (hwf : G.WellFormed) (m : ℕ) :
    ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → G.next^[m] φ ≠ rev φ := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro φ hφ e
    match m, ih, e with
    | 0, _, e => exact hφ (congrArg (fun x : Flag n => x.2.1) e)
    | 1, _, e =>
      have h1 : (G.partner φ.1 φ.2.1).1 = φ.1 := congrArg (fun x : Flag n => x.1) e
      have h2 : G.perm φ.1 φ.2.1 φ.2.1 = φ.2.1 := congrArg (fun x : Flag n => x.2.2) e
      exact hwf.1 φ.1 φ.2.1 (Prod.ext h1 (by rw [← hwf.2.2.1]; exact h2))
    | m + 2, ih, e =>
      refine ih m (by omega) (G.next φ) (next_ne hwf hφ) (G.next_injective hwf ?_)
      rw [next_rev_next hwf, ← Function.iterate_succ_apply' G.next, ← Function.iterate_succ_apply G.next]
      exact e

/-- Going once around the edge first does not change the holonomy. -/
theorem cycleHol_add {p : Fin n × Fin 4 → H} {φ : Flag n} {N : ℕ} (h1 : G.next^[N] φ = φ) (h2 : cycleHol G p φ N = 1)
    (m : ℕ) : cycleHol G p φ (m + N) = cycleHol G p φ m := by
  induction m with
  | zero => rw [zero_add, h2, cycleHol_zero]
  | succ m ih =>
    rw [show m + 1 + N = m + N + 1 by ring, cycleHol_succ, cycleHol_succ, ih, Function.iterate_add_apply, h1]

/-- A walk around an edge that returns to its flag has trivial holonomy. -/
theorem cycleHol_eq_one_of_return {p : Fin n × Fin 4 → H} {φ : Flag n} {N : ℕ} (hN : 0 < N)
    (h1 : G.next^[N] φ = φ) (hmin : ∀ m, 0 < m → m < N → G.next^[m] φ ≠ φ) (h2 : cycleHol G p φ N = 1) (m : ℕ) (hm : G.next^[m] φ = φ) :
    cycleHol G p φ m = 1 := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · exact cycleHol_zero _ _ _
    · have hle : N ≤ m := not_lt.1 fun h => hmin m h0 h hm
      obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le' hle
      rw [cycleHol_add h1 h2]
      exact ih r (by omega) (by rwa [Function.iterate_add_apply, h1] at hm)

variable (G) in
/-- The tile across the face `k` of the tile `t`. -/
def cross (pair : Fin n → Fin 4 → H) (t : Fin n × H) (k : Fin 4) : Fin n × H :=
  ((G.partner t.1 k).1, t.2 * (pair t.1 k)⁻¹)

/-- **A chain of crossings through a point that returns to the same tetrahedron with the same faces through the point returns
to the same tile.** `R` is the relation of crossing a face through the point and `Z t` the set of faces of `t` through it. -/
theorem eq_of_chain (hwf : G.WellFormed) {pair : Fin n → Fin 4 → H}
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (hedge : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∃ N, 0 < N ∧ G.next^[N] φ = φ ∧ (∀ m, 0 < m → m < N → G.next^[m] φ ≠ φ) ∧
      cycleHol G (fun x => pair x.1 x.2) φ N = 1)
    {R : Fin n × H → Fin n × H → Prop} {Z : Fin n × H → Set (Fin 4)} (hsymm : ∀ s s', R s s' → R s' s)
    (hstep : ∀ s s', R s s' → ∃ k ∈ Z s, s' = cross G pair s k ∧ ∀ l ∈ Z s, G.perm s.1 k l ∈ Z s')
    (hcard : ∀ s, ∀ a ∈ Z s, ∀ b ∈ Z s, ∀ c ∈ Z s, a ≠ b → c = a ∨ c = b)
    {t t' : Fin n × H} (h : Relation.EqvGen R t t') (hi : t'.1 = t.1) (hZ : Z t' = Z t) : t' = t := by
  -- a set of tiles that is closed under crossings contains the whole chain
  have closed : ∀ S : Set (Fin n × H), t ∈ S → (∀ s ∈ S, ∀ s', R s s' → s' ∈ S) → t' ∈ S := by
    intro S ht hS
    have key : ∀ a b, Relation.EqvGen R a b → (a ∈ S ↔ b ∈ S) := by
      intro a b hab
      induction hab with
      | rel a b h => exact ⟨fun ha => hS a ha b h, fun hb => hS b hb a (hsymm _ _ h)⟩
      | refl => exact Iff.rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
    exact (key t t' h).1 ht
  by_cases hZ2 : ∃ a ∈ Z t, ∃ b ∈ Z t, a ≠ b
  · -- an edge: the chain follows the orbit of the flag `φ`
    obtain ⟨a, ha, b, hb, hab⟩ := hZ2
    set φ : Flag n := (t.1, a, b) with hφdef
    have hφ : φ.2.1 ≠ φ.2.2 := hab
    obtain ⟨N, hN, h1, hmin, h2⟩ := hedge φ hφ
    set p : Fin n × Fin 4 → H := fun x => pair x.1 x.2
    obtain ⟨m, hm, hm1, hm2⟩ := closed {s | ∃ m, s = ((G.next^[m] φ).1, t.2 * cycleHol G p φ m) ∧
        (G.next^[m] φ).2.1 ∈ Z s ∧ (G.next^[m] φ).2.2 ∈ Z s}
      ⟨0, Prod.ext rfl (by simp [cycleHol_zero]), ha, hb⟩ (by
        rintro s ⟨m, hs, hs1, hs2⟩ s' hR
        obtain ⟨k, hk, rfl, hl⟩ := hstep s s' hR
        have hs0 : s.1 = (G.next^[m] φ).1 := congrArg Prod.fst hs
        have hs3 : s.2 = t.2 * cycleHol G p φ m := congrArg Prod.snd hs
        rcases hcard s _ hs1 _ hs2 k hk (iterate_next_ne hwf hφ m) with rfl | rfl
        · refine ⟨m + 1, ?_, ?_, ?_⟩
          · rw [Function.iterate_succ_apply', cycleHol_succ, ← mul_assoc, ← hs3]
            simp only [cross, Gluing.next, hs0]; rfl
          · rw [Function.iterate_succ_apply']; have := hl _ hs2; rw [hs0] at this; exact this
          · rw [Function.iterate_succ_apply']; have := hl _ hs1; rw [hs0] at this; exact this
        · -- backwards: write the position as `m' + 1`
          obtain ⟨m', hm'1, hm'2⟩ : ∃ m', G.next^[m' + 1] φ = G.next^[m] φ ∧
              cycleHol G p φ (m' + 1) = cycleHol G p φ m := by
            refine ⟨m + (N - 1), ?_, ?_⟩
            · rw [show m + (N - 1) + 1 = m + N by omega, Function.iterate_add_apply, h1]
            · rw [show m + (N - 1) + 1 = m + N by omega, cycleHol_add h1 h2]
          rw [← hm'1, Function.iterate_succ_apply'] at hs0 hs1 hs2 hl hk ⊢
          rw [← hm'2, cycleHol_succ, ← mul_assoc] at hs3
          set ψ := G.next^[m'] φ with hψ
          have e1 : (G.next ψ).2.2 = (G.partner ψ.1 ψ.2.1).2 := hwf.2.2.1 _ _
          have e2 : s.1 = (G.partner ψ.1 ψ.2.1).1 := hs0
          rw [e1, e2] at hl
          refine ⟨m', ?_, ?_, ?_⟩
          · rw [← hψ]
            refine Prod.ext ?_ ?_
            · simp only [cross]; rw [e1, e2, hwf.2.1]
            · simp only [cross]; rw [e1, e2, hpp, inv_inv, hs3]
              simp [p, exitFace]
          · have := hl _ (e1 ▸ hs2)
            rw [← hψ]
            rw [← hwf.2.2.1 ψ.1 ψ.2.1, hwf.2.2.1, hwf.2.2.1, hwf.2.1] at this
            simpa only [cross, e1, e2] using this
          · have := hl _ hs1
            change G.perm _ _ (G.perm ψ.1 ψ.2.1 ψ.2.2) ∈ _ at this
            rw [hwf.2.2.2.1] at this
            rw [← hψ]
            simpa only [cross, e1, e2] using this)
    have hm0 : (G.next^[m] φ).1 = t.1 := by rw [← hi, hm]
    rw [hZ] at hm1 hm2
    have hne := iterate_next_ne hwf hφ m
    have hret : G.next^[m] φ = φ := by
      rcases hcard t a ha b hb _ hm1 hab with e | e <;> rcases hcard t a ha b hb _ hm2 hab with e' | e'
      · exact absurd (e.trans e'.symm) hne
      · exact Prod.ext hm0 (Prod.ext e e')
      · exact absurd (Prod.ext hm0 (Prod.ext e e')) (iterate_next_ne_rev hwf m φ hφ)
      · exact absurd (e.trans e'.symm) hne
    rw [hm, cycleHol_eq_one_of_return hN h1 hmin h2 m hret, mul_one, hm0]
  · -- at most one face
    push_neg at hZ2
    rcases closed {s | s = t ∨ R t s} (Or.inl rfl) (by
      rintro s (rfl | hs) s' hR
      · exact Or.inr hR
      · left
        obtain ⟨k₀, hk₀, e₀, hl₀⟩ := hstep s t (hsymm _ _ hs)
        obtain ⟨k, hk, e, -⟩ := hstep s s' hR
        have : k = k₀ := perm_injective hwf s.1 k₀ (hZ2 _ (hl₀ k hk) _ (hl₀ k₀ hk₀))
        rw [e, this, ← e₀]) with e | hR
    · exact e
    · exfalso
      obtain ⟨k, hk, e, hl⟩ := hstep t t' hR
      have h3 := hl k hk
      rw [hZ] at h3
      have h4 := hZ2 _ h3 _ hk
      rw [hwf.2.2.1] at h4
      refine hwf.1 t.1 k (Prod.ext ?_ h4)
      exact (congrArg Prod.fst e).symm.trans hi

end QOU.Core.IdealGluingFree
