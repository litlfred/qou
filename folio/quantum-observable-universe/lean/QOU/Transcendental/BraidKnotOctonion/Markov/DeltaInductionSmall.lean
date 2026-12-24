/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Small
import Mathlib.Topology.UniformSpace.Compact

set_option autoImplicit false

/-!
# A Δ-move is a composite of small Δ-moves

The triangle is cut until every part lies in one of the given neighbourhoods; the longest side is cut
each time (`sides_cut`), and Lebesgue's covering lemma says when to stop.

Archimedean step: T3 PolygonalLink.IsDelta.induction_small

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {a b x : Fin 3 → ℝ} {N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {T : Set (Fin 3 → ℝ)}

/-- **A Δ-move is a composite of small ones.** -/
theorem PolygonalLink.IsDelta.induction_small {R : PolygonalLink ℝ (Fin 3 → ℝ) → PolygonalLink ℝ (Fin 3 → ℝ) → Prop}
    (hR : Equivalence R) (hT : Convex ℝ T) (hc : IsCompact T)
    (flat : ∀ L L' a b x, Inside N T L → Inside N T L' → a ∈ T → b ∈ T → x ∈ openSegment ℝ a b →
      IsDelta L L' a b x → R L L')
    (small : ∀ p ∈ T, ∃ U ∈ 𝓝 p, ∀ L L' a b x, Inside N T L → Inside N T L' →
      a ∈ T → b ∈ T → x ∈ T → a ∈ U → b ∈ U → x ∈ U → Frame ℝ a b x → IsDelta L L' a b x → R L L')
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : Inside N T L) (hL' : Inside N T L')
    (ha : a ∈ T) (hb : b ∈ T) (hx : x ∈ T) (hF : Frame ℝ a b x) (h : IsDelta L L' a b x) :
    R L L' := by
  -- one neighbourhood contains every small triangle
  choose! U hU hsmall using small
  obtain ⟨V, hV, hVU⟩ := lebesgue_number_lemma_nhds' (K := T) hc (U := fun p _ => U p)
    (fun p hp => hU p hp)
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
  set η := ε ^ 2 / 2 with hη
  have hη0 : 0 < η := by positivity
  have main : ∀ k : ℕ, ∀ (a b x : Fin 3 → ℝ) (L L' : PolygonalLink ℝ (Fin 3 → ℝ)),
      sides a b x ≤ (8 / 7) ^ k * η → Inside N T L → Inside N T L' → a ∈ T → b ∈ T → x ∈ T →
      Frame ℝ a b x → IsDelta L L' a b x → R L L' := by
    intro k
    induction k with
    | zero =>
      intro a b x L L' hs hL hL' ha hb hx hF h
      rw [pow_zero, one_mul] at hs
      have hd := dist_lt_of_sides hε (by rw [hη]; nlinarith [sq_pos_of_pos hε]) hs
      obtain ⟨p, hp⟩ := hVU a ha
      have hin : ∀ u ∈ ({a, b, x} : Set (Fin 3 → ℝ)), u ∈ U p.1 := fun u hu =>
        hp (hεV (by rw [dist_comm]; exact hd u hu))
      exact hsmall p.1 p.2 L L' a b x hL hL' ha hb hx (hin _ (by simp)) (hin _ (by simp))
        (hin _ (by simp)) hF h
    | succ k ih =>
      intro a b x L L' hs hL hL' ha hb hx hF h
      have t1 : turn a b ≠ 0 := (hL _ h.mem).1
      have t2 : turn a x ≠ 0 := (hL' _ h.ac).1
      have t3 : turn x b ≠ 0 := (hL' _ h.cb).1
      have small' : ∀ {S : ℝ}, S ≤ 7 / 8 * sides a b x → S ≤ (8 / 7) ^ k * η := fun {S} hS => by
        rw [pow_succ] at hs; nlinarith
      have hts : ∀ {s : ℝ} (u v : Fin 3 → ℝ), turn u ((1 - s) • u + s • v) = s * turn u v :=
        fun u v => by rw [turn_lin, turn_self]; ring
      have hts' : ∀ {s : ℝ} (u v : Fin 3 → ℝ), turn ((1 - s) • u + s • v) v = (1 - s) * turn u v :=
        fun {s} u v => by rw [turn_swap, turn_lin, turn_self, turn_swap v u]; ring
      have hmem : ∀ {s : ℝ} {u v : Fin 3 → ℝ}, 1 / 4 ≤ s → s ≤ 3 / 4 → u ∈ T → v ∈ T →
          (1 - s) • u + s • v ∈ T := fun h0 h1 hu hv =>
        hT hu hv (by linarith) (by linarith) (by ring)
      have hop : ∀ {s : ℝ} (u v : Fin 3 → ℝ), 1 / 4 ≤ s → s ≤ 3 / 4 →
          (1 - s) • u + s • v ∈ openSegment ℝ u v := fun u v h0 h1 =>
        mem_openSegment_of (by linarith) (by linarith) u v
      have main₁ : sqd a b ≤ sqd b x → sqd a x ≤ sqd b x → R L L' := by
        -- the side `[b, x]` is the longest
        intro m1 m2
        obtain ⟨s, h0, h1, hs1⟩ := exists_turn_ratio (r := a) (p := b) (q := x) t1
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_a hF (s := s) (by linarith) (by linarith)
        have hy := hmem h0 h1 hb hx
        have t4 : turn ((1 - s) • b + s • x) b ≠ 0 := turn_ne_symm (by
          rw [hts]; exact mul_ne_zero (by linarith) (turn_ne_symm t3))
        have t5 : turn x ((1 - s) • b + s • x) ≠ 0 := turn_ne_symm (by
          rw [hts']; exact mul_ne_zero (by linarith) (turn_ne_symm t3))
        have iM := hL.step hM ha hb hy hs1 t4
        have iM' := iM.step hM' ha hy hx t2 t5
        have r1 := ih _ _ _ _ _ (small' c1) hL iM ha hb hy (hF.cut (by linarith)) hM
        have r2 := ih _ _ _ _ _ (small' c2) iM iM' ha hy hx (hF.cut' (by linarith)) hM'
        have r3 := flat _ _ _ _ _ hL' iM' hx hb (by rw [openSegment_symm]; exact hop b x h0 h1) hM''
        exact hR.trans (hR.trans r1 r2) (hR.symm r3)
      have main₂ : sqd b a ≤ sqd a x → sqd b x ≤ sqd a x → R L L' := by
        -- the side `[a, x]` is the longest
        intro m1 m2
        obtain ⟨s, h0, h1, hs1⟩ := exists_turn_ratio (r := b) (p := a) (q := x) (turn_ne_symm t1)
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_b hF (s := s) (by linarith) (by linarith)
        have hy := hmem h0 h1 ha hx
        have t4 : turn a ((1 - s) • a + s • x) ≠ 0 := by
          rw [hts]; exact mul_ne_zero (by linarith) t2
        have t5 : turn ((1 - s) • a + s • x) x ≠ 0 := by
          rw [hts']; exact mul_ne_zero (by linarith) t2
        have iM := hL.step hM ha hb hy t4 (turn_ne_symm hs1)
        have iM' := iM.step hM' hy hb hx t5 t3
        have r1 := ih a b _ _ _ (small' (by rw [← sides_ba, ← sides_ba a b x]; exact c1)) hL iM ha hb hy
          (hF.cut_b₁ (by linarith)) hM
        have r2 := ih _ b x _ _ (small' (by rw [← sides_ba, ← sides_ba a b x]; exact c2)) iM iM' hy hb hx
          (hF.cut_b₂ (by linarith)) hM'
        have r3 := flat _ _ _ _ _ hL' iM' ha hx (hop a x h0 h1) hM''
        exact hR.trans (hR.trans r1 r2) (hR.symm r3)
      have main₃ : sqd x a ≤ sqd a b → sqd x b ≤ sqd a b → R L L' := by
        -- the side `[a, b]` is the longest
        intro m1 m2
        obtain ⟨s, h0, h1, hs1⟩ := exists_turn_ratio (r := x) (p := a) (q := b) (turn_ne_symm t2)
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_x hF (s := s) (by linarith) (by linarith)
        have hy := hmem h0 h1 ha hb
        have t4 : turn a ((1 - s) • a + s • b) ≠ 0 := by
          rw [hts]; exact mul_ne_zero (by linarith) t1
        have t5 : turn ((1 - s) • a + s • b) b ≠ 0 := by
          rw [hts']; exact mul_ne_zero (by linarith) t1
        have iM := hL.step hM ha hb hy t4 t5
        have iM' := iM.step hM' ha hy hx t2 hs1
        have r1 := flat _ _ _ _ _ hL iM ha hb (hop a b h0 h1) hM
        have r2 := ih _ _ _ _ _ (small' (by rw [← sides_rot', ← sides_rot' a b x]; exact c1)) iM iM' ha hy hx
          (hF.cut_x₁ (by linarith)) hM'
        have r3 := ih _ _ _ _ _ (small' (by rw [← sides_swap, ← sides_rot' a b x]; exact c2)) hL' iM' hx hb hy
          (hF.cut_x₂ (by linarith)) hM''
        exact hR.trans (hR.trans r1 r2) (hR.symm r3)
      have c1 := sqd_comm a b
      have c2 := sqd_comm b x
      have c3 := sqd_comm a x
      rcases le_total (sqd a b) (sqd b x) with h1 | h1
      · rcases le_total (sqd a x) (sqd b x) with h2 | h2
        · exact main₁ h1 h2
        · exact main₂ (by linarith) h2
      · rcases le_total (sqd a x) (sqd a b) with h2 | h2
        · exact main₃ (by linarith) (by linarith)
        · exact main₂ (by linarith) (by linarith)
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (sides a b x / η) (show (1 : ℝ) < 8 / 7 by norm_num)
  exact main k a b x L L' (by rw [div_lt_iff₀ hη0] at hk; exact hk.le) hL hL' ha hb hx hF h

end QOU.MathlibExt.PL
