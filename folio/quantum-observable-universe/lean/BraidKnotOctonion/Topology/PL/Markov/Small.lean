/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Cut
import BraidKnotOctonion.Topology.PL.Braided
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.UniformSpace.Compact
import Mathlib.Analysis.Convex.Topology

set_option autoImplicit false

/-!
# A Δ-move is a composite of small Δ-moves

Let a Δ-move of polygonal links in `ℝ³` replace `(a, b)` by `(a, x), (x, b)`, and let no edge have
turn zero about the vertical axis (no edge is coplanar with the axis). To prove that the two links
are related by an equivalence relation `R`, it is enough to know `R` for inserting a point on an
edge, and, near each point of the triangle, for the Δ-moves across small triangles
(`IsDelta.induction_small`). All links met on the way have edges of nonzero turn, and each of their
edges is an old edge other than `(a, b)` or lies in the triangle (`Inside`).

`IsDelta.induction_small_good` is the same for an isotopy step of closed braids: when the three
edges turn positively, every link on the way is a closed braid.

## The proof

Cut the longest side `[p, q]` of the triangle, from the opposite corner `r`, at
`y = (1 - s) p + s q`, `1/4 ≤ s ≤ 3/4`. With `S` the sum of the squares of the sides, each half has
`S' ≤ (7/8) S` (`sides_cut`), by the identity
`|r - y|² = (1 - s) |r - p|² + s |r - q|² - s (1 - s) |p - q|²`. The turn of `[r, y]` is affine in
`s` and not zero at the ends, so some `s ≤ 3/4` keeps it nonzero (`exists_turn_ratio`). After finitely
many cuts every triangle lies in one of the neighbourhoods, by Lebesgue's covering lemma.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

/-- The square of the Euclidean distance. -/
def sqd (a b : Fin 3 → ℝ) : ℝ := (a 0 - b 0) ^ 2 + (a 1 - b 1) ^ 2 + (a 2 - b 2) ^ 2

/-- The sum of the squares of the sides. -/
def sides (a b x : Fin 3 → ℝ) : ℝ := sqd a b + sqd b x + sqd a x

variable {a b x p q r : Fin 3 → ℝ}

lemma sqd_nonneg (a b : Fin 3 → ℝ) : 0 ≤ sqd a b := by unfold sqd; positivity

lemma sqd_comm (a b : Fin 3 → ℝ) : sqd a b = sqd b a := by unfold sqd; ring

lemma sides_rot (a b x : Fin 3 → ℝ) : sides b x a = sides a b x := by
  unfold sides; rw [sqd_comm x a, sqd_comm b a]; ring

lemma sides_swap (a b x : Fin 3 → ℝ) : sides a x b = sides a b x := by
  unfold sides; rw [sqd_comm x b]; ring

lemma sides_ba (a b x : Fin 3 → ℝ) : sides b a x = sides a b x := by
  unfold sides; rw [sqd_comm b a]; ring

lemma sides_rot' (a b x : Fin 3 → ℝ) : sides x a b = sides a b x := by
  rw [← sides_rot x a b]

lemma sides_nonneg (a b x : Fin 3 → ℝ) : 0 ≤ sides a b x :=
  add_nonneg (add_nonneg (sqd_nonneg _ _) (sqd_nonneg _ _)) (sqd_nonneg _ _)

