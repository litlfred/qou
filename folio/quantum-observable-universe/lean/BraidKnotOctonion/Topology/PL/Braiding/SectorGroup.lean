-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.SectorNear

set_option autoImplicit false

/-!
# The swaps of a sector met at one place

Fix a place `v` inside a sector. The swaps met at `v` sit at points of the line `t = v`; two strands
at the same point of that line swap, met at `v` (`meet_pair`). Suppose that only one strand `p` can
be involved in a coincidence: swaps not involving `p` are met at distinct places. Then the swaps
met at `v` are (`classify`):

* none;
* one swap, alone at its point;
* two swaps at two different points, each alone there;
* the three swaps of three strands at one point, `p` among them, with nobody else there.

Two lemmas read the letters. Where a swap is met, the sign of the swap is the sign of the height
difference there (`det_meet`). And for three strands that swap pairwise, the three values of `pq`
agree (`pq_triple`), so the order of the three meetings is one sign.

## What is a THEOREM here

* `Sec.pq_eq_mul` — `pq x (r, x.2)` is the distance of `r` from the meeting, times a positive
  number.
* `Sec.meet_pair` — two strands at one point of the line `t = v` swap there.
* `Sec.classify` — **the swaps met at one place.**
* `Sec.rk_add_two` — a swap met further out has at least two fewer strands outside it.
* `Sec.det_meet`, `Sec.pq_triple` — the sign of a swap, and the three swaps of three strands.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Sec

open Finset

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

variable {m : ℕ} {A B : Fin (m + 1) → 𝕜 × 𝕜}

/-- `pq x (r, x.2)` is the distance of `r` from the meeting of `x`, times a positive number. -/
lemma pq_eq_mul {x : Pr m} (h : SW A B x) (r : Fin (m + 1)) :
    pq A B x (r, x.2) = ((pt A B r (mt A B x)).1 - (pt A B x.2 (mt A B x)).1) *
      (dd A x - dd B x) := by
  have hm : mt A B x * (dd A x - dd B x) = dd A x := div_mul_cancel₀ _ h.den_pos.ne'
  have e := pt_fst_sub (A := A) (B := B) (r, x.2) (mt A B x)
  simp only at e
  rw [e]; unfold pq; linear_combination (dd A (r, x.2) - dd B (r, x.2)) * hm

lemma pq_zero_iff {x : Pr m} (h : SW A B x) (r : Fin (m + 1)) :
    pq A B x (r, x.2) = 0 ↔ (pt A B r (mt A B x)).1 = (pt A B x.1 (mt A B x)).1 := by
  rw [pq_eq_mul h, mul_eq_zero, pt_meet h, sub_eq_zero]
  exact ⟨fun e => e.resolve_right h.den_pos.ne', Or.inl⟩

variable {v : 𝕜}

/-- **Two strands at one point of the line `t = v` swap, met at `v`.** -/
lemma meet_pair (hv0 : 0 < v) (hv1 : v < 1) {q r : Fin (m + 1)}
    (hend : dd A (q, r) ≠ 0 ∨ dd B (q, r) ≠ 0) (h : (pt A B q v).1 = (pt A B r v).1) :
    (SW A B (q, r) ∧ mt A B (q, r) = v) ∨ (SW A B (r, q) ∧ mt A B (r, q) = v) := by
  have e := pt_fst_sub (A := A) (B := B) (q, r) v
  simp only at e
  rw [h, sub_self] at e
  set a := dd A (q, r)
  set b := dd B (q, r)
  have hab : a ≠ 0 ∧ b ≠ 0 := by
    rcases hend with h1 | h1
    · refine ⟨h1, fun hb => h1 ?_⟩
      rw [hb, mul_zero, add_zero] at e
      exact (mul_eq_zero.1 e.symm).resolve_left (by linarith)
    · refine ⟨fun ha => h1 ?_, h1⟩
      rw [ha, mul_zero, zero_add] at e
      exact (mul_eq_zero.1 e.symm).resolve_left hv0.ne'
  have hsw : ∀ y : Pr m, dd A y = a → dd B y = b → 0 < a → SW A B y ∧ mt A B y = v :=
    fun y h1 h2 ha => by
      have hb : b < 0 := by nlinarith
      refine ⟨⟨h1 ▸ ha, h2 ▸ hb⟩, ?_⟩
      unfold mt; rw [h1, h2, div_eq_iff (by linarith)]; linarith
  rcases lt_or_gt_of_ne hab.1 with ha | ha
  · right
    have e1 : dd A (r, q) = -a := by simp only [a, dd]; ring
    have e2 : dd B (r, q) = -b := by simp only [b, dd]; ring
    have hb : 0 < b := by nlinarith
    refine ⟨⟨by linarith, by linarith⟩, ?_⟩
    unfold mt; rw [e1, e2, div_eq_iff (by linarith)]; linarith
  · exact Or.inl (hsw _ rfl rfl ha)

