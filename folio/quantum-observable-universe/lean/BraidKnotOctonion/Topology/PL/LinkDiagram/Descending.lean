/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LinkDiagram.CycleRank
import BraidKnotOctonion.Topology.PL.LinkDiagram.Triangles

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Every diagram becomes an unlink by crossing changes

List the vertices of a diagram component after component, along each component, starting at a vertex that does not end a
strand of a crossing. Give the vertices heights that descend along this list. Then the heights fit some signs `ε` of the
crossings, their negatives fit the opposite signs, and both lifts are towers (`Shadow.exists_descending`). So
for a suitable choice of signs, and for the opposite one, the link is an unlink with as many components as the diagram.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram CombinatorialMapEuler

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] {D : Shadow V X}
  {A : Finset X}

/-- A component has at least three vertices. -/
lemma next_next_ne (v : V) : D.next A (D.next A v) ≠ v := fun h => by
  set w := D.next A v with hw
  have hvw : v ≠ w := fun e => edge_ne (D := D) (A := A) v (congrArg D.r (e.trans hw))
  set z := (2⁻¹ : ℝ) • D.r v + (2⁻¹ : ℝ) • D.r w with hz
  have h1 : z ∈ D.edge A v := ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, rfl⟩
  have h2 : z ∈ D.edge A w := by
    unfold edge; rw [h]; exact ⟨2⁻¹, 2⁻¹, by norm_num, by norm_num, by norm_num, add_comm _ _⟩
  have hr := edge_ne (D := D) (A := A) v
  rw [← hw] at hr
  have key := meet_next hvw (fun x hx => ⟨?_, ?_⟩) h1 h2
  · rcases key with ⟨-, e⟩ | ⟨-, e⟩
    · apply hr
      have : (2⁻¹ : ℝ) • D.r v = (2⁻¹ : ℝ) • D.r w := by
        rw [← sub_eq_zero] at e ⊢; rw [← e, hz]; module
      exact smul_right_injective _ (by norm_num : (2⁻¹ : ℝ) ≠ 0) this
    · apply hr
      have : (2⁻¹ : ℝ) • D.r v = (2⁻¹ : ℝ) • D.r w := by
        rw [eq_comm, ← sub_eq_zero] at e ⊢; rw [← neg_eq_zero, ← e, hz]; module
      exact smul_right_injective _ (by norm_num : (2⁻¹ : ℝ) ≠ 0) this
  · rintro ⟨e1, e2⟩
    rw [e1, next_a hx, e2] at hw; exact c_ne_b _ _ hw
  · rintro ⟨e1, e2⟩
    rw [e1, next_c hx, e2] at hw; exact a_ne_d _ _ hw

