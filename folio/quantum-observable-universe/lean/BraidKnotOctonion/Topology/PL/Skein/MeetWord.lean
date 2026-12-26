/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.MeetData

set_option autoImplicit false

/-!
# The word away from the crossing

`eventually_midWord`: generic data near the data at the crossing of the last sector read, away from the
crossing, the letters of all sectors but the last.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ} {R S : Fin (n + 1) → ℕ → ℝ × ℝ}
  {s t : Fin (n + 1)} {τ τ' : ℝ}

/-- **Data near given data** keep the order of the strands on every half-plane, and the signs of the swaps. -/
lemma eventually_order (hM : 0 < M) (S : Fin (n + 1) → ℕ → ℝ × ℝ) : ∀ᶠ x in 𝓝 (AngData.coords M S),
    (∀ k, k < M → ∀ p q, (S p k).1 < (S q k).1 → (dataOf x p k).1 < (dataOf x q k).1) ∧
    ∀ k, k < M → ∀ p q, det2 ((S p k).1 - (S q k).1, (S p k).2 - (S q k).2)
        ((angDataNext M σ S p k).1 - (angDataNext M σ S q k).1,
          (angDataNext M σ S p k).2 - (angDataNext M σ S q k).2) ≠ 0 →
      ov (hp (dataOf x) k) (hpN M σ (dataOf x) k) (p, q) = innerOver M σ S k p q := by
  have c : ∀ p k, ContinuousAt (fun x : Coord n M → ℝ => dataOf x p k) (AngData.coords M S) :=
    fun p k => (AngData.continuous_dataOf p k).continuousAt
  have c' : ∀ p k, ContinuousAt (fun x : Coord n M → ℝ => angDataNext M σ (dataOf x) p k)
      (AngData.coords M S) := fun p k => by
    unfold angDataNext; split_ifs
    exacts [c _ _, c _ _]
  have v : ∀ p k, k < M → dataOf (AngData.coords M S) p k = S p k := fun p k hk =>
    AngData.dataOf_coords S p hk
  have v' : ∀ p k, angDataNext M σ (dataOf (AngData.coords M S)) p k = angDataNext M σ S p k := fun p k =>
    angDataNext_dataOf_coords hM S p k
  have h1 : ∀ᶠ x in 𝓝 (AngData.coords M S), ∀ (k : Fin M) (p q : Fin (n + 1)),
      (S p k).1 < (S q k).1 → (dataOf x p k).1 < (dataOf x q k).1 :=
    Filter.eventually_all.2 fun k => Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => by
      by_cases hpq : (S p k).1 < (S q k).1
      · exact ((c p k).fst.eventually_lt (c q k).fst (by rw [v p k k.2, v q k k.2]; exact hpq)).mono
          fun _ h _ => h
      · exact Filter.Eventually.of_forall fun _ h => absurd h hpq
  have h2 : ∀ᶠ x in 𝓝 (AngData.coords M S), ∀ (k : Fin M) (p q : Fin (n + 1)),
      det2 ((S p k).1 - (S q k).1, (S p k).2 - (S q k).2)
        ((angDataNext M σ S p k).1 - (angDataNext M σ S q k).1,
          (angDataNext M σ S p k).2 - (angDataNext M σ S q k).2) ≠ 0 →
      ov (hp (dataOf x) k) (hpN M σ (dataOf x) k) (p, q) = innerOver M σ S k p q :=
    Filter.eventually_all.2 fun k => Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => by
      by_cases hne : det2 ((S p k).1 - (S q k).1, (S p k).2 - (S q k).2)
        ((angDataNext M σ S p k).1 - (angDataNext M σ S q k).1,
          (angDataNext M σ S p k).2 - (angDataNext M σ S q k).2) = 0
      · exact Filter.Eventually.of_forall fun _ h => absurd hne h
      have cd : ContinuousAt (fun x : Coord n M → ℝ =>
          det2 ((dataOf x p k).1 - (dataOf x q k).1, (dataOf x p k).2 - (dataOf x q k).2)
            ((angDataNext M σ (dataOf x) p k).1 - (angDataNext M σ (dataOf x) q k).1,
              (angDataNext M σ (dataOf x) p k).2 - (angDataNext M σ (dataOf x) q k).2))
          (AngData.coords M S) :=
        (((c p k).fst.sub (c q k).fst).mul ((c' p k).snd.sub (c' q k).snd)).sub
          (((c p k).snd.sub (c q k).snd).mul ((c' p k).fst.sub (c' q k).fst))
      rcases lt_or_gt_of_ne hne with h | h
      · refine (cd.eventually_lt continuousAt_const (by rw [v p k k.2, v q k k.2, v', v']; exact h)).mono
          fun x hx _ => ?_
        unfold ov innerOver
        exact (decide_eq_false (not_lt.2 (le_of_lt hx))).trans (decide_eq_false (not_lt.2 h.le)).symm
      · refine (continuousAt_const.eventually_lt cd (by rw [v p k k.2, v q k k.2, v', v']; exact h)).mono
          fun x hx _ => ?_
        unfold ov innerOver
        exact (decide_eq_true hx).trans (decide_eq_true h).symm
  filter_upwards [h1, h2] with x g1 g2
  exact ⟨fun k hk => g1 ⟨k, hk⟩, fun k hk => g2 ⟨k, hk⟩⟩

/-- **At a swap the heights are different.** -/
lemma AngData.det_swap (A : AngData M σ d R) {k : ℕ} (hk : k < M) {p q : Fin (n + 1)}
    (h : Swaps M σ R k p q) : det2 ((R p k).1 - (R q k).1, (R p k).2 - (R q k).2)
        ((angDataNext M σ R p k).1 - (angDataNext M σ R q k).1,
          (angDataNext M σ R p k).2 - (angDataNext M σ R q k).2) ≠ 0 := by
  intro h0
  have hw : SW (hp R k) (hpN M σ R k) (p, q) := ⟨sub_pos.2 h.1, sub_neg.2 h.2⟩
  have hm := mt_mem hw
  have hd := hw.den_pos
  have e0 : mt (hp R k) (hpN M σ R k) (p, q) * (dd (hp R k) (p, q) - dd (hpN M σ R k) (p, q)) =
      dd (hp R k) (p, q) := div_mul_cancel₀ _ hd.ne'
  generalize mt (hp R k) (hpN M σ R k) (p, q) = u at hm e0
  simp only [dd, hp, hpN] at hd e0
  simp only [det2] at h0
  refine h.ne (A.slab k hk u ⟨hm.1.le, hm.2.le⟩ p q (Prod.ext ?_ ?_))
  · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linear_combination -e0
  · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    refine sub_eq_zero.1 ((mul_eq_zero.1 (?_ : _ * ((R p k).1 - (R q k).1 -
      ((angDataNext M σ R p k).1 - (angDataNext M σ R q k).1)) = 0)).resolve_right hd.ne')
    linear_combination h0 + (((angDataNext M σ R p k).2 - (angDataNext M σ R q k).2) -
      ((R p k).2 - (R q k).2)) * e0

/-- **A sector whose half-planes both have a given order** of the strands, except for one pair, and the same
order of this pair, has no letters. -/
lemma nil_of_key {A B : Fin (n + 1) → ℝ × ℝ} {l : List (Pr n)} (hl : IsEv A B l) (K : Fin (n + 1) → ℝ)
    {u v : Fin (n + 1)} (hK : ∀ p q, K p = K q → p = q ∨ (p = u ∨ p = v) ∧ (q = u ∨ q = v))
    (hA : ∀ p q, K p < K q → (A p).1 < (A q).1) (hB : ∀ p q, K p < K q → (B p).1 < (B q).1)
    (a : (A u).1 < (A v).1) (b : (B u).1 < (B v).1) : l = [] :=
  isEv_nil hl fun x hx => by
    have a0 := sub_pos.1 hx.1; have b0 := sub_neg.1 hx.2
    obtain ⟨p, q⟩ := x
    dsimp only at a0 b0
    rcases lt_trichotomy (K p) (K q) with e | e | e
    · exact (hA _ _ e).asymm a0
    · rcases hK _ _ e with rfl | ⟨rfl | rfl, rfl | rfl⟩
      · exact lt_irrefl _ a0
      · exact lt_irrefl _ a0
      · exact a.asymm a0
      · exact b.asymm b0
      · exact lt_irrefl _ a0
    · exact (hB _ _ e).asymm b0

/-- **The word away from the crossing.** -/
theorem eventually_midWord (A : AngData M σ d R) (hG : AngRead.Generic M σ R)
    (hT₀ : Thin (M + 1) σ (meetD M τ σ R) s t) (hX₀ : Meets (M + 1) σ (meetD M τ σ R) s t)
    (h0 : 0 < τ') (hT : Thin (M + 3) σ (slim (M + 1) τ' σ (meetD M τ σ R)) s t) :
    ∀ᶠ x in 𝓝 (AngData.coords (M + 3) (slim (M + 1) τ' σ (meetD M τ σ R))), ∀ l : ℕ → List (Pr n),
      (∀ i < M + 3, IsEv (hp (dataOf x) i) (hpN (M + 3) σ (dataOf x) i) (l i)) →
      midWord (M + 3) σ (dataOf x) l =
        (List.range (M - 1)).filterMap (letter (M := M) (σ := σ) (D := R)) := by
  have hM := A.three
  have hX : Meets (M + 3) σ (slim (M + 1) τ' σ (meetD M τ σ R)) s t := hX₀.slimmed (by omega) h0
  -- the data on the half-planes away from the crossing
  have v0 : ∀ p, slim (M + 1) τ' σ (meetD M τ σ R) p 0 = meetD M τ σ R p 0 := fun p => slim_zero p
  have vk : ∀ p k, k < M → slim (M + 1) τ' σ (meetD M τ σ R) p (k + 2) = R (σ p) k := fun p k hk => by
    rw [slim_mid (M := M + 1) p (k := k + 1) (by omega) (by omega), meetD_succ]
  refine (eventually_order (σ := σ) (show 0 < M + 3 by omega) _).mono fun x ⟨ho, hs⟩ l hl => ?_
  have nx : ∀ i, i + 1 < M + 3 → ∀ p, hpN (M + 3) σ (dataOf x) i p = dataOf x p (i + 1) := fun i hi p => by
    unfold hpN angDataNext; rw [if_pos hi]
  unfold midWord
  obtain ⟨N, rfl⟩ : ∃ N, M = N + 1 := ⟨M - 1, by omega⟩
  rw [show N + 1 + 3 - 2 = N + 2 by omega, flatMap_range_ends]
  have f0 : l (0 + 1) = [] := by
    refine nil_of_key (hl 1 (by omega)) (fun p => (meetD (N + 1) τ σ R p 0).1) (u := t) (v := s) ?_ ?_ ?_ ?_ ?_
    · intro p q e
      rcases hT₀.inj p q e with h | ⟨h1, h2⟩
      · exact Or.inl h
      · exact Or.inr ⟨h1.symm, h2.symm⟩
    · intro p q e
      exact ho 1 (by omega) p q (hT.next p q (by rw [v0, v0]; exact e))
    · intro p q e
      rw [nx 1 (by omega), nx 1 (by omega)]
      refine ho 2 (by omega) p q ?_
      have := hT₀.next p q e
      rwa [show (1 : ℕ) = 0 + 1 from rfl, meetD_succ, meetD_succ, ← vk p 0 (by omega),
        ← vk q 0 (by omega)] at this
    · exact ho 1 (by omega) t s hX.out
    · rw [nx 1 (by omega), nx 1 (by omega)]
      refine ho 2 (by omega) t s ?_
      have := hX₀.out
      rwa [show (1 : ℕ) = 0 + 1 from rfl, meetD_succ, meetD_succ, ← vk t 0 (by omega),
        ← vk s 0 (by omega)] at this
  have fl : l (N + 1 + 1) = [] := by
    have w : ∀ p, meetD (N + 1) τ σ R p (N + 1 + 1 - 1) = slim (N + 1 + 1) τ' σ (meetD (N + 1) τ σ R) p (N + 2) :=
      fun p => by rw [vk p N (by omega), Nat.add_sub_cancel, meetD_succ]
    refine nil_of_key (hl (N + 2) (by omega)) (fun p => (meetD (N + 1) τ σ R (σ p) 0).1)
      (u := σ.symm s) (v := σ.symm t) ?_ ?_ ?_ ?_ ?_
    · intro p q e
      have inv : ∀ {r y}, σ r = y → r = σ.symm y := fun h => by rw [← h, Equiv.symm_apply_apply]
      rcases hT₀.inj _ _ e with h | ⟨h1, h2⟩
      · exact Or.inl (σ.injective h)
      · exact Or.inr ⟨h1.imp inv inv, h2.imp inv inv⟩
    · intro p q e
      have := hT₀.prev p q e
      rw [w, w] at this
      exact ho (N + 2) (by omega) p q this
    · intro p q e
      rw [nx _ (by omega), nx _ (by omega)]
      exact ho (N + 3) (by omega) p q (hT.prev p q (by rw [v0, v0]; exact e))
    · have := hX₀.inn
      rw [w, w] at this
      exact ho (N + 2) (by omega) _ _ this
    · rw [nx _ (by omega), nx _ (by omega)]
      exact ho (N + 3) (by omega) _ _ hX.inn
  rw [f0, fl, List.filterMap_nil, List.filterMap_nil, List.nil_append, List.append_nil, Nat.add_sub_cancel,
    List.filterMap_eq_flatMap_toList]
  refine List.flatMap_congr fun i hi => ?_
  have hi := List.mem_range.1 hi
  have an : ∀ p, angDataNext (N + 1) σ R p i = R p (i + 1) := fun p => by
    unfold angDataNext; rw [if_pos (by omega)]
  have an' : ∀ p, angDataNext (N + 1 + 3) σ (slim (N + 1 + 1) τ' σ (meetD (N + 1) τ σ R)) p (i + 2) =
      R (σ p) (i + 1) := fun p => by
    unfold angDataNext; rw [if_pos (by omega)]; exact vk p (i + 1) (by omega)
  refine letter_near hG (show i < N + 1 by omega) σ (hl (i + 1 + 1) (by omega)) ?_ ?_ ?_
  · intro p q e
    exact ho (i + 2) (by omega) p q (by rw [vk p i (by omega), vk q i (by omega)]; exact e)
  · intro p q e
    rw [an, an] at e
    rw [nx _ (by omega), nx _ (by omega)]
    exact ho (i + 1 + 2) (by omega) p q (by
      rw [vk p (i + 1) (by omega), vk q (i + 1) (by omega)]; exact e)
  · intro p q hsw
    have hd := A.det_swap (by omega) hsw
    rw [an, an] at hd
    refine (hs (i + 2) (by omega) p q ?_).trans ?_
    · rw [an', an', vk p i (by omega), vk q i (by omega)]; exact hd
    · unfold innerOver
      rw [an', an', an, an, vk p i (by omega), vk q i (by omega)]

end QOU.MathlibExt.PL
