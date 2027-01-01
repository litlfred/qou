import CompactQuantumMetrics.OqSLCommutant
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Sign

/-!
# From one word without repeated letters to all words

`Closed P` says that the set `P` of words of length `M` in `n` letters contains `update d t a` as soon as it contains `d`, the
letter `a` is a neighbour of `d t`, and `P` contains all other words that come from `d` by changing one letter `d t` to `a`.

* `Closed.all`: a closed set that contains one word without repeated letters contains every word.

If a word has a repeated letter then some letter `m` is missing. Moving letters one step towards `m` either gives a word with
more different letters or brings the missing letter closer to the repeated one. Words without repeated letters are reached from
each other by exchanging neighbours.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function

/-! ### Words closed under changing one letter to a neighbour -/

section Words

variable {n M : ℕ}

/-- Two letters are neighbours. -/
def Adj (a b : Fin n) : Prop := (a : ℕ) + 1 = b ∨ (b : ℕ) + 1 = a

/-- A set of words closed under the operators that change one letter `b` to a neighbour `a`: if `d` is in
the set and all words but one in the image of `d` are, so is the last one. -/
def Closed (P : (Fin M → Fin n) → Prop) : Prop :=
  ∀ (d : Fin M → Fin n) (a : Fin n) (t : Fin M), Adj a (d t) → P d →
    (∀ s, s ≠ t → d s = d t → P (update d s a)) → P (update d t a)

/-- One step from `m` towards `r`. -/
theorem exists_step {r m : Fin n} (h : r ≠ m) : ∃ b : Fin n, Adj b m ∧ ((b : ℤ) - r).natAbs < ((m : ℤ) - r).natAbs := by
  have h0 : (r : ℕ) ≠ m := fun e => h (Fin.ext e)
  have h1 := r.2
  have h2 := m.2
  rcases lt_or_gt_of_ne h0 with h3 | h3
  · exact ⟨⟨m - 1, by omega⟩, by unfold Adj; simp only; omega, by simp only; omega⟩
  · exact ⟨⟨m + 1, by omega⟩, Or.inr rfl, by simp only; push_cast; omega⟩

variable {P : (Fin M → Fin n) → Prop}

/-- If a letter `m` is not in `d`, the letter at `t` can be changed from `m` to a neighbour. -/
theorem Closed.of_missing (hP : Closed P) {d : Fin M → Fin n} {m : Fin n} (hm : ∀ s, d s ≠ m) {t : Fin M} (ht : Adj (d t) m)
    (h : P (update d t m)) : P d := by
  have h1 := hP (update d t m) (d t) t (by simpa using ht) h fun s hs e => by
    rw [update_self, update_of_ne hs] at e; exact absurd e (hm s)
  simpa using h1