/-- A swap met at `v` is **alone at its point**: no other strand is there. -/
def Iso (A B : Fin (m + 1) → 𝕜 × 𝕜) (v : 𝕜) (e : Pr m) : Prop :=
  ∀ r, r ≠ e.1 → r ≠ e.2 → (pt A B r v).1 ≠ (pt A B e.1 v).1

/-- The other strand of a pair with `p`. -/
def oth (p : Fin (m + 1)) (e : Pr m) : Fin (m + 1) := if e.1 = p then e.2 else e.1

lemma mem_oth {p : Fin (m + 1)} {e : Pr m} (h : e.1 = p ∨ e.2 = p) :
    ∀ r, (r = e.1 ∨ r = e.2) ↔ (r = p ∨ r = oth p e) := by
  intro r; unfold oth
  rcases h with h | h
  · simp [h]
  · split_ifs with h' <;> simp [h, h', or_comm]

/-- Three distinct reals, sorted. -/
lemma sort3 {α : Type*} (x : α → 𝕜) {a b c : α} (h1 : x a ≠ x b) (h2 : x a ≠ x c)
    (h3 : x b ≠ x c) : ∃ u w' w, (∀ r, (r = u ∨ r = w' ∨ r = w) ↔ (r = a ∨ r = b ∨ r = c)) ∧
      x w' < x u ∧ x w < x w' := by
  rcases lt_or_gt_of_ne h1 with e1 | e1 <;> rcases lt_or_gt_of_ne h2 with e2 | e2 <;>
    rcases lt_or_gt_of_ne h3 with e3 | e3
  · exact ⟨c, b, a, fun r => by tauto, e3, e1⟩
  · exact ⟨b, c, a, fun r => by tauto, e3, e2⟩
  · exact absurd (e1.trans e3) (not_lt.2 e2.le)
  · exact ⟨b, a, c, fun r => by tauto, e1, e2⟩
  · exact ⟨c, a, b, fun r => by tauto, e2, e1⟩
  · exact absurd (e3.trans e1) (not_lt.2 e2.le)
  · exact ⟨a, c, b, fun r => by tauto, e2, e3⟩
  · exact ⟨a, b, c, fun r => by tauto, e1, e3⟩

