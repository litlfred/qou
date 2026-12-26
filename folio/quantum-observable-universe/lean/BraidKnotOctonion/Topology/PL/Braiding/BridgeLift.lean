/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePeri

set_option autoImplicit false

/-!
# Directions that turn once, read on the perimeter

The directions `d 0, …, d (M - 1)` of an angular closed braid turn positively from each to the
next (`det2 (d k) (angDirNext M d k) > 0`) and their half-open sectors are disjoint
(`SectorsDisjoint`): they wind exactly once around the axis. On the perimeter of the `ℓ¹`
circle (`Bridge.peri`) this is a statement about numbers: the directions are positive multiples
`d k = λ k • peri (θ k)` at coordinates

  `θ 0 < θ 1 < … < θ (M - 1) < θ 0 + 4`,   consecutive gaps (and the closing gap) `< 2`.

Such a `θ` is a **lift** (`Bridge.IsLift`). The conditions are linear in `θ`, so a convex
combination of two lifts is a lift: this is how two direction families are joined.

## Why a lift turns once

Each gap is less than a half-turn, so consecutive directions turn positively
(`det2_peri_pos`). A sector `[θ k, θ k + g)` contains no other start `θ j`: the start lies at
least `g` and less than `4` further on, so either it is at most a half-turn on (then it is not
before the end of the sector) or more than a half-turn on (then it is behind the start). Two
overlapping sectors would put the start of one into the other (`cone_overlap`).

## Why directions that turn once have a lift

Read the coordinates `pcoord (d k) ∈ [0, 4)` and add `4` each time the coordinate does not
increase: the gaps are then the positive turns, each less than `2`. After `M` steps the lift is
back on the ray of `d 0`, so it went around `w ≥ 1` times. If `w ≥ 2` the point `θ 0 + 4` lies in
some sector `[θ j, θ (j + 1))` with `j ≠ 0`, so the ray of `d 0` lies in two sectors, against
`SectorsDisjoint`.

## What is a DEFINITION here

* `Bridge.IsLift M d λ θ` — `d k = λ k • peri (θ k)`, `θ` increasing by gaps `< 2`, once
  around.

## What is a THEOREM here

* `Bridge.IsLift.det_pos` — a lift turns positively.
* `Bridge.IsLift.sectorsDisjoint` — **a lift turns once: its sectors are disjoint.**
* `Bridge.exists_isLift` — **directions that turn positively and once around have a lift.**

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

/-- **A lift of the directions to the perimeter.** -/
structure IsLift (M : ℕ) (d : ℕ → ℝ × ℝ) (lam θ : ℕ → ℝ) : Prop where
  zero_le : 0 ≤ θ 0
  lt_four : θ 0 < 4
  pos : ∀ k, k < M → 0 < lam k
  eq : ∀ k, k < M → d k = lam k • peri (θ k)
  step : ∀ k, k + 1 < M → θ k < θ (k + 1) ∧ θ (k + 1) < θ k + 2
  close : θ (M - 1) < θ 0 + 4 ∧ θ 0 + 4 < θ (M - 1) + 2

lemma peri_add_four_mul {φ : ℝ} (h0 : 0 ≤ φ) (h4 : φ < 4) {m : ℕ} (hm : m ≤ 2) :
    peri (φ + 4 * m) = peri φ := by
  interval_cases m
  · simp
  · rw [Nat.cast_one, mul_one, peri_add_four (by linarith) (by linarith)]
  · rw [show φ + 4 * ((2 : ℕ) : ℝ) = (φ + 4) + 4 by push_cast; ring,
      peri_add_four (by linarith) (by linarith), peri_add_four (by linarith) (by linarith)]

section lift
variable {M : ℕ} {d : ℕ → ℝ × ℝ} {lam θ : ℕ → ℝ}

