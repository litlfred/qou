/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Conjugation
import BraidKnotOctonion.Topology.PL.GenBraid.BraidedLevel

set_option autoImplicit false

/-!
# The closure of a braid word, braided about the vertical axis

The closure of a word `w` of length `L` on `n` strands runs its strip along `0 ≤ x ≤ L` at
`y = -lvl q` and closes position `q` by a rectangle at level `lvl q`. Its rectangles turn
counterclockwise about the vertical axis through the origin. The strip pieces need not: a
half-slot from `(X, y₀)` to `(X + 1/2, y₁)` turns by `X (y₁ - y₀) - y₀ / 2`, which is negative
when `X` is large and the strand rises. Pushing every level out by `M = 2 L n` cures it: the
strip moves to `y = -(lvl q + M)` and the rectangles to level `lvl q + M`. The turn is then at
least `-L n + (1 + M) / 2 > 0`. The push is a straight-line family of level closures, so the
pushed closure is Δ-equivalent to the closure.

## What is a DEFINITION here

* `GeomBraid.pushM w` — the push `2 L n`.
* `GeomBraid.pushPos w`, `GeomBraid.pushLvl w` — the pushed strand positions and levels.

## What is a THEOREM here

* `GeomBraid.exists_braided_closureLink` — **the closure of every braid word is Δ-equivalent to a
  braided link**, whose directed edges are those of the pushed level closure.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure LevelClosure

variable {n : ℕ} (w : BraidWord n)

/-- The push: every level moves out by `2 L n`. -/
noncomputable def pushM : ℝ := 2 * w.length * n

/-- The pushed strand positions. -/
noncomputable def pushPos (p : Fin n) (j : Fin (2 * w.length + 1)) : ℝ × ℝ :=
  ((wordPos w p j.val).1 - pushM w, (wordPos w p j.val).2)

/-- The pushed levels. -/
noncomputable def pushLvl (p : Fin n) : ℝ := lvl p + pushM w

lemma pushM_nonneg : 0 ≤ pushM w := by unfold pushM; positivity

lemma lvl_le (q : Fin n) : lvl q ≤ n := by
  unfold lvl
  exact_mod_cast Nat.succ_le_of_lt q.isLt

lemma wordPos_fst_ge (p : Fin n) (j : ℕ) : -(n : ℝ) ≤ (wordPos w p j).1 := by
  unfold wordPos stripYZ
  generalize prefixPerm w (j / 2) p = q
  generalize (if h : j / 2 < w.length then crossingSwap (w.get ⟨j / 2, h⟩) q else q) = q1
  have h1 := lvl_le q
  have h2 := lvl_le q1
  split_ifs <;> simp only <;> linarith

lemma wordPos_fst_le' (p : Fin n) (j : ℕ) : (wordPos w p j).1 ≤ -1 :=
  stripYZ_fst_le w _ _ _ ⟨le_rfl, zero_lt_one⟩