/-- **The swaps met at one place.** -/
theorem classify (hv0 : 0 < v) (hv1 : v < 1) (p : Fin (m + 1))
    (hend : ∀ q r : Fin (m + 1), q ≠ r → dd A (q, r) ≠ 0 ∨ dd B (q, r) ≠ 0)
    (hfix : ∀ e f : Pr m, SW A B e → mt A B e = v → SW A B f → mt A B f = v →
      e.1 ≠ p → e.2 ≠ p → f.1 ≠ p → f.2 ≠ p → e = f) :
    (∀ g, ¬ (SW A B g ∧ mt A B g = v)) ∨
    (∃ e, (∀ g, SW A B g ∧ mt A B g = v ↔ g = e) ∧ Iso A B v e) ∨
    (∃ e f, e ≠ f ∧ (∀ g, SW A B g ∧ mt A B g = v ↔ g = e ∨ g = f) ∧ Iso A B v e ∧
      Iso A B v f ∧ (pt A B e.1 v).1 ≠ (pt A B f.1 v).1) ∨
    (∃ u w' w, u ≠ w' ∧ u ≠ w ∧ w' ≠ w ∧ (A w').1 < (A u).1 ∧ (A w).1 < (A w').1 ∧
      (∀ g, SW A B g ∧ mt A B g = v ↔ g = (u, w') ∨ g = (u, w) ∨ g = (w', w)) ∧
      ∀ r, r ≠ u → r ≠ w' → r ≠ w → (pt A B r v).1 ≠ (pt A B u v).1) := by
  set G : Pr m → Prop := fun g => SW A B g ∧ mt A B g = v with hGdef
  set pos : Fin (m + 1) → 𝕜 := fun r => (pt A B r v).1 with hpos
  have F1 : ∀ e, G e → pos e.1 = pos e.2 := fun e he => by
    have := pt_meet he.1; rw [he.2] at this; exact this
  have F2 : ∀ q r, q ≠ r → pos q = pos r → G (q, r) ∨ G (r, q) := fun q r hqr h =>
    meet_pair hv0 hv1 (hend q r hqr) h
  have F3 : ∀ e, G e → ¬ G e.swap := fun e he h => he.1.not_swap h.1
  -- two fixed pairs in `G` are the same pair
  have Fu : ∀ a b c d, (G (a, b) ∨ G (b, a)) → (G (c, d) ∨ G (d, c)) → a ≠ p → b ≠ p → c ≠ p →
      d ≠ p → (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
    intro a b c d h1 h2 ha hb hc hd
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · have := hfix _ _ h1.1 h1.2 h2.1 h2.2 ha hb hc hd; simp only [Prod.mk.injEq] at this
      exact Or.inl this
    · have := hfix _ _ h1.1 h1.2 h2.1 h2.2 ha hb hd hc; simp only [Prod.mk.injEq] at this
      exact Or.inr this
    · have := hfix _ _ h1.1 h1.2 h2.1 h2.2 hb ha hc hd; simp only [Prod.mk.injEq] at this
      exact Or.inr ⟨this.2, this.1⟩
    · have := hfix _ _ h1.1 h1.2 h2.1 h2.2 hb ha hd hc; simp only [Prod.mk.injEq] at this
      exact Or.inl ⟨this.2, this.1⟩
  have Fg : ∀ e f, G e → G f → e.1 ≠ p → e.2 ≠ p → f.1 ≠ p → f.2 ≠ p → e = f :=
    fun e f he hf => hfix e f he.1 he.2 hf.1 hf.2
  by_cases hP : ∃ e, G e ∧ (e.1 = p ∨ e.2 = p)
  swap
  · push_neg at hP
    by_cases hE : ∃ e, G e
    swap
    · push_neg at hE; exact Or.inl hE
    obtain ⟨e, he⟩ := hE
    refine Or.inr (Or.inl ⟨e, fun g => ⟨fun hg => Fg _ _ hg he (hP g hg).1 (hP g hg).2
      (hP e he).1 (hP e he).2, fun h => h ▸ he⟩, fun r hr1 hr2 hr => ?_⟩)
    rcases F2 r e.1 hr1 hr with h | h
    · exact hr1 (congrArg Prod.fst (Fg _ _ h he (hP _ h).1 (hP _ h).2 (hP e he).1 (hP e he).2))
    · exact hr2 (congrArg Prod.snd (Fg _ _ h he (hP _ h).1 (hP _ h).2 (hP e he).1 (hP e he).2))
  obtain ⟨e, he, hpe⟩ := hP
  -- the pairs with `p` in `G`
  have hsplit : ∀ g, G g → (g.1 = p ∨ g.2 = p) →
      ∃ r, r ≠ p ∧ (g = (p, r) ∨ g = (r, p)) ∧ pos r = pos p := by
    intro g hg hgp
    have h1 := F1 g hg
    rcases hgp with h | h
    · exact ⟨g.2, fun e' => hg.1.ne (h.trans e'.symm), Or.inl (Prod.ext h rfl), by rw [← h1, h]⟩
    · exact ⟨g.1, fun e' => hg.1.ne (e'.trans h.symm), Or.inr (Prod.ext rfl h), by rw [h1, h]⟩
  obtain ⟨q, hqp, heq, hPq⟩ := hsplit e he hpe
  have hU : ∀ g, G g → g = (p, q) ∨ g = (q, p) → g = e := by
    intro g hg hgq
    rcases heq with rfl | rfl <;> rcases hgq with rfl | rfl
    · rfl
    · exact absurd hg (F3 _ he)
    · exact absurd hg (F3 _ he)
    · rfl
  have hIso : Iso A B v e ↔ ∀ r, r ≠ p → r ≠ q → pos r ≠ pos p := by
    rcases heq with rfl | rfl
    · exact Iff.rfl
    · simp only [Iso]
      exact ⟨fun h r h1 h2 => by rw [← hPq]; exact h r h2 h1,
        fun h r h1 h2 => by change pos r ≠ pos q; rw [hPq]; exact h r h2 h1⟩
  have hPe : pos e.1 = pos p := by rcases heq with rfl | rfl <;> simp [hPq]
  by_cases hI : ∀ r, r ≠ p → r ≠ q → pos r ≠ pos p
  · -- `e` is alone at its point: the only pair with `p`
    have C1 : ∀ g, G g → (g.1 = p ∨ g.2 = p) → g = e := by
      intro g hg hgp
      obtain ⟨r, hrp, hgr, hrP⟩ := hsplit g hg hgp
      by_cases hrq : r = q
      · subst hrq; exact hU g hg hgr
      · exact absurd hrP (hI r hrp hrq)
    by_cases hf : ∃ f, G f ∧ f.1 ≠ p ∧ f.2 ≠ p
    swap
    · push_neg at hf
      refine Or.inr (Or.inl ⟨e, fun g => ⟨fun hg => ?_, fun h => h ▸ he⟩, hIso.2 hI⟩)
      by_cases hgp : g.1 = p ∨ g.2 = p
      · exact C1 g hg hgp
      · push_neg at hgp; exact absurd (hf g hg hgp.1) hgp.2
    obtain ⟨f, hf, hf1, hf2⟩ := hf
    have hfe : f ≠ e := by
      rintro rfl; rcases hpe with h | h
      · exact hf1 h
      · exact hf2 h
    -- the strands of `f` are not at the point of `e`
    have hfP : pos f.1 ≠ pos p := by
      intro h
      by_cases h1 : f.1 = q
      · refine hI f.2 hf2 (fun h2 => hf.1.ne (h1.trans h2.symm)) ?_
        rw [← F1 f hf, h]
      · exact hI f.1 hf1 h1 h
    refine Or.inr (Or.inr (Or.inl ⟨e, f, hfe.symm, fun g => ⟨fun hg => ?_, ?_⟩, hIso.2 hI,
      fun r hr1 hr2 hr => ?_, by change pos e.1 ≠ pos f.1; rw [hPe]; exact fun h => hfP h.symm⟩))
    · by_cases hgp : g.1 = p ∨ g.2 = p
      · exact Or.inl (C1 g hg hgp)
      · push_neg at hgp; exact Or.inr (Fg _ _ hg hf hgp.1 hgp.2 hf1 hf2)
    · rintro (rfl | rfl)
      · exact he
      · exact hf
    · -- nobody else at the point of `f`
      by_cases hrp : r = p
      · subst hrp; exact hfP hr.symm
      · rcases F2 r f.1 hr1 hr with h | h
        · exact hr1 (congrArg Prod.fst (Fg _ _ h hf hrp hf1 hf1 hf2))
        · exact hr2 (congrArg Prod.snd (Fg _ _ h hf hf1 hrp hf1 hf2))
  · -- a third strand `r` at the point of `e`
    push_neg at hI
    obtain ⟨r, hrp, hrq, hrP⟩ := hI
    have hqr : q ≠ r := Ne.symm hrq
    have Upr := F2 p r (Ne.symm hrp) hrP.symm
    have Uqr := F2 q r hqr (hPq.trans hrP.symm)
    have Upq := F2 p q (Ne.symm hqp) hPq.symm
    have hdA : ∀ a b, (G (a, b) ∨ G (b, a)) → (A a).1 ≠ (A b).1 := by
      rintro a b (h | h) e'
      · have := h.1.1; simp only [dd, e', sub_self, lt_irrefl] at this
      · have := h.1.1; simp only [dd, e', sub_self, lt_irrefl] at this
    obtain ⟨u, w', w, hT, h1, h2⟩ := sort3 (fun r => (A r).1) (hdA _ _ Upq) (hdA _ _ Upr)
      (hdA _ _ Uqr)
    beta_reduce at h1 h2
    have hT' : ∀ a, (a = u ∨ a = w' ∨ a = w) → pos a = pos p := by
      intro a ha
      rcases (hT a).1 ha with rfl | rfl | rfl
      · rfl
      · exact hPq
      · exact hrP
    -- a pair in `G` with both strands among the three
    have hor : ∀ a b, (a = u ∨ a = w' ∨ a = w) → (b = u ∨ b = w' ∨ b = w) → G (a, b) →
        (a, b) = (u, w') ∨ (a, b) = (u, w) ∨ (a, b) = (w', w) := by
      intro a b ha hb hab
      have hd := hab.1.1
      simp only [dd] at hd
      rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
        first
        | (exfalso; linarith)
        | simp
    -- every pair of the three is in `G`
    have hin : ∀ a b, (a = u ∨ a = w' ∨ a = w) → (b = u ∨ b = w' ∨ b = w) →
        (A b).1 < (A a).1 → G (a, b) := by
      intro a b ha hb hab
      have hne : a ≠ b := fun e' => by rw [e'] at hab; exact lt_irrefl _ hab
      rcases F2 a b hne ((hT' a ha).trans (hT' b hb).symm) with h | h
      · exact h
      · have := h.1.1; simp only [dd] at this; linarith
    have hp3 : p = u ∨ p = w' ∨ p = w := (hT p).2 (Or.inl rfl)
    have hq3 : q = u ∨ q = w' ∨ q = w := (hT q).2 (Or.inr (Or.inl rfl))
    have hr3 : r = u ∨ r = w' ∨ r = w := (hT r).2 (Or.inr (Or.inr rfl))
    -- a strand at the point of `e` is one of the three
    have hat : ∀ a, pos a = pos p → a = u ∨ a = w' ∨ a = w := by
      intro a ha
      by_contra hn
      have hap : a ≠ p := fun h => hn (h ▸ hp3)
      have haq : a ≠ q := fun h => hn (h ▸ hq3)
      have har : a ≠ r := fun h => hn (h ▸ hr3)
      have Uqa := F2 q a (Ne.symm haq) (hPq.trans ha.symm)
      rcases Fu q r q a Uqr Uqa hqp hrp hqp hap with h | h
      · exact har h.2.symm
      · exact haq h.1.symm
    refine Or.inr (Or.inr (Or.inr ⟨u, w', w, fun e' => by rw [e'] at h1; exact lt_irrefl _ h1, ?_, ?_, h1, h2,
      fun g => ⟨fun hg => ?_, ?_⟩, fun a h1' h2' h3' ha => ?_⟩))
    · exact fun e' => by rw [e'] at h1; linarith
    · exact fun e' => by rw [e'] at h2; exact lt_irrefl _ h2
    · -- a pair in `G` is among the three
      have hg1 := F1 g hg
      by_cases hgp : g.1 = p ∨ g.2 = p
      · obtain ⟨a, hap, hga, haP⟩ := hsplit g hg hgp
        have ha := hat a haP
        rcases hga with rfl | rfl
        · exact hor _ _ hp3 ha hg
        · exact hor _ _ ha hp3 hg
      · push_neg at hgp
        have := Fu q r g.1 g.2 Uqr (Or.inl hg) hqp hrp hgp.1 hgp.2
        have hg' : g = (g.1, g.2) := rfl
        rcases this with ⟨e1, e2⟩ | ⟨e1, e2⟩
        · rw [hg', ← e1, ← e2]; rw [hg', ← e1, ← e2] at hg; exact hor _ _ hq3 hr3 hg
        · rw [hg', ← e1, ← e2]; rw [hg', ← e1, ← e2] at hg; exact hor _ _ hr3 hq3 hg
    · rintro (rfl | rfl | rfl)
      · exact hin _ _ (Or.inl rfl) (Or.inr (Or.inl rfl)) h1
      · exact hin _ _ (Or.inl rfl) (Or.inr (Or.inr rfl)) (h2.trans h1)
      · exact hin _ _ (Or.inr (Or.inl rfl)) (Or.inr (Or.inr rfl)) h2
    · have := hat a (ha.trans (hT' u (Or.inl rfl)))
      rcases this with h | h | h
      · exact h1' h
      · exact h2' h
      · exact h3' h

/-- **A swap met further out has at least two fewer strands outside it.** -/
lemma rk_add_two {e f : Pr m} (he : SW A B e) (hf : SW A B f) (hm : mt A B e = mt A B f)
    (h : (pt A B e.1 (mt A B e)).1 < (pt A B f.1 (mt A B f)).1) : rkF A B f + 2 ≤ rkF A B e := by
  rw [← rk_meet he, ← rk_meet hf]
  unfold rk
  rw [← hm]
  rw [← hm] at h
  have h2 : (pt A B f.2 (mt A B e)).1 = (pt A B f.1 (mt A B e)).1 := by rw [hm]; exact (pt_meet hf).symm
  have hsub : insert f.1 (insert f.2 (univ.filter fun r =>
      (pt A B f.1 (mt A B e)).1 < (pt A B r (mt A B e)).1)) ⊆
      univ.filter fun r => (pt A B e.1 (mt A B e)).1 < (pt A B r (mt A B e)).1 := by
    intro r hr
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_univ, true_and] at hr ⊢
    rcases hr with rfl | rfl | hr
    · exact h
    · rw [h2]; exact h
    · exact h.trans hr
  have := card_le_card hsub
  rw [card_insert_of_notMem, card_insert_of_notMem] at this
  · exact this
  · simp [h2]
  · simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_univ, true_and, lt_irrefl,
      or_false]
    exact hf.ne

/-- **The sign of a swap is the sign of the height difference where it is met.** -/
lemma det_meet {x : Pr m} (h : SW A B x) :
    mt A B x * det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
      ((B x.1).1 - (B x.2).1, (B x.1).2 - (B x.2).2) =
      dd A x * ((pt A B x.1 (mt A B x)).2 - (pt A B x.2 (mt A B x)).2) := by
  have e := pt_meet h
  have e2 := pt_fst_sub (A := A) (B := B) x (mt A B x)
  rw [e, sub_self] at e2
  simp only [pt, dd, det2, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul] at e2 ⊢
  linear_combination ((A x.1).2 - (A x.2).2) * e2

lemma ov_eq {x : Pr m} (h : SW A B x) :
    ov A B x = decide (0 < (pt A B x.1 (mt A B x)).2 - (pt A B x.2 (mt A B x)).2) := by
  unfold ov
  have key := det_meet h
  have ht := (mt_mem h).1
  have ha := h.1
  congr 1
  apply propext
  constructor
  · intro hd
    have : 0 < dd A x * ((pt A B x.1 (mt A B x)).2 - (pt A B x.2 (mt A B x)).2) := by
      rw [← key]; exact mul_pos ht hd
    exact (pos_iff_pos_of_mul_pos this).1 ha
  · intro hd
    have : 0 < mt A B x * det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
        ((B x.1).1 - (B x.2).1, (B x.1).2 - (B x.2).2) := by rw [key]; exact mul_pos ha hd
    exact (pos_iff_pos_of_mul_pos this).1 ht

/-- With no two strands at one point, **a swap has nonzero height**. -/
lemma det_ne_of_col (hcol : ∀ t ∈ Set.Icc (0 : 𝕜) 1, ∀ q r, pt A B q t = pt A B r t → q = r)
    {x : Pr m} (h : SW A B x) :
    det2 ((A x.1).1 - (A x.2).1, (A x.1).2 - (A x.2).2)
      ((B x.1).1 - (B x.2).1, (B x.1).2 - (B x.2).2) ≠ 0 := by
  intro hd
  have key := det_meet h
  rw [hd, mul_zero] at key
  have h2 := (mul_eq_zero.1 key.symm).resolve_left h.1.ne'
  have hm := mt_mem h
  exact h.ne (hcol _ ⟨hm.1.le, hm.2.le⟩ _ _ (Prod.ext (pt_meet h) (by linarith)))

/-- **The three swaps of three strands have one `pq`.** -/
lemma pq_triple (u w' w : Fin (m + 1)) :
    pq A B (u, w') (u, w) = pq A B (u, w') (w', w) ∧
      pq A B (u, w) (w', w) = pq A B (u, w') (w', w) := by
  simp only [pq, dd]; constructor <;> ring

/-- The signs of three height differences are realisable: the outer one agrees with one of the
inner ones. -/
lemma decide_triple (a b c : 𝕜) :
    decide (0 < a - c) = decide (0 < a - b) ∨ decide (0 < a - c) = decide (0 < b - c) := by
  by_cases h1 : 0 < a - b <;> by_cases h2 : 0 < b - c <;> by_cases h3 : 0 < a - c <;>
    simp [h1, h2, h3] <;> linarith

end Sec

end QOU.MathlibExt.PL