theorem Closed.swap (hP : Closed P) {d : Fin M → Fin n} (hd : Injective d) {a b : Fin n} (hab : Adj a b) (h : P d) :
    P (Equiv.swap a b ∘ d) := by
  have hne : a ≠ b := by rintro rfl; unfold Adj at hab; omega
  have hba : Adj b a := hab.symm
  by_cases ha : ∃ s, d s = a <;> by_cases hb : ∃ t, d t = b
  · obtain ⟨s, hs⟩ := ha
    obtain ⟨t, ht⟩ := hb
    have hst : s ≠ t := by rintro rfl; exact hne (hs.symm.trans ht)
    have h1 : P (update d t a) := hP d a t (ht ▸ hab) h fun r hr e => absurd (hd e) hr
    have h2 := hP (update d t a) b s (by rw [update_of_ne hst, hs]; exact hba) h1 fun r hr e => by
      rw [update_of_ne hst, hs] at e
      by_cases hrt : r = t
      · subst hrt; rw [update_idem, ← ht, update_eq_self]; exact h
      · rw [update_of_ne hrt] at e; exact absurd (hd (e.trans hs.symm)) hr
    convert h2 using 1
    funext r
    by_cases hr : r = s
    · subst hr; simp [hs]
    · by_cases hrt : r = t
      · subst hrt; simp [ht, hr]
      · rw [update_of_ne hr, update_of_ne hrt, comp_apply, Equiv.swap_apply_of_ne_of_ne]
        · exact fun e => hr (hd (e.trans hs.symm))
        · exact fun e => hrt (hd (e.trans ht.symm))
  · obtain ⟨s, hs⟩ := ha
    push Not at hb
    have h1 := hP d b s (hs ▸ hba) h fun r hr e => absurd (hd e) hr
    convert h1 using 1
    funext r
    by_cases hr : r = s
    · subst hr; simp [hs]
    · rw [update_of_ne hr, comp_apply, Equiv.swap_apply_of_ne_of_ne (fun e => hr (hd (e.trans hs.symm))) (hb r)]
  · obtain ⟨t, ht⟩ := hb
    push Not at ha
    have h1 := hP d a t (ht ▸ hab) h fun r hr e => absurd (hd e) hr
    convert h1 using 1
    funext r
    by_cases hr : r = t
    · subst hr; simp [ht]
    · rw [update_of_ne hr, comp_apply, Equiv.swap_apply_of_ne_of_ne (ha r) (fun e => hr (hd (e.trans ht.symm)))]
  · push Not at ha hb
    convert h using 1
    funext r
    rw [comp_apply, Equiv.swap_apply_of_ne_of_ne (ha r) (hb r)]