/-- **The descending heights along a listing** of the vertices whose cycles do not end at a strand of a kept crossing. -/
theorem descending_of_listing {n : ℕ} {k : Fin n → ℕ} {q : Fin n → ℕ → V} (hq : Listing (D.next A) n k q)
    (hR : ∀ i, ∀ x ∈ A, q i (k i) ≠ D.a x ∧ q i (k i) ≠ D.c x) {ρ : V → ℕ} (hinj : ∀ v w, ρ v = ρ w → v = w)
    (hstep : ∀ i, ∀ j < k i, ρ (q i (j + 1)) = ρ (q i j) + 1)
    (hdesc : ∀ i j j', j < j' → j' ≤ k i → ρ (q i j) < ρ (q i j'))
    (hstack : ∀ i i' j j', i < i' → j ≤ k i → j' ≤ k i' → ρ (q i j) < ρ (q i' j')) :
    ∃ h : V → ℝ, D.Fits A (fun x => decide (ρ (D.a x) < ρ (D.c x))) h ∧
    D.Fits A (fun x => !decide (ρ (D.a x) < ρ (D.c x))) (fun v => -h v) ∧
    (∀ L, D.IsLift A h L → ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) ∧
    ∀ L, D.IsLift A (fun v => -h v) L → ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht (-1)) k p L := by
  have hk : ∀ i, 2 ≤ k i := fun i => by
    by_contra hc
    have hc' : k i = 0 ∨ k i = 1 := by omega
    have h1 := hq.close i
    rcases hc' with h0 | h0
    · rw [h0] at h1; exact next_next_ne (D := D) (A := A) (q i 0) (by rw [h1, h1])
    · have h2 := hq.step i 0 (by omega)
      rw [h0] at h1; exact next_next_ne (D := D) (A := A) (q i 0) (by rw [h2, h1])
  -- a strand of a kept crossing is not a closing edge
  have hs : ∀ v, (∃ x ∈ A, v = D.a x ∨ v = D.c x) → ρ (D.next A v) = ρ v + 1 := by
    rintro v ⟨x, hx, hv⟩
    obtain ⟨i, j, hj, rfl⟩ := hq.surj v
    have hj' : j < k i := lt_of_le_of_ne hj fun e => by
      subst e; exact hv.elim (hR i x hx).1 (hR i x hx).2
    rw [hq.step i j hj', hstep i j hj']
  have hab : ∀ x ∈ A, ρ (D.σ (D.a x)) = ρ (D.a x) + 1 := fun x hx => by
    rw [← next_a hx]; exact hs _ ⟨x, hx, Or.inl rfl⟩
  have hcd : ∀ x ∈ A, ρ (D.σ (D.c x)) = ρ (D.c x) + 1 := fun x hx => by
    rw [← next_c hx]; exact hs _ ⟨x, hx, Or.inr rfl⟩
  have hne : ∀ x ∈ A, ρ (D.a x) ≠ ρ (D.c x) ∧ ρ (D.a x) ≠ ρ (D.c x) + 1 ∧ ρ (D.c x) ≠ ρ (D.a x) + 1 :=
    fun x hx => ⟨fun e => D.ac_ne x (hinj _ _ e), fun e => a_ne_d x x (hinj _ _ (e.trans (hcd x hx).symm)),
      fun e => c_ne_b x x (hinj _ _ (e.trans (hab x hx).symm))⟩
  have tower : ∀ (s : ℝ) (h : V → ℝ), (∀ v, s * h v = -(ρ v : ℝ)) → ∀ L, D.IsLift A h L →
      ∃ (k : Fin n → ℕ) (p : _ → ℕ → _), IsTower (ht s) k p L := by
    intro s h hh L hL
    refine ⟨k, fun i j => D.lift h (q i j), hk, fun i j j' hj hj' => ?_, fun i i' j j' hi hj hj' => ?_, ?_⟩
    · rw [ht_apply, ht_apply, lift_two, lift_two, hh, hh, neg_lt_neg_iff]; exact_mod_cast hdesc i j j' hj hj'
    · rw [ht_apply, ht_apply, lift_two, lift_two, hh, hh, neg_lt_neg_iff]; exact_mod_cast hstack i i' j j' hi hj hj'
    · rw [show L.dedges = _ from hL]
      ext e
      constructor
      · rintro ⟨v, rfl⟩
        obtain ⟨i, j, hj, rfl⟩ := hq.surj v
        rcases hj.lt_or_eq with hj | rfl
        · exact ⟨i, Or.inl ⟨j, hj, by simp only [hq.step i j hj]⟩⟩
        · exact ⟨i, Or.inr (by simp only [hq.close i])⟩
      · rintro ⟨i, ⟨j, hj, rfl⟩ | rfl⟩
        · exact ⟨q i j, by simp only [hq.step i j hj]⟩
        · exact ⟨q i (k i), by simp only [hq.close i]⟩
  refine ⟨fun v => -(ρ v : ℝ), fun x hx => ?_, fun x hx => ?_,
    tower 1 _ fun v => one_mul _, tower (-1) _ fun v => by ring⟩
  · unfold Under
    simp only [decide_eq_true_eq, decide_eq_false_iff_not, neg_lt_neg_iff, Nat.cast_lt, hab x hx, hcd x hx]
    have := hne x hx
    constructor <;> intro <;> omega
  · unfold Under
    simp only [Bool.not_eq_true', Bool.not_eq_false', decide_eq_true_eq, decide_eq_false_iff_not, neg_neg, Nat.cast_lt,
      hab x hx, hcd x hx]
    have := hne x hx
    constructor <;> intro <;> omega

/-- **The descending heights.** -/
theorem exists_descending (D : Shadow V X) (A : Finset X) : ∃ (ε : X → Bool) (h : V → ℝ), D.Fits A ε h ∧
    D.Fits A (fun x => !ε x) (fun v => -h v) ∧
    (∀ L, D.IsLift A h L → ∃ (k : Fin (numCycles (D.next A)) → ℕ) (p : _ → ℕ → _), IsTower (ht 1) k p L) ∧
    ∀ L, D.IsLift A (fun v => -h v) L →
      ∃ (k : Fin (numCycles (D.next A)) → ℕ) (p : _ → ℕ → _), IsTower (ht (-1)) k p L := by
  obtain ⟨k, q, hq, hR⟩ := exists_listing (D.next A) (fun v => ∀ x ∈ A, v ≠ D.a x ∧ v ≠ D.c x) (fun v => by
    by_cases h : ∃ x ∈ A, v = D.a x ∨ v = D.c x
    · obtain ⟨x, hx, rfl | rfl⟩ := h
      · rw [next_a hx]
        exact Or.inr fun y _ => ⟨fun e => a_ne_b _ _ e.symm, fun e => c_ne_b _ _ e.symm⟩
      · rw [next_c hx]
        exact Or.inr fun y _ => ⟨fun e => a_ne_d _ _ e.symm, fun e => c_ne_d _ _ e.symm⟩
    · push_neg at h; exact Or.inl h)
  obtain ⟨ρ, hinj, hstep, hdesc, hstack⟩ := hq.exists_rank
  exact ⟨_, descending_of_listing hq hR hinj hstep hdesc hstack⟩

end Shadow

end QOU.MathlibExt.PL
