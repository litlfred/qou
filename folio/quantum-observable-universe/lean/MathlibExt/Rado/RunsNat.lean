/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Order.Basic
import Mathlib.Tactic.Linarith

/-!
# Runs of a two-coloured sequence

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the runs of a circle in a disc).

Positions `0, …, n` carry segments that are either in or out; the end positions are out. Vertex `t`
sits between segment `t - 1` and segment `t`; some vertices are breaks, and the colour can only
change at a break. Every in segment then lies in exactly one run: a block of in segments between
two breaks with no break inside.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

section

variable {n : ℕ} {inS br : ℕ → Prop}

/-- The colour is constant along a stretch with no break. -/
theorem runs_const (H : ∀ t, 1 ≤ t → t ≤ n → ¬ br t → (inS (t - 1) ↔ inS t)) {a c : ℕ}
    (hc : c ≤ n) (hno : ∀ t, a < t → t ≤ c → ¬ br t) :
    ∀ k, a + k ≤ c → (inS (a + k) ↔ inS a)
  | 0, _ => Iff.rfl
  | k + 1, hk => by
    have h1 := runs_const H hc hno k (by omega)
    have h2 := H (a + k + 1) (by omega) (by omega) (hno _ (by omega) (by omega))
    rw [show a + (k + 1) = a + k + 1 by omega, ← h2]
    simpa using h1

/-- **Runs.** Every in segment lies in a run, and each run ends at the next break. -/
theorem runs_nat (h0 : ¬ inS 0) (hn : ¬ inS n)
    (H : ∀ t, 1 ≤ t → t ≤ n → ¬ br t → (inS (t - 1) ↔ inS t)) :
    ∃ e : ℕ → ℕ,
      (∀ a, inS a → br a → a ≤ n →
        a < e a ∧ e a ≤ n ∧ br (e a) ∧ (∀ t, a ≤ t → t < e a → inS t) ∧
          ∀ t, a < t → t < e a → ¬ br t) ∧
      ∀ c, c ≤ n → inS c → ∃ a, 1 ≤ a ∧ a ≤ c ∧ c < e a ∧ inS a ∧ br a := by
  -- the next break after an in segment
  have hex : ∀ a, inS a → a ≤ n → ∃ b, (a < b ∧ br b) ∧ b ≤ n := by
    intro a ha han
    by_contra hne
    push_neg at hne
    have hno : ∀ t, a < t → t ≤ n → ¬ br t := fun t h1 h2 hb => absurd h2 (not_le.2 (hne t ⟨h1, hb⟩))
    have := runs_const H le_rfl hno (n - a) (by omega)
    rw [show a + (n - a) = n by omega] at this
    exact hn (this.2 ha)
  have hne : ∀ a, ∃ b, inS a → a ≤ n →
      a < b ∧ b ≤ n ∧ br b ∧ ∀ t, a < t → t < b → ¬ br t := by
    intro a
    by_cases h : inS a ∧ a ≤ n
    · obtain ⟨b, hb, hbn⟩ := hex a h.1 h.2
      obtain ⟨c, hc, hmin⟩ := WellFounded.has_min Nat.lt_wfRel.wf {b | a < b ∧ br b} ⟨b, hb⟩
      exact ⟨c, fun _ _ => ⟨hc.1, (not_lt.1 (hmin b hb)).trans hbn, hc.2,
        fun t h1 h2 hbt => hmin t ⟨h1, hbt⟩ h2⟩⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose e he using hne
  refine ⟨e, fun a ha hba han => ?_, fun c hc hic => ?_⟩
  · obtain ⟨h1, h2, h3, h4⟩ := he a ha han
    refine ⟨h1, h2, h3, fun t hat hte => ?_, h4⟩
    have := runs_const H (h2.trans' hte.le) (fun s hs1 hs2 => h4 s hs1 (by omega)) (t - a)
      (by omega)
    rw [show a + (t - a) = t by omega] at this
    exact this.2 ha
  · -- the last break at or before `c`
    have hc1 : 1 ≤ c := by
      rcases Nat.eq_zero_or_pos c with h | h
      · exact absurd (h ▸ hic) h0
      · exact h
    obtain ⟨a, ⟨hac, hP'⟩, hmax⟩ := Set.exists_max_image {t | t ≤ c ∧ (t = 0 ∨ br t)} id
      ((Set.finite_le_nat c).subset fun t ht => ht.1) ⟨0, Nat.zero_le c, Or.inl rfl⟩
    have hno : ∀ t, a < t → t ≤ c → ¬ br t := fun t h1 h2 hb =>
      absurd (hmax t ⟨h2, Or.inr hb⟩) (not_le.2 h1)
    have hconst := runs_const H hc hno (c - a) (by omega)
    rw [show a + (c - a) = c by omega] at hconst
    have hia : inS a := hconst.1 hic
    have ha1 : a ≠ 0 := by
      intro h0'
      exact h0 (h0' ▸ hia)
    have hP : 1 ≤ a ∧ br a := ⟨Nat.one_le_iff_ne_zero.2 ha1, hP'.resolve_left ha1⟩
    obtain ⟨h1, h2, h3, _⟩ := he a hia (hac.trans hc)
    refine ⟨a, hP.1, hac, ?_, hia, hP.2⟩
    by_contra hle
    exact hno (e a) h1 (by omega) h3

end

end MathlibExt.Rado