/-- **Every half-slot of the pushed strip turns positively about the axis.** -/
lemma pushPos_turn (p : Fin n) (k : Fin (2 * w.length)) :
    0 < (geomBraid w).x k.castSucc * (pushPos w p k.succ).1 -
      (pushPos w p k.castSucc).1 * (geomBraid w).x k.succ := by
  show 0 < ((k.castSucc.val : ℝ) / 2) * ((wordPos w p k.succ.val).1 - pushM w) -
      ((wordPos w p k.castSucc.val).1 - pushM w) * ((k.succ.val : ℝ) / 2)
  have hk : (k.val : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast k.isLt
  simp only [Fin.coe_castSucc, Fin.val_succ, Nat.cast_add, Nat.cast_one]
  have a0 := wordPos_fst_ge w p k.val
  have a1 := wordPos_fst_ge w p (k.val + 1)
  have b0 := wordPos_fst_le' w p k.val
  have b1 := wordPos_fst_le' w p (k.val + 1)
  generalize (wordPos w p k.val).1 = y0 at *
  generalize (wordPos w p (k.val + 1)).1 = y1 at *
  have hk0 : (0 : ℝ) ≤ k.val := Nat.cast_nonneg _
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have e1 : -((k.val : ℝ) * n) ≤ (k.val : ℝ) * (y1 - y0) := by
    have : -(n : ℝ) ≤ y1 - y0 := by linarith
    nlinarith
  have e2 : (k.val : ℝ) * n ≤ 2 * w.length * n := by nlinarith
  unfold pushM
  nlinarith

/-- **The closure of every braid word is Δ-equivalent to a braided link**: the pushed level
closure, braided about the vertical axis through the origin. -/
theorem exists_braided_closureLink :
    ∃ A : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv (closureLink w) A ∧ A.IsBraided ∧
      A.dedges = edgeSet (lS (geomBraid w).x (pushPos w) (pushLvl w) fun _ => 0)
        (lT (geomBraid w).x (pushPos w) (pushLvl w) fun _ => 0) := by
  have hm : 0 ≤ (geomBraid w).x (Fin.last _) := by
    rw [← (geomBraid w).x_zero]; exact (geomBraid w).x_strictMono.monotone (Fin.zero_le _)
  have hlam : ∀ r, 0 < pushLvl w r := fun r => by
    unfold pushLvl; linarith [one_le_lvl r, pushM_nonneg w]
  have hbr : ∀ {A : PolygonalLink ℝ (Fin 3 → ℝ)},
      A.dedges = edgeSet (lS (geomBraid w).x (pushPos w) (pushLvl w) fun _ => 0)
        (lT (geomBraid w).x (pushPos w) (pushLvl w) fun _ => 0) → A.IsBraided := fun hA =>
    PolygonalLink.isBraided_of_edgeSet hA (turn_pos hm hlam (pushPos_turn w))
  have hL : (closureLink w).dedges =
      edgeSet (lS (geomBraid w).x (geomBraid w).pos lvl fun _ => 0)
        (lT (geomBraid w).x (geomBraid w).pos lvl fun _ => 0) := by
    rw [closureLink_eq_genClosure]; exact GenBraid.genClosure_dedges_level _ _
  rcases Nat.eq_zero_or_pos w.length with hL0 | hK
  · -- the empty word: nothing to push
    have h0 : pushM w = 0 := by simp [pushM, hL0]
    have hP : pushPos w = (geomBraid w).pos := by
      funext p j; simp [pushPos, h0, geomBraid]
    have hl : pushLvl w = lvl := by funext p; simp [pushLvl, h0]
    refine ⟨closureLink w, Relation.EqvGen.refl _, hbr ?_, ?_⟩ <;> rw [hP, hl, hL]
  · have hK' : 0 < 2 * w.length := by omega
    set M := pushM w
    have hmix : ∀ t, mixP t (geomBraid w).pos (pushPos w) =
        fun p j => (((geomBraid w).pos p j).1 - t * M, ((geomBraid w).pos p j).2) := by
      intro t; funext p j; ext <;> simp [mixP, pushPos, geomBraid, M] <;> ring
    have hD : ∀ t ∈ Icc (0 : ℝ) 1, Distinct (mixP t (geomBraid w).pos (pushPos w)) := by
      intro t _; rw [hmix]; exact distinct_shift (geomBraid_distinct w) _
    have hsep : ∀ t ∈ Icc (0 : ℝ) 1,
        ArcSep (mixF t lvl (pushLvl w)) (mixF t (fun _ => 0) fun _ => 0) := by
      intro t _ r r' h _
      apply lvl_injective
      simp only [mixF, pushLvl] at h
      linear_combination h
    have h0₀ := (geomBraid w).pos_zero
    have hl₀ := (geomBraid w).pos_last
    have h0₁ : ∀ p, pushPos w p 0 = (-pushLvl w p, 0) := fun p => by
      show (((geomBraid w).pos p 0).1 - pushM w, ((geomBraid w).pos p 0).2) = _
      rw [h0₀ p, pushLvl]; ext <;> simp; ring
    have hl₁ : ∀ p, pushPos w p (Fin.last _) = (-pushLvl w ((geomBraid w).perm p), 0) :=
      fun p => by
        show (((geomBraid w).pos p (Fin.last _)).1 - pushM w,
          ((geomBraid w).pos p (Fin.last _)).2) = _
        rw [hl₀ p, pushLvl]; ext <;> simp; ring
    have hy₁ : ∀ p j, (pushPos w p j).1 ≤ -1 := fun p j => by
      simp only [pushPos]; linarith [wordPos_fst_le' w p j.val, pushM_nonneg w]
    have hlv : ∀ r : Fin n, 0 < lvl r := fun r => by linarith [one_le_lvl r]
    obtain ⟨A, hA⟩ := (LevelClosure.edgeSystem hK' (geomBraid w).x_strictMono
      (geomBraid w).x_zero (geomBraid w).perm h0₁ hl₁ hy₁ hlam
      (by simpa using hsep 1 ⟨zero_le_one, le_rfl⟩)
      (by simpa using hD 1 ⟨zero_le_one, le_rfl⟩)).exists_link
    refine ⟨A, ?_, hbr hA, hA⟩
    exact LevelClosure.deltaEquiv_mix hK' (geomBraid w).x_strictMono (geomBraid w).x_zero
      (geomBraid w).perm h0₀ h0₁ hl₀ hl₁ (geomBraid w).pos_fst_le hy₁ hlv hlam hsep hD hL hA

end GeomBraid

end QOU.MathlibExt.PL
