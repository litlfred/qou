/-
R-TL, G-assoc (route (a)), layer L1: the matching of a balanced word.

Plan (see `computations/probes/mtower/rtl_gassoc_preregistration.md`):
* L1 (this file, so far): for a balanced word `w`, `partner w` is a fixed-point-free involution on
  `[0, w.length)` that swaps the two ends of every arc of `pairs w`.
* L2: the gluing walk of `TLDiagram.comp` terminates and its endpoint map is an involution.
* L3: the composite matching is non-crossing (planarity).
* L4: associativity — both bracketings equal the endpoint map / cycle count of the 4-layer gluing.

Builds on F16's general `pairsGo` lemmas (`RTL.Inj.pos_inv`, `bit_inv`, `fst_nodup`, `snd_nodup`,
`complete`). Sorry-free; standard axioms.
-/
import HeckeTemperleyLieb.RTL.Injective

namespace RTL

namespace Assoc

open Inj

/-- `find?` returns the unique element satisfying the predicate. -/
theorem find?_eq_of_unique {α : Type*} (P : α → Bool) :
    ∀ (l : List α) (x : α), x ∈ l → P x = true → (∀ y ∈ l, P y = true → y = x) → l.find? P = some x
  | [], _, hx, _, _ => by simp at hx
  | a :: l, x, hx, hPx, hu => by
    by_cases ha : P a = true
    · have hax := hu a (by simp) ha
      subst hax
      simp only [List.find?_cons, ha]
    · simp only [List.find?_cons, Bool.not_eq_true] at ha ⊢
      rw [ha]
      rcases List.mem_cons.mp hx with h | h
      · subst h; rw [ha] at hPx; exact absurd hPx (by simp)
      · exact find?_eq_of_unique P l x h hPx fun y hy hPy => hu y (by simp [hy]) hPy

/-- Soundness of the arcs of any word: first end < second end < length, with the bits `true`/`false`. -/
theorem wsound (w : List Bool) : ∀ e ∈ pairs w,
    e.1 < e.2 ∧ e.2 < w.length ∧ w.getD e.1 false = true ∧ w.getD e.2 false = false := by
  intro e he
  have h1 := pos_inv w 0 [] e he
  have h2 := bit_inv w w 0 [] (by simp) (by simp) e he
  refine ⟨?_, h2.2.2, h2.1, h2.2.1⟩
  rcases h1.2.2 with h | h
  · simp at h
  · exact h.2

theorem wfst (w : List Bool) : ((pairs w).map Prod.fst).Nodup := fst_nodup w 0 [] (by simp) (by simp)

theorem wsnd (w : List Bool) : ((pairs w).map Prod.snd).Nodup := snd_nodup w 0 []

/-- The unique arc of `w` touching position `p`. -/
theorem arc_unique (w : List Bool) {e e' : ℕ × ℕ} (he : e ∈ pairs w) (he' : e' ∈ pairs w)
    {p : ℕ} (hp : e.1 = p ∨ e.2 = p) (hp' : e'.1 = p ∨ e'.2 = p) : e' = e := by
  have s := wsound w e he
  have s' := wsound w e' he'
  rcases hp with h | h <;> rcases hp' with h' | h'
  · exact List.inj_on_of_nodup_map (wfst w) he' he (h'.trans h.symm)
  · exfalso; have := s.2.2.1; rw [h, ← h', s'.2.2.2] at this; simp at this
  · exfalso; have := s.2.2.2; rw [h, ← h', s'.2.2.1] at this; simp at this
  · exact List.inj_on_of_nodup_map (wsnd w) he' he (h'.trans h.symm)

theorem find_arc (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) {p : ℕ} (hp : e.1 = p ∨ e.2 = p) :
    (pairs w).find? (fun e => e.1 == p || e.2 == p) = some e := by
  refine find?_eq_of_unique _ _ e he (by rcases hp with h | h <;> simp [h]) fun y hy hPy => ?_
  exact arc_unique w he hy hp (by simpa using hPy)

/-- `partner` sends the first end of an arc to its second end. -/
theorem partner_fst (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) : partner w e.1 = e.2 := by
  unfold partner
  rw [find_arc w he (Or.inl rfl)]
  simp

/-- `partner` sends the second end of an arc to its first end. -/
theorem partner_snd (w : List Bool) {e : ℕ × ℕ} (he : e ∈ pairs w) : partner w e.2 = e.1 := by
  unfold partner
  rw [find_arc w he (Or.inr rfl)]
  have := (wsound w e he).1
  simp [Nat.ne_of_lt this]