theorem Closed.perm {P : (Fin M → Fin (n + 1)) → Prop} (hP : Closed P) (σ : Equiv.Perm (Fin (n + 1))) :
    ∀ d : Fin M → Fin (n + 1), Injective d → P d → P (σ ∘ d) := by
  have h : σ ∈ Submonoid.closure (Set.range fun i : Fin n => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction h using Submonoid.closure_induction with
  | mem _ h =>
    obtain ⟨i, rfl⟩ := h
    exact fun d hd h => hP.swap hd (by unfold Adj; simp) h
  | one => exact fun d _ h => h
  | mul x y _ _ hx hy => exact fun d hd h => hx _ (y.injective.comp hd) (hy d hd h)

/-- All words without repeated letters are in a closed set that contains one of them. -/
theorem Closed.of_injective {P : (Fin M → Fin (n + 1)) → Prop} (hP : Closed P) {δ d : Fin M → Fin (n + 1)} (hδ : Injective δ)
    (hd : Injective d) (h : P δ) : P d := by
  obtain ⟨σ, hσ⟩ := Equiv.Perm.exists_extending_pair δ d hδ hd
  have : d = σ ∘ δ := funext fun i => (hσ i).symm
  rw [this]
  exact hP.perm σ δ hδ h

/-- **A closed set that contains a word without repeated letters contains every word.** -/
theorem Closed.all {P : (Fin M → Fin (n + 1)) → Prop} (hP : Closed P) {δ : Fin M → Fin (n + 1)} (hδ : Injective δ) (h : P δ) :
    ∀ d, P d := by
  have hM : M ≤ n + 1 := by simpa using Fintype.card_le_of_injective δ hδ
  have key : ∀ (u : ℕ) (d : Fin M → Fin (n + 1)), M - (univ.image d).card ≤ u → P d := by
    intro u
    induction u with
    | zero =>
      intro d hd
      have h1 : (univ.image d).card ≤ M := by simpa using Finset.card_image_le (s := univ) (f := d)
      have h2 : Set.InjOn d ((univ : Finset (Fin M)) : Set (Fin M)) := Finset.card_image_iff.1 (by
        simp only [card_univ, Fintype.card_fin]; omega)
      exact hP.of_injective hδ (fun a b hab => h2 (by simp) (by simp) hab) h
    | succ u ihu =>
      have inner : ∀ (D : ℕ) (d : Fin M → Fin (n + 1)), M - (univ.image d).card ≤ u + 1 → ∀ (s t : Fin M) (m : Fin (n + 1)),
          s ≠ t → d s = d t → (∀ r, d r ≠ m) → ((m : ℤ) - d s).natAbs ≤ D → P d := by
        intro D
        induction D with
        | zero => exact fun d _ s t m _ _ hm hD => absurd (Fin.ext (by omega)) (hm s)
        | succ D ihD =>
          intro d hd s t m hst he hm hD
          obtain ⟨b, hb, hlt⟩ := exists_step (hm s)
          by_cases hbd : ∃ r, d r = b
          · obtain ⟨r, hr⟩ := hbd
            refine hP.of_missing hm (t := r) (hr ▸ hb) ?_
            by_cases hrep : ∃ r', r' ≠ r ∧ d r' = b
            · obtain ⟨r', hr', hb'⟩ := hrep
              refine ihu _ ?_
              have h1 : insert m (univ.image d) ⊆ univ.image (update d r m) := by
                intro x hx
                rcases Finset.mem_insert.1 hx with rfl | hx
                · exact Finset.mem_image.2 ⟨r, mem_univ _, update_self ..⟩
                · obtain ⟨z, -, rfl⟩ := Finset.mem_image.1 hx
                  by_cases hz : z = r
                  · subst hz
                    exact Finset.mem_image.2 ⟨r', mem_univ _, by rw [update_of_ne hr', hb', hr]⟩
                  · exact Finset.mem_image.2 ⟨z, mem_univ _, update_of_ne hz ..⟩
              have h2 := Finset.card_le_card h1
              rw [Finset.card_insert_of_notMem (by simpa using hm)] at h2
              omega
            · push Not at hrep
              have hsr : s ≠ r := by
                rintro rfl
                exact hrep t hst.symm (he ▸ hr)
              have htr : t ≠ r := by
                rintro rfl
                exact hrep s hst (he.trans hr)
              have hbm : b ≠ m := fun e => hm r (hr.trans e)
              refine ihD _ ?_ s t b hst ?_ (fun z => ?_) ?_
              · have h1 : insert m ((univ.image d).erase b) ⊆ univ.image (update d r m) := by
                  intro x hx
                  rcases Finset.mem_insert.1 hx with rfl | hx
                  · exact Finset.mem_image.2 ⟨r, mem_univ _, update_self ..⟩
                  · obtain ⟨hxb, hx⟩ := Finset.mem_erase.1 hx
                    obtain ⟨z, -, rfl⟩ := Finset.mem_image.1 hx
                    exact Finset.mem_image.2 ⟨z, mem_univ _, update_of_ne (fun e => hxb (by rw [e, hr])) ..⟩
                have h2 := Finset.card_le_card h1
                have h3 : b ∈ univ.image d := Finset.mem_image.2 ⟨r, mem_univ _, hr⟩
                rw [Finset.card_insert_of_notMem (fun h => by
                  obtain ⟨z, -, hz⟩ := Finset.mem_image.1 (Finset.mem_erase.1 h).2
                  exact hm z hz), Finset.card_erase_of_mem h3] at h2
                have h4 := Finset.card_pos.2 ⟨b, h3⟩
                omega
              · rw [update_of_ne hsr, update_of_ne htr, he]
              · by_cases hz : z = r
                · subst hz; rw [update_self]; exact hbm.symm
                · rw [update_of_ne hz]; exact hrep z hz
              · rw [update_of_ne hsr]; omega
          · push Not at hbd
            exact ihD d hd s t b hst he hbd (by omega)
      intro d hd
      by_cases hinj : Injective d
      · exact hP.of_injective hδ hinj h
      · rw [Injective] at hinj
        push Not at hinj
        obtain ⟨s, t, he, hst⟩ := hinj
        have h1 : ∃ m, ∀ r, d r ≠ m := by
          by_contra hc
          push Not at hc
          have h2 := Finite.injective_iff_surjective_of_equiv (finCongr (le_antisymm hM (by
            simpa using Fintype.card_le_of_surjective d hc))) |>.2 hc
          exact hst (h2 he)
        obtain ⟨m, hm⟩ := h1
        exact inner _ d hd s t m hst he hm le_rfl
  exact fun d => key _ d le_rfl

end Words

end QOU.AlgebraicSubstrate.OqMat.WordTower
