-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.WordBridge

set_option autoImplicit false

/-!
# The word picture with each crossing moved off its breakpoint

In the word picture of a braid word (`GeomBraid.stripYZ`) the two strands of a crossing meet the
middle breakpoint of their slot at the same `y`, one above the other. Read from the axis, they are
then tied on that breakpoint. This file moves the middle breakpoint of a crossing strand on by
`ε` times its rise, so that the strands pass each other strictly inside the first half-slot.

On slot `s`, strand position `q` runs from `y₀ = -lvl q` to `y₁ = -lvl q'`, `q'` its position after
the crossing, with height factor `ζ = zeta w s q`:

* first half: `(y₀ + u (1 + 2 ε) / 2 (y₁ - y₀), u ζ)`;
* second half: `(y₀ + (1 + 2 ε) / 2 (y₁ - y₀) + u (1 - 2 ε) / 2 (y₁ - y₀), (1 - u) ζ)`.

At `ε = 0` this is `stripYZ`. The strands never meet for any `ε`: strands of equal height
on a piece are tied only at the start of a slot, where the picture is not moved.

The generic braid `bentBraid w ε c` has these strands, breakpoints `x j = c j`, and one more
piece at the end on which nothing moves.

## What is a DEFINITION here

* `GeomBraid.pertYZ w ε s q b u` — the moved half-slot pieces.
* `GeomBraid.bentPos w ε p j` — the strand positions at the breakpoints.
* `GeomBraid.bentBraid w ε hε c hc` — the generic braid.

## What is a THEOREM here

* `GeomBraid.pertYZ_injective` — distinct strands are at distinct `(y, z)`.
* `GeomBraid.bentBraid_distinct` — **the strands of `bentBraid` never meet.**
* `GeomBraid.bentPos_zero_eps` — at `ε = 0` the positions are those of the word picture.

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- **The moved half-slot pieces.** -/
noncomputable def pertYZ (ε : ℝ) (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) : ℝ × ℝ :=
  let y0 := -lvl q
  let y1 := -lvl (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q)
  if b = 0 then (y0 + u * ((1 + 2 * ε) / 2) * (y1 - y0), u * zeta w s q)
  else (y0 + (1 + 2 * ε) / 2 * (y1 - y0) + u * ((1 - 2 * ε) / 2) * (y1 - y0),
    (1 - u) * zeta w s q)

lemma pertYZ_zero_eps (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) :
    pertYZ w 0 s q b u = stripYZ w s q b u := by
  unfold pertYZ stripYZ; split_ifs <;> ext <;> simp <;> ring

lemma pertYZ_affine (ε : ℝ) (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) :
    pertYZ w ε s q b u = ((1 - u) * (pertYZ w ε s q b 0).1 + u * (pertYZ w ε s q b 1).1,
      (1 - u) * (pertYZ w ε s q b 0).2 + u * (pertYZ w ε s q b 1).2) := by
  unfold pertYZ; split_ifs <;> ext <;> simp <;> ring

lemma pertYZ_mix (t ε₀ ε₁ : ℝ) (s : ℕ) (q : Fin n) (b : ℕ) (u : ℝ) :
    pertYZ w ((1 - t) * ε₀ + t * ε₁) s q b u =
      ((1 - t) * (pertYZ w ε₀ s q b u).1 + t * (pertYZ w ε₁ s q b u).1,
        (1 - t) * (pertYZ w ε₀ s q b u).2 + t * (pertYZ w ε₁ s q b u).2) := by
  unfold pertYZ; split_ifs <;> ext <;> simp <;> ring

/-- The start of a slot is not moved. -/
lemma pertYZ_start (ε : ℝ) (s : ℕ) (q : Fin n) : pertYZ w ε s q 0 0 = stripYZ w s q 0 0 := by
  unfold pertYZ stripYZ; ext <;> simp

/-- The end of a slot is not moved. -/
lemma pertYZ_end (ε : ℝ) (s : ℕ) (q : Fin n) : pertYZ w ε s q 1 1 = stripYZ w s q 1 1 := by
  unfold pertYZ stripYZ; ext <;> simp; ring

