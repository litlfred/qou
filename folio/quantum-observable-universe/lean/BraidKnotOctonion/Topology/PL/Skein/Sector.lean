/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Read

set_option autoImplicit false

/-!
# The letter of a sector depends on the order of the strands

`letter_near`: let the strands of a sector have the same order on its two half-planes as those of a sector
of a generic closed braid, and the same sign at the swap, if there is one. Then the letters of the two
sectors agree.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {D : Fin (n + 1) → ℕ → ℝ × ℝ}

/-- The number of strands inside of a swap, on the place where it is met, is the rank. -/
lemma rk_near (hG : AngRead.Generic M σ D) {k : ℕ} (hk : k < M) (ρ : Equiv.Perm (Fin (n + 1)))
    {A B : Fin (n + 1) → ℝ × ℝ} (h0 : ∀ p q, (D (ρ p) k).1 < (D (ρ q) k).1 → (A p).1 < (A q).1)
    (h1 : ∀ p q, (angDataNext M σ D (ρ p) k).1 < (angDataNext M σ D (ρ q) k).1 → (B p).1 < (B q).1)
    {p q : Fin (n + 1)} (h : Swaps M σ D k (ρ p) (ρ q)) :
    rk A B (mt A B (p, q)) p = rank D k (ρ p) := by
  have hS : SW A B (p, q) := ⟨sub_pos.2 (h0 _ _ h.1), sub_neg.2 (h1 _ _ h.2)⟩
  rw [show rk A B (mt A B (p, q)) p = rkF A B (p, q) from rk_meet hS]
  unfold rkF rank
  rw [← Finset.card_map ρ.toEmbedding]
  congr 1; ext r'
  obtain ⟨r, rfl⟩ := ρ.surjective r'
  simp only [Finset.mem_map_equiv, Finset.mem_filter, Finset.mem_univ, true_and, Equiv.symm_apply_apply]
  have a0 := hS.1; have b0 := hS.2
  -- the strand `r` keeps its order with `q`
  have keep : ∀ x y, (D (ρ x) k).1 < (D (ρ y) k).1 → ¬ (y = p ∧ x = q) → (B x).1 < (B y).1 :=
    fun x y hxy hne => by
      rcases lt_trichotomy (angDataNext M σ D (ρ x) k).1 (angDataNext M σ D (ρ y) k).1 with e | e | e
      · exact h1 _ _ e
      · rw [ρ.injective (hG.next_inj hk e)] at hxy; exact absurd hxy (lt_irrefl _)
      · have := Swaps.unique hG hk h ⟨hxy, e⟩
        exact absurd ⟨(ρ.injective this.1).symm, (ρ.injective this.2).symm⟩ hne
  simp only [pq, dd] at a0 b0 ⊢
  constructor
  · intro hr
    rcases lt_trichotomy (D (ρ p) k).1 (D (ρ r) k).1 with e | e | e
    · exact e
    · obtain rfl := ρ.injective (hG.inj k hk _ _ e); exact absurd hr (by linarith)
    · exfalso
      rcases lt_trichotomy (D (ρ q) k).1 (D (ρ r) k).1 with e' | e' | e'
      · exact h.no_between hG hk e' e
      · obtain rfl := ρ.injective (hG.inj k hk _ _ e'); exact absurd hr (by simp)
      · have c1 := h0 _ _ e'
        have c2 := keep r q e' (fun c => by rw [c.1] at a0; exact absurd a0 (by simp))
        nlinarith [mul_pos a0 (sub_pos.2 c2), mul_pos (neg_pos.2 b0) (sub_pos.2 c1)]
  · intro hr
    have e' := h.1.trans hr
    have c1 := h0 _ _ e'
    have c2 := keep q r e' (fun c => by rw [c.1] at hr; exact absurd hr (lt_irrefl _))
    nlinarith [mul_pos a0 (sub_pos.2 c2), mul_pos (neg_pos.2 b0) (sub_pos.2 c1)]

/-- **The letter of a sector depends on the order of the strands on its half-planes** and on the sign of
the swap. -/
theorem letter_near (hG : AngRead.Generic M σ D) {k : ℕ} (hk : k < M) (ρ : Equiv.Perm (Fin (n + 1)))
    {A B : Fin (n + 1) → ℝ × ℝ} {l : List (Pr n)} (hl : IsEv A B l)
    (h0 : ∀ p q, (D (ρ p) k).1 < (D (ρ q) k).1 → (A p).1 < (A q).1)
    (h1 : ∀ p q, (angDataNext M σ D (ρ p) k).1 < (angDataNext M σ D (ρ q) k).1 → (B p).1 < (B q).1)
    (hO : ∀ p q, Swaps M σ D k (ρ p) (ρ q) → ov A B (p, q) = innerOver M σ D k (ρ p) (ρ q)) :
    l.filterMap (ltr A B) = (letter (M := M) (σ := σ) (D := D) k).toList := by
  have sw : ∀ x : Pr n, SW A B x ↔ Swaps M σ D k (ρ x.1) (ρ x.2) := by
    rintro ⟨p, q⟩
    refine ⟨fun h => ?_, fun h => ⟨sub_pos.2 (h0 _ _ h.1), sub_neg.2 (h1 _ _ h.2)⟩⟩
    have a0 := sub_pos.1 h.1; have b0 := sub_neg.1 h.2
    dsimp only at a0 b0 ⊢
    constructor
    · rcases lt_trichotomy (D (ρ q) k).1 (D (ρ p) k).1 with e | e | e
      · exact e
      · rw [ρ.injective (hG.inj k hk _ _ e)] at a0; exact absurd a0 (lt_irrefl _)
      · exact absurd (h0 _ _ e) a0.asymm
    · rcases lt_trichotomy (angDataNext M σ D (ρ p) k).1 (angDataNext M σ D (ρ q) k).1 with e | e | e
      · exact e
      · rw [ρ.injective (hG.next_inj hk e)] at b0; exact absurd b0 (lt_irrefl _)
      · exact absurd (h1 _ _ e) b0.asymm
  by_cases hex : ∃ p q, Swaps M σ D k p q
  · obtain ⟨p', q', h⟩ := hex
    obtain ⟨p, rfl⟩ := ρ.surjective p'
    obtain ⟨q, rfl⟩ := ρ.surjective q'
    have e : l = [(p, q)] := isEv_single hl fun x => by
      rw [sw]
      refine ⟨fun hx => ?_, fun hx => hx ▸ h⟩
      have := Swaps.unique hG hk hx h
      exact Prod.ext (ρ.injective this.1) (ρ.injective this.2)
    have hr := rk_near hG hk ρ h0 h1 h
    rw [e, letter_of_swaps hG hk h, List.filterMap_cons, List.filterMap_nil]
    have : ltr A B (p, q) = some (⟨rank D k (ρ p), rank_lt h⟩, innerOver M σ D k (ρ p) (ρ q)) := by
      unfold ltr
      rw [dif_pos (by rw [hr]; exact rank_lt h), hO _ _ h]
      exact congrArg some (Prod.ext (Fin.ext hr) rfl)
    rw [this]; rfl
  · rw [isEv_nil hl fun x hx => hex ⟨_, _, (sw x).1 hx⟩]
    unfold letter; rw [dif_neg hex]; rfl

/-- **Without a swap there are no letters.** -/
lemma nil_of_order {A B A' B' : Fin (n + 1) → ℝ × ℝ} {l : List (Pr n)} (hl : IsEv A' B' l)
    (hA : ∀ p q, (A p).1 = (A q).1 → p = q) (h : ∀ p q, (A p).1 < (A q).1 → (B p).1 < (B q).1)
    (h0 : ∀ p q, (A p).1 < (A q).1 → (A' p).1 < (A' q).1)
    (h1 : ∀ p q, (B p).1 < (B q).1 → (B' p).1 < (B' q).1) : l = [] :=
  isEv_nil hl fun x hx => by
    have a0 := sub_pos.1 hx.1; have b0 := sub_neg.1 hx.2
    rcases lt_trichotomy (A x.1).1 (A x.2).1 with e | e | e
    · exact (h0 _ _ e).asymm a0
    · rw [hA _ _ e] at a0; exact lt_irrefl _ a0
    · exact (h1 _ _ (h _ _ e)).asymm b0

end QOU.MathlibExt.PL