/-- Every position of a balanced word is an end of some arc. -/
theorem covered (w : List Bool) (hb : balanced w = true) {p : ℕ} (hp : p < w.length) :
    ∃ e ∈ pairs w, e.1 = p ∨ e.2 = p := by
  have hb' : balGo ([] : List ℕ).length w = true := by simpa [balanced] using hb
  obtain ⟨_, h2, h3⟩ := complete w 0 [] hb'
  cases hbit : w.getD p false
  · obtain ⟨a, ha⟩ : ∃ a, (a, p) ∈ pairsGo w 0 [] [] := by simpa using h3 p hp hbit
    exact ⟨(a, p), ha, Or.inr rfl⟩
  · obtain ⟨b, hb⟩ : ∃ b, (p, b) ∈ pairsGo w 0 [] [] := by simpa using h2 p hp hbit
    exact ⟨(p, b), hb, Or.inl rfl⟩

/-- L1: on a balanced word, `partner` is a fixed-point-free involution of `[0, length)`. -/
theorem partner_invol (w : List Bool) (hb : balanced w = true) {p : ℕ} (hp : p < w.length) :
    partner w (partner w p) = p ∧ partner w p ≠ p ∧ partner w p < w.length := by
  obtain ⟨e, he, h⟩ := covered w hb hp
  have s := wsound w e he
  rcases h with rfl | rfl
  · rw [partner_fst w he, partner_snd w he]
    exact ⟨rfl, by omega, s.2.1⟩
  · rw [partner_snd w he, partner_fst w he]
    exact ⟨rfl, by omega, by omega⟩

/-! ### L1b: non-crossing -/

/-- Stack discipline: arcs produced by `pairsGo` never cross, given a strictly decreasing stack of
earlier positions. -/
theorem noncross_go : ∀ (w : List Bool) (i : ℕ) (st : List ℕ), st.Pairwise (· > ·) →
    (∀ s ∈ st, s < i) → ∀ e ∈ pairsGo w i st [], ∀ e' ∈ pairsGo w i st [],
      ¬(e.1 < e'.1 ∧ e'.1 < e.2 ∧ e.2 < e'.2)
  | [], _, _, _, _ => by simp [pairsGo]
  | true :: w, i, st, hs, hlt => by
      simp only [pairsGo]
      refine noncross_go w (i + 1) (i :: st) ?_ ?_
      · exact List.Pairwise.cons (fun a ha => hlt a ha) hs
      · intro a ha; rcases List.mem_cons.mp ha with h | h
        · omega
        · have := hlt a h; omega
  | false :: w, i, [], _, _ => by
      simp only [pairsGo]
      exact noncross_go w (i + 1) [] (by simp) (by simp)
  | false :: w, i, s :: st, hs, hlt => by
      simp only [pairsGo]
      rw [acc_split]
      have hs' := (List.pairwise_cons.mp hs)
      have ih := noncross_go w (i + 1) st hs'.2 (fun a ha => by
        have := hlt a (List.mem_cons_of_mem _ ha); omega)
      have hsi : s < i := hlt s (by simp)
      intro e he e' he'
      rcases List.mem_append.mp he with he | he <;> rcases List.mem_append.mp he' with he' | he'
      · exact ih e he e' he'
      · -- e old, e' = (s, i): e.2 > i, so e.2 < e'.2 = i is impossible
        simp at he'; subst he'
        have := (pos_inv w (i + 1) st e he).1
        omega
      · -- e = (s, i), e' old: s < e'.1 < i forces e'.1 ∈ st, below s
        simp at he; subst he
        rintro ⟨h1, h2, h3⟩
        rcases (pos_inv w (i + 1) st e' he').2.2 with h | h
        · have := hs'.1 _ h; omega
        · omega
      · simp at he he'; subst he; subst he'; omega

/-- L1b: the arcs of any word are non-crossing. -/
theorem noncross (w : List Bool) {e e' : ℕ × ℕ} (he : e ∈ pairs w) (he' : e' ∈ pairs w) :
    ¬(e.1 < e'.1 ∧ e'.1 < e.2 ∧ e.2 < e'.2) :=
  noncross_go w 0 [] (by simp) (by simp) e he e' he'

end Assoc

end RTL