/-- The two halves of a slot meet. -/
lemma pertYZ_mid (ε : ℝ) (s : ℕ) (q : Fin n) : pertYZ w ε s q 0 1 = pertYZ w ε s q 1 0 := by
  unfold pertYZ; ext <;> simp

/-- The moved picture stays at `y ≤ -1` at the breakpoints, for `ε ≤ 1 / 2`. -/
lemma pertYZ_fst_le {ε : ℝ} (hε : ε ∈ Icc (0 : ℝ) (1 / 4)) (s : ℕ) (q : Fin n) (b : ℕ) :
    (pertYZ w ε s q b 0).1 ≤ -1 := by
  unfold pertYZ
  generalize (if h : s < w.length then crossingSwap (w.get ⟨s, h⟩) q else q) = q1
  have h1 := one_le_lvl q
  have h2 := one_le_lvl q1
  obtain ⟨e0, e1⟩ := hε
  split_ifs
  · simp only; linarith
  · simp only
    nlinarith

section strip

variable {w} {s : ℕ} (hs : s < w.length)

lemma pertYZ_lo (ε : ℝ) (b : ℕ) (u : ℝ) :
    pertYZ w ε s (loIdx (w.get ⟨s, hs⟩).gen) b u =
      if b = 0 then (-((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - u * ((1 + 2 * ε) / 2), u * sgn hs)
      else (-((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - (1 + 2 * ε) / 2 - u * ((1 - 2 * ε) / 2),
        (1 - u) * sgn hs) := by
  have hz : zeta w s (loIdx (w.get ⟨s, hs⟩).gen) = sgn hs := by simp [zeta, hs, sgn]
  have hsw : crossingSwap (w.get ⟨s, hs⟩) (loIdx (w.get ⟨s, hs⟩).gen) =
      hiIdx (w.get ⟨s, hs⟩).gen := by simp [crossingSwap]
  unfold pertYZ
  simp only [hs, dite_true, hsw, hz, lvl_lo, lvl_hi]
  split_ifs <;> (ext <;> simp only <;> ring)

lemma pertYZ_hi (ε : ℝ) (b : ℕ) (u : ℝ) :
    pertYZ w ε s (hiIdx (w.get ⟨s, hs⟩).gen) b u =
      if b = 0 then (-((w.get ⟨s, hs⟩).gen.val + 2 : ℝ) + u * ((1 + 2 * ε) / 2), -(u * sgn hs))
      else (-((w.get ⟨s, hs⟩).gen.val + 2 : ℝ) + (1 + 2 * ε) / 2 + u * ((1 - 2 * ε) / 2),
        -((1 - u) * sgn hs)) := by
  have hne := loIdx_ne_hiIdx (w.get ⟨s, hs⟩).gen
  have hz : zeta w s (hiIdx (w.get ⟨s, hs⟩).gen) = -sgn hs := by
    simp only [zeta, hs, dite_true, if_neg (Ne.symm hne), if_true, sgn]; split_ifs <;> norm_num
  have hsw : crossingSwap (w.get ⟨s, hs⟩) (hiIdx (w.get ⟨s, hs⟩).gen) =
      loIdx (w.get ⟨s, hs⟩).gen := by simp [crossingSwap]
  unfold pertYZ
  simp only [hs, dite_true, hsw, hz, lvl_lo, lvl_hi]
  split_ifs <;> (ext <;> simp only <;> ring)

lemma pertYZ_other (ε : ℝ) (b : ℕ) (u : ℝ) {q : Fin n} (h1 : q ≠ loIdx (w.get ⟨s, hs⟩).gen)
    (h2 : q ≠ hiIdx (w.get ⟨s, hs⟩).gen) : pertYZ w ε s q b u = (-lvl q, 0) := by
  have hz : zeta w s q = 0 := by unfold zeta; rw [dif_pos hs, if_neg h1, if_neg h2]
  have hsw : crossingSwap (w.get ⟨s, hs⟩) q = q := by
    simp only [crossingSwap]; exact Equiv.swap_apply_of_ne_of_ne h1 h2
  unfold pertYZ
  simp only [hs, dite_true, hsw, hz]
  split_ifs <;> (ext <;> simp only <;> ring)

include hs in
/-- **Distinct strands are at distinct `(y, z)`**, for every `ε`: equal heights force the
start of the slot, or two strands that do not move. -/
theorem pertYZ_injective (ε : ℝ) {b : ℕ} (hb : b < 2) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    {q q' : Fin n} (h : pertYZ w ε s q b u = pertYZ w ε s q' b u) : q = q' := by
  obtain ⟨hu0, hu1⟩ := hu
  have hsq := sgn_sq hs
  set lo := loIdx (w.get ⟨s, hs⟩).gen with hlo
  set hi := hiIdx (w.get ⟨s, hs⟩).gen with hhi
  have hne : lo ≠ hi := loIdx_ne_hiIdx _
  have cls : ∀ q : Fin n, q = lo ∨ q = hi ∨ (q ≠ lo ∧ q ≠ hi) := by
    intro q; by_cases a : q = lo <;> by_cases b : q = hi <;> tauto
  -- a height `v * sgn` with `v` not zero is not zero
  have key : ∀ v : ℝ, v * sgn hs = 0 → v = 0 := fun v hv => by
    have h3 := congrArg (· * sgn hs) hv
    simp only [mul_assoc, hsq, zero_mul, mul_one] at h3
    exact h3
  by_contra hqq
  rcases cls q with rfl | rfl | ⟨h1, h2⟩ <;> rcases cls q' with rfl | rfl | ⟨h1', h2'⟩
  all_goals first | exact hqq rfl | skip
  · rw [pertYZ_lo hs, pertYZ_hi hs] at h
    interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    · have := key (2 * u) (by linarith); have : u = 0 := by linarith
      subst this; linarith
    · have := key (2 * (1 - u)) (by linarith); linarith
  · rw [pertYZ_lo hs, pertYZ_other hs ε b u h1' h2'] at h
    rcases lvl_far hs h1' h2' with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    all_goals first
      | (have := key u hz; subst this; linarith)
      | (have := key (1 - u) hz; linarith)
  · rw [pertYZ_hi hs, pertYZ_lo hs] at h
    interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    · have := key (2 * u) (by linarith); have : u = 0 := by linarith
      subst this; linarith
    · have := key (2 * (1 - u)) (by linarith); linarith
  · rw [pertYZ_hi hs, pertYZ_other hs ε b u h1' h2'] at h
    rcases lvl_far hs h1' h2' with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    all_goals first
      | (have := key u (by linarith); subst this; linarith)
      | (have := key (1 - u) (by linarith); linarith)
  · rw [pertYZ_other hs ε b u h1 h2, pertYZ_lo hs] at h
    rcases lvl_far hs h1 h2 with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    all_goals first
      | (have := key u hz.symm; subst this; linarith)
      | (have := key (1 - u) hz.symm; linarith)
  · rw [pertYZ_other hs ε b u h1 h2, pertYZ_hi hs] at h
    rcases lvl_far hs h1 h2 with hh | hh <;>
      interval_cases b <;> simp only [if_true, one_ne_zero, if_false, Prod.mk.injEq] at h <;>
      obtain ⟨hy, hz⟩ := h
    all_goals first
      | (have := key u (by linarith); subst this; linarith)
      | (have := key (1 - u) (by linarith); linarith)
  · rw [pertYZ_other hs ε b u h1 h2, pertYZ_other hs ε b u h1' h2'] at h
    exact hqq (lvl_injective (by simpa using h))

end strip

/-- **The strand positions at the breakpoints.** -/
noncomputable def bentPos (ε : ℝ) (p : Fin n) (j : ℕ) : ℝ × ℝ :=
  pertYZ w ε (j / 2) (prefixPerm w (j / 2) p) (j % 2) 0

lemma bentPos_zero_eps (p : Fin n) (j : ℕ) : bentPos w 0 p j = wordPos w p j := by
  unfold bentPos wordPos; rw [pertYZ_zero_eps]

lemma bentPos_two_mul (ε : ℝ) (p : Fin n) (s : ℕ) : bentPos w ε p (2 * s) = wordPos w p (2 * s) := by
  have e1 : 2 * s / 2 = s := by omega
  have e2 : 2 * s % 2 = 0 := by omega
  unfold bentPos wordPos; rw [e1, e2, pertYZ_start]

/-- The end of half-slot `k` is the next breakpoint. -/
lemma pertYZ_one_eq_bentPos (ε : ℝ) (p : Fin n) {k : ℕ} (hk : k < 2 * w.length) :
    pertYZ w ε (k / 2) (prefixPerm w (k / 2) p) (k % 2) 1 = bentPos w ε p (k + 1) := by
  rcases Nat.mod_two_eq_zero_or_one k with h | h
  · have e1 : (k + 1) / 2 = k / 2 := by omega
    have e2 : (k + 1) % 2 = 1 := by omega
    unfold bentPos; rw [h, e1, e2, pertYZ_mid]
  · have hst := stripYZ_one_eq_wordPos w p hk
    rw [h] at hst ⊢
    rw [pertYZ_end, hst]
    have e : k + 1 = 2 * ((k + 1) / 2) := by omega
    rw [e, bentPos_two_mul]

/-- **The perturbed generic braid**: breakpoints `x j = c j`, the moved strands, and one more
piece at the end on which nothing moves. -/
noncomputable def bentBraid (ε : ℝ) (hε : ε ∈ Icc (0 : ℝ) (1 / 4)) (c : ℝ) (hc : 0 < c) :
    GenBraid n (2 * w.length + 1) where
  x j := c * j.val
  x_strictMono := fun a b h => by
    have : (a.val : ℝ) < b.val := by exact_mod_cast h
    simp only; nlinarith
  x_zero := by simp
  pos p j := bentPos w ε p (min j.val (2 * w.length))
  perm := endPerm w
  pos_zero p := by
    have := wordPos_two_mul w p 0
    simp only [Fin.val_zero, Nat.zero_le, min_eq_left]
    rw [show (0 : ℕ) = 2 * 0 from rfl, bentPos_two_mul]
    simpa [prefixPerm] using this
  pos_last p := by
    have := wordPos_two_mul w p w.length
    simp only [Fin.val_last]
    rw [min_eq_right (by omega), bentPos_two_mul]
    simpa [endPerm] using this
  pos_fst_le p j := pertYZ_fst_le w hε _ _ _

lemma bentBraid_pos (ε : ℝ) (hε : ε ∈ Icc (0 : ℝ) (1 / 4)) (c : ℝ) (hc : 0 < c) (p : Fin n)
    (j : Fin (2 * w.length + 2)) :
    (bentBraid w ε hε c hc).pos p j = bentPos w ε p (min j.val (2 * w.length)) := rfl

/-- **The strands of `bentBraid` never meet.** -/
theorem bentBraid_distinct (ε : ℝ) (hε : ε ∈ Icc (0 : ℝ) (1 / 4)) (c : ℝ) (hc : 0 < c) :
    (bentBraid w ε hε c hc).Distinct := by
  refine GenBraid.distinct_of_Ico _ fun j u hu p p' h => ?_
  simp only [GenBraid.lerpYZ, bentBraid_pos, Fin.coe_castSucc, Fin.val_succ] at h
  by_cases hj : j.val < 2 * w.length
  · rw [min_eq_left hj.le, min_eq_left (by omega), ← pertYZ_one_eq_bentPos w ε p hj,
      ← pertYZ_one_eq_bentPos w ε p' hj] at h
    unfold bentPos at h
    rw [← pertYZ_affine, ← pertYZ_affine] at h
    have hs : j.val / 2 < w.length := by omega
    exact (prefixPerm w (j.val / 2)).injective
      (pertYZ_injective hs ε (Nat.mod_lt _ (by norm_num)) hu h)
  · have e1 : min j.val (2 * w.length) = 2 * w.length := by omega
    have e2 : min (j.val + 1) (2 * w.length) = 2 * w.length := by omega
    rw [e1, e2, bentPos_two_mul, bentPos_two_mul, wordPos_two_mul, wordPos_two_mul] at h
    simp only [Prod.mk.injEq] at h
    exact (prefixPerm w w.length).injective (lvl_injective (by linarith [h.1]))

end GeomBraid

end QOU.MathlibExt.PL