lemma IsLift.mono (h : IsLift M d lam θ) : ∀ j k, j < k → k < M → θ j < θ k := by
  intro j k hjk hk
  induction k with
  | zero => omega
  | succ k ih =>
    have hs := (h.step k hk).1
    rcases Nat.lt_succ_iff_lt_or_eq.1 hjk with h' | h'
    · exact (ih h' (by omega)).trans hs
    · rw [h']; exact hs

lemma IsLift.le (h : IsLift M d lam θ) {j k : ℕ} (hjk : j ≤ k) (hk : k < M) : θ j ≤ θ k := by
  rcases eq_or_lt_of_le hjk with e | e
  · rw [e]
  · exact (h.mono j k e hk).le

lemma IsLift.lt_top (h : IsLift M d lam θ) {k : ℕ} (hk : k < M) : θ k < θ 0 + 4 :=
  (h.le (show k ≤ M - 1 by omega) (by omega)).trans_lt h.close.1

/-- The coordinate of the next direction. -/
noncomputable def thNext (M : ℕ) (θ : ℕ → ℝ) (k : ℕ) : ℝ := if k + 1 < M then θ (k + 1) else θ 0 + 4

/-- The scale of the next direction. -/
noncomputable def lamNext (M : ℕ) (lam : ℕ → ℝ) (k : ℕ) : ℝ := if k + 1 < M then lam (k + 1) else lam 0

lemma IsLift.next (h : IsLift M d lam θ) {k : ℕ} (hk : k < M) :
    0 < lamNext M lam k ∧ angDirNext M d k = lamNext M lam k • peri (thNext M θ k) ∧
      θ k < thNext M θ k ∧ thNext M θ k < θ k + 2 ∧ thNext M θ k ≤ θ 0 + 4 := by
  unfold lamNext angDirNext thNext
  split_ifs with h1
  · exact ⟨h.pos _ h1, h.eq _ h1, (h.step k h1).1, (h.step k h1).2, (h.lt_top h1).le⟩
  · have hk' : k = M - 1 := by omega
    subst hk'
    refine ⟨h.pos 0 (by omega), ?_, h.close.1, h.close.2, le_rfl⟩
    rw [h.eq 0 (by omega), peri_add_four (by linarith [h.zero_le]) (by linarith [h.lt_four])]

/-- **A lift turns positively.** -/
theorem IsLift.det_pos (h : IsLift M d lam θ) : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k) := by
  intro k hk
  obtain ⟨hl, he, h1, h2, h3⟩ := h.next hk
  rw [he, h.eq k hk, det2_smul_left, det2_smul_right]
  have hθ0 := h.zero_le
  have ha : 0 ≤ θ k := hθ0.trans (h.le (Nat.zero_le k) hk)
  have := det2_peri_pos (a := θ k) (v := thNext M θ k - θ k) ha
    (by linarith [h.lt_top hk, h.lt_four]) (by linarith) (by linarith)
  rw [add_sub_cancel] at this
  exact mul_pos (h.pos k hk) (mul_pos hl this)

/-- No other start lies in a sector. -/
lemma IsLift.no_start (h : IsLift M d lam θ) {j k : ℕ} (hj : j < M) (hk : k < M) (hjk : j ≠ k) :
    ¬ (0 < det2 (d j) (angDirNext M d k) ∧ 0 ≤ det2 (d k) (d j)) := by
  rintro ⟨h1, h2⟩
  obtain ⟨hl, he, hn1, hn2, hn3⟩ := h.next hk
  have hθ0 := h.zero_le
  have h40 := h.lt_four
  have ha : 0 ≤ θ k := hθ0.trans (h.le (Nat.zero_le k) hk)
  have hak := h.lt_top hk
  have haj := h.lt_top hj
  have hj0 : 0 ≤ θ j := hθ0.trans (h.le (Nat.zero_le j) hj)
  have hk0 : θ 0 ≤ θ k := h.le (Nat.zero_le k) hk
  set a := θ k
  -- the start `θ j`, read from `a` within one turn
  obtain ⟨u, hu1, hu2, hpu⟩ : ∃ u, thNext M θ k - a ≤ u ∧ u < 4 ∧ peri (θ j) = peri (a + u) := by
    rcases lt_or_gt_of_ne (show θ j ≠ a from fun e => hjk (by
      rcases lt_trichotomy j k with c | c | c
      · exact absurd e (h.mono j k c hk).ne
      · exact c
      · exact absurd e (h.mono k j c hj).ne')) with c | c
    · refine ⟨θ j + 4 - a, ?_, by linarith, ?_⟩
      · have : θ 0 ≤ θ j := h.le (Nat.zero_le j) hj
        linarith
      · rw [show a + (θ j + 4 - a) = θ j + 4 by ring, peri_add_four (by linarith) (by linarith)]
    · refine ⟨θ j - a, ?_, by linarith, by rw [add_sub_cancel]⟩
      have hkj : k < j := by
        by_contra hc; push_neg at hc
        exact absurd (h.le hc hk) (not_le.2 c)
      simp only [thNext, if_pos (show k + 1 < M by omega)]
      linarith [h.le (show k + 1 ≤ j by omega) hj]
  rw [h.eq j hj, he, hpu, det2_smul_left, det2_smul_right] at h1
  rw [h.eq j hj, h.eq k hk, hpu, det2_smul_left, det2_smul_right] at h2
  have hlj := h.pos j hj
  have hlk := h.pos k hk
  rcases le_or_gt u 2 with hu | hu
  · -- `θ j` is at most a half-turn on: it is not before the end of the sector
    have := det2_peri_nonneg (a := thNext M θ k) (v := u - (thNext M θ k - a)) (by linarith)
      (by linarith) (by linarith) (by linarith)
    rw [show thNext M θ k + (u - (thNext M θ k - a)) = a + u by ring, det2_swap] at this
    nlinarith [mul_pos hlj hl]
  · -- more than a half-turn on: it is behind the start
    have := det2_peri_neg (a := a) (v := u) ha (by linarith) hu hu2
    nlinarith [mul_pos hlk hlj, mul_neg_of_pos_of_neg (mul_pos hlk hlj) this]

/-- **A lift turns once: its sectors are disjoint.** -/
theorem IsLift.sectorsDisjoint (h : IsLift M d lam θ) : SectorsDisjoint M d := by
  intro k k' hk hk' α β α' β' hα hβ hα' hβ' heq
  by_contra hne
  have hd := h.det_pos
  set x := α • d k + β • angDirNext M d k
  have hx : 0 < det2 x (angDirNext M d k) ∧ 0 ≤ det2 (d k) x :=
    (mem_cone_iff (hd k hk)).1 ⟨α, β, hα, hβ, rfl⟩
  have hx' : 0 < det2 x (angDirNext M d k') ∧ 0 ≤ det2 (d k') x :=
    (mem_cone_iff (hd k' hk')).1 ⟨α', β', hα', hβ', heq⟩
  rcases cone_overlap (hd k hk) (hd k' hk') hx hx' with c | c
  · exact h.no_start hk' hk (Ne.symm hne) c
  · exact h.no_start hk hk' hne c

end lift

/-! ## Directions that turn once have a lift -/

section existsLift
variable {M : ℕ} {d : ℕ → ℝ × ℝ}

/-- A positive turn between two perimeter coordinates is less than a half-turn. -/
lemma gap_lt_two {a b : ℝ} (ha0 : 0 ≤ a) (ha4 : a < 4) (hb0 : 0 ≤ b) (hb4 : b < 4)
    (h : 0 < det2 (peri a) (peri b)) :
    0 < (if a < b then b - a else b - a + 4) ∧ (if a < b then b - a else b - a + 4) < 2 := by
  have key : ∀ g, 0 < g → g ≤ 4 → peri (a + g) = peri b → g < 2 := by
    intro g hg0 hg4 hpb
    by_contra hc; push_neg at hc
    rw [← hpb] at h
    rcases eq_or_lt_of_le hg4 with e | e
    · subst e
      rw [peri_add_four (by linarith) (by linarith), det2_self] at h
      exact lt_irrefl _ h
    · have := det2_peri_nonneg (a := a + g) (v := 4 - g) (by linarith) (by linarith)
        (by linarith) (by linarith)
      rw [show a + g + (4 - g) = a + 4 by ring, peri_add_four (by linarith) (by linarith),
        det2_swap] at this
      linarith
  split_ifs with hab
  · exact ⟨by linarith, key _ (by linarith) (by linarith) (by rw [add_sub_cancel])⟩
  · push_neg at hab
    refine ⟨by linarith, key _ (by linarith) (by linarith) ?_⟩
    rw [show a + (b - a + 4) = b + 4 by ring, peri_add_four (by linarith) (by linarith)]

/-- The rays, with the first one again at `M`. -/
def ray (M : ℕ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ := if k < M then d k else d 0

/-- The number of turns completed before step `k`. -/
noncomputable def turns (M : ℕ) (d : ℕ → ℝ × ℝ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => turns M d k +
      if pcoord (ray M d k) < pcoord (ray M d (k + 1)) then 0 else 1

/-- The lifted coordinate. -/
noncomputable def liftTh (M : ℕ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ :=
  pcoord (ray M d k) + 4 * (turns M d k : ℝ)

/-- The scale. -/
noncomputable def liftLam (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ := |(d k).1| + |(d k).2|

lemma ray_ne_zero (hM : 0 < M) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) (k : ℕ) :
    ray M d k ≠ 0 := by
  have h0 : ∀ k, k < M → d k ≠ 0 := by
    intro k hk he
    have := hdet k hk
    rw [he] at this; simp [det2] at this
  unfold ray; split_ifs with h
  · exact h0 k h
  · exact h0 0 hM

lemma ray_succ (k : ℕ) : ray M d (k + 1) = angDirNext M d k := rfl

lemma liftTh_succ (k : ℕ) : liftTh M d (k + 1) = liftTh M d k +
    (if pcoord (ray M d k) < pcoord (ray M d (k + 1))
      then pcoord (ray M d (k + 1)) - pcoord (ray M d k)
      else pcoord (ray M d (k + 1)) - pcoord (ray M d k) + 4) := by
  unfold liftTh
  rw [turns]
  split_ifs <;> push_cast <;> ring

/-- **Directions that turn positively and once around have a lift.** -/
theorem exists_isLift (hM : 3 ≤ M) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (hsec : SectorsDisjoint M d) : IsLift M d (liftLam d) (liftTh M d) := by
  have hne := ray_ne_zero (by omega) hdet
  have hc : ∀ k, 0 ≤ pcoord (ray M d k) ∧ pcoord (ray M d k) < 4 ∧
      ray M d k = (|(ray M d k).1| + |(ray M d k).2|) • peri (pcoord (ray M d k)) :=
    fun k => eq_smul_peri_pcoord (hne k)
  -- the steps
  have hstep : ∀ k, k < M → liftTh M d k < liftTh M d (k + 1) ∧
      liftTh M d (k + 1) < liftTh M d k + 2 := by
    intro k hk
    have hd := hdet k hk
    have e1 : d k = ray M d k := by unfold ray; rw [if_pos hk]
    rw [e1, ← ray_succ, (hc k).2.2, (hc (k + 1)).2.2, det2_smul_left, det2_smul_right] at hd
    have hp : 0 < det2 (peri (pcoord (ray M d k))) (peri (pcoord (ray M d (k + 1)))) := by
      have h1 := l1_pos (hne k)
      have h2 := l1_pos (hne (k + 1))
      by_contra hn; push_neg at hn
      nlinarith [mul_pos h1 h2, mul_nonpos_of_nonneg_of_nonpos (mul_pos h1 h2).le hn]
    have := gap_lt_two (hc k).1 (hc k).2.1 (hc (k + 1)).1 (hc (k + 1)).2.1 hp
    rw [liftTh_succ]
    constructor <;> linarith [this.1, this.2]
  have hmono : ∀ j k, j < k → k ≤ M → liftTh M d j < liftTh M d k := by
    intro j k hjk hk
    induction k with
    | zero => omega
    | succ k ih =>
      have hs := (hstep k (by omega)).1
      rcases Nat.lt_succ_iff_lt_or_eq.1 hjk with h' | h'
      · exact (ih h' (by omega)).trans hs
      · rw [h']; exact hs
  have hθ0 : liftTh M d 0 = pcoord (ray M d 0) := by simp [liftTh, turns]
  have hrayM : ray M d M = ray M d 0 := by unfold ray; rw [if_neg (lt_irrefl M), if_pos (by omega)]
  have hθM : liftTh M d M = liftTh M d 0 + 4 * (turns M d M : ℝ) := by
    rw [hθ0]; unfold liftTh; rw [hrayM]
  -- one turn at least
  have hT1 : 1 ≤ turns M d M := by
    have := hmono 0 M (by omega) le_rfl
    rw [hθM] at this
    by_contra hc'; push_neg at hc'
    have : turns M d M = 0 := by omega
    rw [this] at *; simp at *; linarith
  -- not two turns
  have hT : turns M d M = 1 := by
    by_contra hT2
    have hT2' : 2 ≤ turns M d M := by omega
    have hT2r : (2 : ℝ) ≤ turns M d M := by exact_mod_cast hT2'
    set u := liftTh M d 0 + 4
    have hex : ∃ j, u < liftTh M d (j + 1) := ⟨M - 1, by
      rw [show M - 1 + 1 = M by omega, hθM]; simp only [u]; linarith⟩
    set j := Nat.find hex
    have hj1 : u < liftTh M d (j + 1) := Nat.find_spec hex
    have hjM : j + 1 ≤ M := by
      by_contra hc'; push_neg at hc'
      have := Nat.find_min' hex (show u < liftTh M d (M - 1 + 1) by
        rw [show M - 1 + 1 = M by omega, hθM]; simp only [u]; linarith)
      omega
    have hj0 : j ≠ 0 := by
      intro e
      have := (hstep 0 (by omega)).2
      rw [e] at hj1; simp only [u] at hj1; linarith
    have hju : liftTh M d j ≤ u := by
      have := Nat.find_min hex (show j - 1 < j by omega)
      push_neg at this
      rwa [show j - 1 + 1 = j by omega] at this
    -- the turns so far are few, so the coordinates are on the square
    have hc0 := hc 0
    have hsmall : ∀ k, liftTh M d k < 10 → peri (liftTh M d k) = peri (pcoord (ray M d k)) := by
      intro k hk
      have h0 := (hc k).1
      have h3 : (turns M d k : ℝ) < 3 := by unfold liftTh at hk; linarith
      have h3' : turns M d k < 3 := by exact_mod_cast h3
      have : turns M d k ≤ 2 := by omega
      exact peri_add_four_mul (hc k).1 (hc k).2.1 this
    have hstj := hstep j (by omega)
    have hpj : ray M d j = (|(ray M d j).1| + |(ray M d j).2|) • peri (liftTh M d j) := by
      rw [hsmall j (by simp only [u] at hju; linarith [hc0.2.1])]; exact (hc j).2.2
    have hpj1 : ray M d (j + 1) =
        (|(ray M d (j + 1)).1| + |(ray M d (j + 1)).2|) • peri (liftTh M d (j + 1)) := by
      rw [hsmall (j + 1) (by simp only [u] at hju; linarith [hc0.2.1])]; exact (hc (j + 1)).2.2
    have hp0 : ray M d 0 = (|(ray M d 0).1| + |(ray M d 0).2|) • peri u := by
      simp only [u]
      rw [hθ0, peri_add_four (by linarith [hc0.1]) (by linarith [hc0.2.1])]; exact hc0.2.2
    have hl0 := l1_pos (hne 0)
    have hlj := l1_pos (hne j)
    have hlj1 := l1_pos (hne (j + 1))
    have hθj0 : 0 ≤ liftTh M d j := by
      have := hmono 0 j (by omega) (by omega); rw [hθ0] at this; linarith [hc0.1]
    -- `d 0` lies in the sector of `j`
    have hdj : d j = ray M d j := by unfold ray; rw [if_pos (by omega)]
    have hd0 : d 0 = ray M d 0 := by unfold ray; rw [if_pos (by omega)]
    have hin : 0 < det2 (d 0) (angDirNext M d j) ∧ 0 ≤ det2 (d j) (d 0) := by
      rw [← ray_succ, hdj, hd0, hp0, hpj, hpj1]
      simp only [det2_smul_left, det2_smul_right]
      constructor
      · have := det2_peri_pos (a := u) (v := liftTh M d (j + 1) - u) (by linarith [hc0.1])
          (by linarith [hc0.2.1]) (by linarith) (by linarith)
        rw [add_sub_cancel] at this
        positivity
      · have := det2_peri_nonneg (a := liftTh M d j) (v := u - liftTh M d j) hθj0
          (by linarith [hc0.2.1]) (by linarith) (by linarith)
        rw [add_sub_cancel] at this
        positivity
    obtain ⟨α, β, hα, hβ, hx⟩ := (mem_cone_iff (hdet j (by omega))).2 hin
    have := hsec j 0 (by omega) (by omega) α β 1 0 hα hβ one_pos le_rfl
      (by rw [← hx, one_smul, zero_smul, add_zero])
    exact hj0 this
  have hθM' : liftTh M d M = liftTh M d 0 + 4 := by rw [hθM, hT]; norm_num
  have hc0 := hc 0
  refine ⟨by rw [hθ0]; exact hc0.1, by rw [hθ0]; exact hc0.2.1, fun k hk => l1_pos ?_,
    fun k hk => ?_, fun k hk => hstep k (by omega), ?_⟩
  · have := hne k; unfold ray at this; rwa [if_pos hk] at this
  · have hk' : liftTh M d k < 8 := by
      have := hmono k M hk le_rfl
      rw [hθM', hθ0] at this; linarith [hc0.2.1]
    have hr : d k = ray M d k := by unfold ray; rw [if_pos hk]
    have ht : turns M d k ≤ 2 := by
      have h0 := (hc k).1
      have : (turns M d k : ℝ) < 2 := by unfold liftTh at hk'; linarith
      have : turns M d k < 2 := by exact_mod_cast this
      omega
    unfold liftLam liftTh
    rw [peri_add_four_mul (hc k).1 (hc k).2.1 ht, hr]
    exact (hc k).2.2
  · have h1 := hstep (M - 1) (by omega)
    rw [show M - 1 + 1 = M by omega, hθM'] at h1
    exact ⟨h1.1, h1.2⟩

end existsLift

end Bridge

end QOU.MathlibExt.PL
