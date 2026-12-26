/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Colouring
import BraidKnotOctonion.Topology.PL.LinkDiagram.Writhe

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The colouring determinant is the solution of the Conway skein relation

Let `G` give an element of a commutative ring to each state of a shadow, such that `G(+) - G(-) = (q - qi) G(smoothed)` at each crossing,
and `G` is `1` or `0` at the descending states with one or with more components (`IsConwayState`). Then, for every state,

`q ^ writhe * colourDet = q ^ descWrithe * G` (`Shadow.colourDet_eq`).

So the determinant of the colouring equations is `G` up to a unit, and the exponent `descWrithe` is the same for all states of the
shadow.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Equiv MathlibExt.LinkDiagram CombinatorialMapEuler QOU.SchurWeyl.HomflyDegree

namespace Shadow

variable {R : Type*} [CommRing R] (Q : Rˣ)
variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- **The Conway skein relation for the states of a shadow**, with the values at the unlinks. -/
structure IsConwayState (G : Finset X → (X → Bool) → R) : Prop where
  congr : ∀ A ε ε', (∀ x ∈ A, ε x = ε' x) → G A ε = G A ε'
  skein : ∀ A ε, ∀ x ∈ A, G A (Function.update ε x true) - G A (Function.update ε x false) =
    ((Q : R) - ((Q⁻¹ : Rˣ) : R)) * G (A.erase x) ε
  one : ∀ A ε h, D.Fits A ε h → (∀ L, D.IsLift A h L → ∃ (k : Fin 1 → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) → G A ε = 1
  zero : ∀ A ε h (n : ℕ), 2 ≤ n → D.Fits A ε h →
    (∀ L, D.IsLift A h L → ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) → G A ε = 0

variable {Q} {D}

/-- Two solutions of the skein relation that agree at one choice of signs for each `A` are equal. -/
theorem states_unique {z : R} {F G : Finset X → (X → Bool) → R}
    (cF : ∀ A ε ε', (∀ x ∈ A, ε x = ε' x) → F A ε = F A ε') (cG : ∀ A ε ε', (∀ x ∈ A, ε x = ε' x) → G A ε = G A ε')
    (sF : ∀ A ε, ∀ x ∈ A, F A (Function.update ε x true) - F A (Function.update ε x false) = z * F (A.erase x) ε)
    (sG : ∀ A ε, ∀ x ∈ A, G A (Function.update ε x true) - G A (Function.update ε x false) = z * G (A.erase x) ε)
    (h : ∀ A, ∃ ε, F A ε = G A ε) (A : Finset X) (ε : X → Bool) : F A ε = G A ε := by
  induction hn : A.card using Nat.strong_induction_on generalizing A ε with
  | _ n ih =>
  subst hn
  obtain ⟨ε₀, h₀⟩ := h A
  have key : ∀ E : Finset X, E ⊆ A → F A (fun x => if x ∈ E then ε x else ε₀ x) = G A fun x => if x ∈ E then ε x else ε₀ x := by
    intro E
    induction E using Finset.induction_on with
    | empty => intro _; simpa using h₀
    | insert x E hx ihE =>
      intro hE
      have hxA := hE (Finset.mem_insert_self x E)
      have h1 := ihE ((Finset.subset_insert x E).trans hE)
      set η : X → Bool := fun x => if x ∈ E then ε x else ε₀ x with hη
      have e : (fun y => if y ∈ insert x E then ε y else ε₀ y) = Function.update η x (ε x) := by
        funext y
        by_cases hy : y = x
        · subst hy; rw [Function.update_self, if_pos (Finset.mem_insert_self _ _)]
        · simp [hη, hy]
      have s := (sF A η x hxA).trans ((congrArg (z * ·) (ih _ (Finset.card_erase_lt_of_mem hxA) _ η rfl)).trans (sG A η x hxA).symm)
      have u : η = Function.update η x (η x) := (Function.update_eq_self x η).symm
      rw [e]
      rw [u] at h1
      cases h2 : ε x <;> cases h3 : η x <;> rw [h3] at h1 <;> first | exact h1 | linear_combination h1 + s | linear_combination h1 - s
  have h1 := key A subset_rfl
  have hc : ∀ x ∈ A, (fun x => if x ∈ A then ε x else ε₀ x) x = ε x := fun x hx => if_pos hx
  rwa [cF A _ ε hc, cG A _ ε hc] at h1

/-- The vertex `v₀` does not end a strand. -/
lemma ne_of_not_hull {v : V} (h : ∀ x, D.r v ∉ D.hull x) (x : X) : D.σ (D.a x) ≠ v ∧ D.σ (D.c x) ≠ v :=
  ⟨fun e => h x (e ▸ D.b_mem x), fun e => h x (e ▸ D.d_mem x)⟩

lemma colourDet_congr {q qi : R} {v₀ : V} {A : Finset X} {ε ε' : X → Bool} (h : ∀ x ∈ A, ε x = ε' x) :
    D.colourDet q qi v₀ A ε = D.colourDet q qi v₀ A ε' := by
  have : D.row q qi v₀ A ε = D.row q qi v₀ A ε' := by
    funext u
    unfold row out
    congr 3
    refine Finset.sum_congr rfl fun x _ => ?_
    have w1 : wa q A ε x = wa q A ε' x := by
      unfold wa; by_cases hx : x ∈ A
      · rw [if_pos hx, if_pos hx, h x hx]
      · rw [if_neg hx, if_neg hx]
    have w2 : wc qi A ε x = wc qi A ε' x := by
      unfold wc; by_cases hx : x ∈ A
      · rw [if_pos hx, if_pos hx, h x hx]
      · rw [if_neg hx, if_neg hx]
    rw [w1, w2]
  unfold colourDet; rw [this]

/-- **Descending signs from the vertex `v₀`**: the state is an unlink, and the determinant is known. -/
theorem exists_descending_from {v₀ : V} (h₀ : ∀ x, D.r v₀ ∉ D.hull x) (A : Finset X) :
    ∃ (ε : X → Bool) (h : V → ℝ) (n : ℕ), 1 ≤ n ∧ D.Fits A ε h ∧
      (∀ L, D.IsLift A h L → ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) ∧
      (n = 1 → D.colourDet (Q : R) ((Q⁻¹ : Rˣ) : R) v₀ A ε = 1 ∧ stateWrithe A ε = D.descWrithe v₀) ∧
      (2 ≤ n → D.colourDet (Q : R) ((Q⁻¹ : Rˣ) : R) v₀ A ε = 0) := by
  have h₁ : ∀ x, D.σ.symm v₀ ≠ D.a x ∧ D.σ.symm v₀ ≠ D.c x := fun x =>
    ⟨fun e => (ne_of_not_hull h₀ x).1 (by rw [← e, apply_symm_apply]),
      fun e => (ne_of_not_hull h₀ x).2 (by rw [← e, apply_symm_apply])⟩
  have hP : D.next A (D.σ.symm v₀) = v₀ := by rw [next_other h₁, apply_symm_apply]
  obtain ⟨k, p, hp, hR⟩ := exists_listing_of_cycle (D.next A)
    (fun v => (∀ x ∈ A, v ≠ D.a x ∧ v ≠ D.c x) ∧ ((D.next A).SameCycle v v₀ → D.next A v = v₀)) (fun v => by
      by_cases hv : (D.next A).SameCycle v v₀
      · refine ⟨D.σ.symm v₀, ?_, fun x _ => h₁ x, fun _ => hP⟩
        rw [← Equiv.Perm.sameCycle_apply_right, hP]; exact hv
      by_cases h : ∃ x ∈ A, v = D.a x ∨ v = D.c x
      · refine ⟨D.next A v, Equiv.Perm.sameCycle_apply_right.2 (Equiv.Perm.SameCycle.refl _ _), ?_,
          fun h' => absurd (Equiv.Perm.sameCycle_apply_left.1 h') hv⟩
        obtain ⟨x, hx, rfl | rfl⟩ := h
        · rw [next_a hx]; exact fun y _ => ⟨fun e => a_ne_b _ _ e.symm, fun e => c_ne_b _ _ e.symm⟩
        · rw [next_c hx]; exact fun y _ => ⟨fun e => a_ne_d _ _ e.symm, fun e => c_ne_d _ _ e.symm⟩
      · push_neg at h
        exact ⟨v, Equiv.Perm.SameCycle.refl _ _, h, fun h' => absurd h' hv⟩)
  generalize numCycles (D.next A) = n at k p
  have hn : 1 ≤ n := by obtain ⟨i, -⟩ := hp.surj v₀; exact Nat.succ_le_of_lt i.pos
  haveI : NeZero n := ⟨by omega⟩
  -- the component of `v₀` is not the first one, if there are more
  obtain ⟨e, he⟩ : ∃ e : Perm (Fin n), 2 ≤ n → ∀ j ≤ k (e 0), p (e 0) j ≠ v₀ := by
    obtain ⟨i₀, j₀, hj₀, hv⟩ := hp.surj v₀
    by_cases hn2 : 2 ≤ n
    · obtain ⟨i₁, hi₁⟩ : ∃ i₁ : Fin n, i₁ ≠ i₀ := by
        by_cases h : i₀.val = 0
        · exact ⟨⟨1, by omega⟩, fun e => by rw [← e] at h; exact absurd h (by simp)⟩
        · exact ⟨⟨0, by omega⟩, fun e => h (by rw [← e])⟩
      refine ⟨swap 0 i₁, fun _ j hj h => hi₁ ?_⟩
      rw [swap_apply_left] at hj h
      exact (hp.inj _ _ _ _ hj hj₀ (h.trans hv.symm)).1
    · exact ⟨1, fun h => absurd h hn2⟩
  have hp' := hp.reindex e
  obtain ⟨ρ, hinj, hstep, hdesc, hstack⟩ := hp'.exists_rank
  obtain ⟨h, f1, -, t1, -⟩ := descending_of_listing hp' (fun i => (hR (e i)).1) hinj hstep hdesc hstack
  refine ⟨_, h, n, hn, f1, t1, fun h1 => ?_, fun h2 => ?_⟩
  · subst h1
    have hs : p (e 0) 0 = v₀ := by
      obtain ⟨i, j, hj, hv⟩ := hp.surj v₀
      obtain rfl : i = e 0 := Subsingleton.elim _ _
      rw [← hp.close]
      refine (hR (e 0)).2 ?_
      have hsc : ∀ j ≤ k (e 0), (D.next A).SameCycle (p (e 0) 0) (p (e 0) j) := by
        intro j
        induction j with
        | zero => intro _; exact Equiv.Perm.SameCycle.refl _ _
        | succ j ih =>
          intro hj; rw [← hp.step _ j (by omega)]
          exact Equiv.Perm.sameCycle_apply_right.2 (ih (by omega))
      rw [← hv]
      exact (hsc _ le_rfl).symm.trans (hsc j hj)
    refine ⟨colourDet_one hp' hs hinj hstep fun _ _ => rfl, ?_⟩
    -- the walk
    set m := k (e 0) with hm
    have hinj1 := fun j j' hj hj' h => (hp.inj (e 0) (e 0) j j' hj hj' h).2
    let w : ℕ → V := fun j => (⇑(D.next A))^[j] v₀
    have hwp : ∀ j ≤ m, w j = p (e 0) j := by
      intro j
      induction j with
      | zero => intro _; exact hs.symm
      | succ j ih =>
        intro hj
        change (⇑(D.next A))^[j + 1] v₀ = _
        rw [Function.iterate_succ_apply', ← hp.step _ j (by omega)]
        exact congrArg _ (ih (by omega))
    have hw : Walk (D.next A) (m + 1) w :=
      { step := fun j => (Function.iterate_succ_apply' _ _ _).symm
        close := by
          change (⇑(D.next A))^[m + 1] v₀ = v₀
          rw [Function.iterate_succ_apply']
          exact (congrArg _ (hwp m le_rfl)).trans ((hp.close (e 0)).trans hs)
        inj := fun i hi j hj h => by
          rw [hwp i (by omega), hwp j (by omega)] at h
          exact hinj1 i j (by omega) (by omega) h
        surj := fun v => by
          obtain ⟨i, j, hj, hv⟩ := hp.surj v
          obtain rfl : i = e 0 := Subsingleton.elim _ _
          exact ⟨j, by omega, by rw [hwp j hj, hv]⟩ }
    refine writhe_walk (ε := _) hw h₀ fun x _ i hi j hj h1 h2 => ?_
    rw [decide_eq_true_eq, ← h1, ← h2, hwp i (by omega), hwp j (by omega)]
    constructor
    · intro hl
      by_contra hc
      rcases Nat.lt_or_ge j i with hc' | hc'
      · exact absurd (hdesc 0 j i hc' (by omega)) hl.not_gt
      · obtain rfl : i = j := by omega
        exact lt_irrefl _ hl
    · intro hl; exact hdesc 0 i j hl (by omega)
  · exact colourDet_zero hp' (he h2) hinj hstep hstack fun _ _ => rfl

/-- **The determinant of the colouring equations solves the Conway skein relation**, up to a power of `q` that is known. -/
theorem colourDet_eq {G : Finset X → (X → Bool) → R} (hG : D.IsConwayState Q G) {v₀ : V} (h₀ : ∀ x, D.r v₀ ∉ D.hull x)
    (A : Finset X) (ε : X → Bool) :
    ((Q ^ stateWrithe A ε : Rˣ) : R) * D.colourDet (Q : R) ((Q⁻¹ : Rˣ) : R) v₀ A ε =
      ((Q ^ D.descWrithe v₀ : Rˣ) : R) * G A ε := by
  refine states_unique (z := (Q : R) - ((Q⁻¹ : Rˣ) : R))
    (F := fun A ε => ((Q ^ stateWrithe A ε : Rˣ) : R) * D.colourDet (Q : R) ((Q⁻¹ : Rˣ) : R) v₀ A ε)
    (G := fun A ε => ((Q ^ D.descWrithe v₀ : Rˣ) : R) * G A ε) (fun A ε ε' h => ?_) (fun A ε ε' h => ?_)
    (fun A ε x hx => ?_) (fun A ε x hx => ?_) (fun A => ?_) A ε
  · simp only; rw [stateWrithe_congr h, colourDet_congr h]
  · simp only; rw [hG.congr A ε ε' h]
  · obtain ⟨hb, hd⟩ := ne_of_not_hull h₀ x
    have hs := colourDet_skein (ε := ε) Q.mul_inv hx hb hd
    have w : ∀ b, stateWrithe A (Function.update ε x b) = stateWrithe (A.erase x) ε + if b then 1 else -1 := fun b => by
      rw [stateWrithe_erase hx, Function.update_self]
      congr 1
      exact stateWrithe_congr fun y hy => Function.update_of_ne (Finset.ne_of_mem_erase hy) _ _
    simp only [w, if_true, Bool.false_eq_true, if_false, zpow_add, zpow_neg, zpow_one, Units.val_mul]
    linear_combination ((Q ^ stateWrithe (A.erase x) ε : Rˣ) : R) * hs
  · simp only; rw [← mul_sub, hG.skein A ε x hx]; ring
  · obtain ⟨ε, h, n, hn, hf, ht, h1, h2⟩ := exists_descending_from (Q := Q) h₀ A
    refine ⟨ε, ?_⟩
    simp only
    rcases Nat.lt_or_ge n 2 with hn' | hn'
    · obtain rfl : n = 1 := by omega
      rw [(h1 rfl).1, (h1 rfl).2, hG.one A ε h hf ht]
    · rw [h2 hn', hG.zero A ε h n hn' hf ht, mul_zero, mul_zero]

end Shadow

end QOU.MathlibExt.PL