/-- **Cutting the longest side** makes the triangle smaller. -/
lemma sides_cut {s : ℝ} (h0 : 1 / 4 ≤ s) (h1 : s ≤ 3 / 4) (h : sqd r p ≤ sqd p q)
    (h' : sqd r q ≤ sqd p q) : sides r p ((1 - s) • p + s • q) ≤ 7 / 8 * sides r p q ∧
      sides r ((1 - s) • p + s • q) q ≤ 7 / 8 * sides r p q := by
  have e1 : sqd r ((1 - s) • p + s • q) =
      (1 - s) * sqd r p + s * sqd r q - s * (1 - s) * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have e2 : sqd p ((1 - s) • p + s • q) = s ^ 2 * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have e3 : sqd ((1 - s) • p + s • q) q = (1 - s) ^ 2 * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have n1 := sqd_nonneg r p
  have n2 := sqd_nonneg r q
  have n3 := sqd_nonneg p q
  have q1 : 0 ≤ (s - 1 / 4) * (3 / 4 - s) := mul_nonneg (by linarith) (by linarith)
  unfold sides
  rw [e1, e2, e3]
  constructor
  · nlinarith [mul_nonneg q1 n3, mul_nonneg (show 0 ≤ 9 / 8 - s by linarith) (sub_nonneg.2 h),
      mul_nonneg (show 0 ≤ 7 / 8 - s by linarith) n2]
  · nlinarith [mul_nonneg q1 n3, mul_nonneg (show 0 ≤ 1 / 8 + s by linarith) (sub_nonneg.2 h'),
      mul_nonneg (show 0 ≤ s - 1 / 8 by linarith) n1]

lemma turn_lin (r p q : Fin 3 → ℝ) (s : ℝ) :
    turn r ((1 - s) • p + s • q) = (1 - s) * turn r p + s * turn r q := by
  simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma turn_self (p : Fin 3 → ℝ) : turn p p = 0 := by unfold turn; ring

/-- **A cut whose new side has nonzero turn.** -/
lemma exists_turn_ratio (h : turn r p ≠ 0) :
    ∃ s : ℝ, 1 / 4 ≤ s ∧ s ≤ 3 / 4 ∧ turn r ((1 - s) • p + s • q) ≠ 0 := by
  by_contra hc
  push_neg at hc
  have h1 := hc (1 / 4) le_rfl (by norm_num)
  have h2 := hc (3 / 4) (by norm_num) le_rfl
  rw [turn_lin] at h1 h2
  exact h (by linarith)

/-- **A triangle with short sides is small.** -/
lemma dist_lt_of_sides {η ε : ℝ} (hε : 0 < ε) (hη : η < ε ^ 2) (h : sides a b x ≤ η) :
    ∀ u ∈ ({a, b, x} : Set (Fin 3 → ℝ)), dist u a < ε := by
  have key : ∀ u : Fin 3 → ℝ, sqd a u ≤ η → dist u a < ε := by
    intro u hu
    rw [dist_pi_lt_iff hε]
    intro i
    rw [Real.dist_eq]
    refine abs_lt_of_sq_lt_sq ?_ hε.le
    have hi : (u i - a i) ^ 2 ≤ sqd a u := by
      unfold sqd
      fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
        nlinarith [sq_nonneg (a 0 - u 0), sq_nonneg (a 1 - u 1), sq_nonneg (a 2 - u 2)]
    linarith
  have n1 := sqd_nonneg a b
  have n2 := sqd_nonneg b x
  have n3 := sqd_nonneg a x
  unfold sides at h
  rintro u (rfl | rfl | rfl)
  · simpa using hε
  · exact key _ (by linarith)
  · exact key _ (by linarith)

/-- Every edge has nonzero turn, and is an edge of `N` or lies in `T`. -/
def Inside (N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (T : Set (Fin 3 → ℝ))
    (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∀ e ∈ L.dedges, turn e.1 e.2 ≠ 0 ∧ (e ∈ N ∨ e.1 ∈ T ∧ e.2 ∈ T)

variable {N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {T : Set (Fin 3 → ℝ)}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma Inside.step (h : Inside N T L) (hd : IsDelta L L' a b x) (ha : a ∈ T) (hb : b ∈ T)
    (hx : x ∈ T) (h1 : turn a x ≠ 0) (h2 : turn x b ≠ 0) : Inside N T L' := by
  intro e he
  rcases hd.cases he with h' | rfl | rfl
  · exact h e h'.1
  · exact ⟨h1, Or.inr ⟨ha, hx⟩⟩
  · exact ⟨h2, Or.inr ⟨hx, hb⟩⟩

lemma turn_ne_symm (h : turn a b ≠ 0) : turn b a ≠ 0 := by rw [turn_swap]; exact neg_ne_zero.2 h

/-- **A Δ-move is a composite of small ones.** -/
theorem PolygonalLink.IsDelta.induction_small {R : PolygonalLink ℝ (Fin 3 → ℝ) → PolygonalLink ℝ (Fin 3 → ℝ) → Prop}
    (hR : Equivalence R) (hT : Convex ℝ T) (hc : IsCompact T)
    (flat : ∀ L L' a b x, Inside N T L → Inside N T L' → a ∈ T → b ∈ T → x ∈ openSegment ℝ a b →
      IsDelta L L' a b x → R L L')
    (small : ∀ p ∈ T, ∃ U ∈ 𝓝 p, ∀ L L' a b x, Inside N T L → Inside N T L' →
      a ∈ T → b ∈ T → x ∈ T → a ∈ U → b ∈ U → x ∈ U → Frame a b x → IsDelta L L' a b x → R L L')
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : Inside N T L) (hL' : Inside N T L')
    (ha : a ∈ T) (hb : b ∈ T) (hx : x ∈ T) (hF : Frame a b x) (h : IsDelta L L' a b x) :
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
      Frame a b x → IsDelta L L' a b x → R L L' := by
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

/-- Every edge turns positively, and is an edge of `N` or lies in `T`. -/
def GoodInside (N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (T : Set (Fin 3 → ℝ))
    (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∀ e ∈ L.dedges, 0 < turn e.1 e.2 ∧ (e ∈ N ∨ e.1 ∈ T ∧ e.2 ∈ T)

lemma GoodInside.step (h : GoodInside N T L) (hd : IsDelta L L' a b x) (ha : a ∈ T) (hb : b ∈ T)
    (hx : x ∈ T) (h1 : 0 < turn a x) (h2 : 0 < turn x b) : GoodInside N T L' := by
  intro e he
  rcases hd.cases he with h' | rfl | rfl
  · exact h e h'.1
  · exact ⟨h1, Or.inr ⟨ha, hx⟩⟩
  · exact ⟨h2, Or.inr ⟨hx, hb⟩⟩

/-- **An isotopy step is a composite of small ones**: when all three edges turn positively, all links
on the way are closed braids. -/
theorem PolygonalLink.IsDelta.induction_small_good {R : PolygonalLink ℝ (Fin 3 → ℝ) → PolygonalLink ℝ (Fin 3 → ℝ) → Prop}
    (hR : Equivalence R) (hT : Convex ℝ T) (hc : IsCompact T)
    (flat : ∀ L L' a b x, GoodInside N T L → GoodInside N T L' → a ∈ T → b ∈ T → x ∈ openSegment ℝ a b →
      IsDelta L L' a b x → R L L')
    (small : ∀ p ∈ T, ∃ U ∈ 𝓝 p, ∀ L L' a b x, GoodInside N T L → GoodInside N T L' →
      a ∈ T → b ∈ T → x ∈ T → a ∈ U → b ∈ U → x ∈ U → Frame a b x → IsDelta L L' a b x → R L L')
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : GoodInside N T L) (hL' : GoodInside N T L')
    (ha : a ∈ T) (hb : b ∈ T) (hx : x ∈ T) (hF : Frame a b x) (h : IsDelta L L' a b x) :
    R L L' := by
  -- one neighbourhood contains every small triangle
  choose! U hU hsmall using small
  obtain ⟨V, hV, hVU⟩ := lebesgue_number_lemma_nhds' (K := T) hc (U := fun p _ => U p)
    (fun p hp => hU p hp)
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
  set η := ε ^ 2 / 2 with hη
  have hη0 : 0 < η := by positivity
  have main : ∀ k : ℕ, ∀ (a b x : Fin 3 → ℝ) (L L' : PolygonalLink ℝ (Fin 3 → ℝ)),
      sides a b x ≤ (8 / 7) ^ k * η → GoodInside N T L → GoodInside N T L' → a ∈ T → b ∈ T → x ∈ T →
      Frame a b x → IsDelta L L' a b x → R L L' := by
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
      have t1 : 0 < turn a b := (hL _ h.mem).1
      have t2 : 0 < turn a x := (hL' _ h.ac).1
      have t3 : 0 < turn x b := (hL' _ h.cb).1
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
        obtain ⟨s, h0, h1⟩ : ∃ s : ℝ, 1 / 4 ≤ s ∧ s ≤ 3 / 4 := ⟨1 / 2, by norm_num, by norm_num⟩
        have hs1 : 0 < turn a ((1 - s) • b + s • x) := by
          rw [turn_lin]; exact add_pos (mul_pos (by linarith) t1) (mul_pos (by linarith) t2)
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_a hF (s := s) (by linarith) (by linarith)
        have hy := hmem h0 h1 hb hx
        have t4 : 0 < turn ((1 - s) • b + s • x) b := by
          rw [turn_swap, hts, ← mul_neg, ← turn_swap]; exact mul_pos (by linarith) t3
        have t5 : 0 < turn x ((1 - s) • b + s • x) := by
          rw [turn_swap, hts', ← mul_neg, ← turn_swap]; exact mul_pos (by linarith) t3
        have iM := hL.step hM ha hb hy hs1 t4
        have iM' := iM.step hM' ha hy hx t2 t5
        have r1 := ih _ _ _ _ _ (small' c1) hL iM ha hb hy (hF.cut (by linarith)) hM
        have r2 := ih _ _ _ _ _ (small' c2) iM iM' ha hy hx (hF.cut' (by linarith)) hM'
        have r3 := flat _ _ _ _ _ hL' iM' hx hb (by rw [openSegment_symm]; exact hop b x h0 h1) hM''
        exact hR.trans (hR.trans r1 r2) (hR.symm r3)
      have main₂ : sqd b a ≤ sqd a x → sqd b x ≤ sqd a x → R L L' := by
        -- the side `[a, x]` is the longest
        intro m1 m2
        obtain ⟨s, h0, h1⟩ : ∃ s : ℝ, 1 / 4 ≤ s ∧ s ≤ 3 / 4 := ⟨1 / 2, by norm_num, by norm_num⟩
        have hs1 : 0 < turn ((1 - s) • a + s • x) b := by
          rw [turn_swap, turn_lin, neg_add, ← mul_neg, ← mul_neg, ← turn_swap, ← turn_swap]
          exact add_pos (mul_pos (by linarith) t1) (mul_pos (by linarith) t3)
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_b hF (s := s) (by linarith) (by linarith)
        have hy := hmem h0 h1 ha hx
        have t4 : 0 < turn a ((1 - s) • a + s • x) := by
          rw [hts]; exact mul_pos (by linarith) t2
        have t5 : 0 < turn ((1 - s) • a + s • x) x := by
          rw [hts']; exact mul_pos (by linarith) t2
        have iM := hL.step hM ha hb hy t4 hs1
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
        obtain ⟨s, h0, h1, hs1⟩ := exists_turn_ratio (r := x) (p := a) (q := b) (turn_ne_symm t2.ne')
        obtain ⟨c1, c2⟩ := sides_cut h0 h1 m1 m2
        have hy := hmem h0 h1 ha hb
        have t4 : 0 < turn a ((1 - s) • a + s • b) := by
          rw [hts]; exact mul_pos (by linarith) t1
        have t5 : 0 < turn ((1 - s) • a + s • b) b := by
          rw [hts']; exact mul_pos (by linarith) t1
        rcases lt_or_gt_of_ne hs1 with hs1 | hs1
        · have hs2 : 0 < turn ((1 - s) • a + s • b) x := by rw [turn_swap]; linarith
          obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_x' hF (s := s) (by linarith) (by linarith)
          have iM := hL.step hM ha hb hy t4 t5
          have iM' := iM.step hM' hy hb hx hs2 t3
          have r1 := flat _ _ _ _ _ hL iM ha hb (hop a b h0 h1) hM
          have r2 := ih _ _ _ _ _ (small' (by
            rw [sides_rot, ← sides_rot' a b x]; exact c2)) iM iM' hy hb hx
            (hF.cut_x₃ (by linarith)) hM'
          have r3 := ih _ _ _ _ _ (small' (by
            rw [sides_ba, ← sides_rot' a b x]; exact c1)) hL' iM' ha hx hy
            (hF.cut_x₄ (by linarith)) hM''
          exact hR.trans (hR.trans r1 r2) (hR.symm r3)
        · obtain ⟨M, M', hM, hM', hM''⟩ := h.cut_x hF (s := s) (by linarith) (by linarith)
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
