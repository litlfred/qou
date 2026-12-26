-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase
import BraidKnotOctonion.Topology.PL.Braiding.AngularRead
import BraidKnotOctonion.Topology.PL.GenBraid.PerturbedWord

set_option autoImplicit false

/-!
# The data of a bent closure

The angular closed braid `angVert (dirS B) (datS B)` at the end of the bending family of a
generic braid `B` has `K + 5` half-planes. On the strip half-planes `k ≤ K` its data are the strip
positions read affinely, `Y = 1 + (2 / m) y` with `m = len B`, and the height `z`. On the four
corner half-planes the data are `(ρ⁻¹, 0)`, where `ρ = lvl (σ p) + m / 2` is the radius of the
corner of the closing arc. So on the strip a larger `y` is a larger `Y`, nearer the axis. On the
corners the order is that of the levels of the arcs. No pair swaps from the last strip half-plane
to the first corner, between corners, or from the last corner back to the strip: the order is
the order of the arc levels throughout.

## What is a THEOREM here

* `Bridge.datS_strip`, `Bridge.datS_arc` — the data on the two kinds of half-plane.
* `Bridge.qq_one_lt_iff` — on the strip, `Y` is strictly increasing in `y`.
* `AngRead.not_swaps_of_key` — no pair swaps in a sector where the order on both half-planes is
  the reverse order of one key.
* `Bridge.BentWord.generic` — **the bent closure of a word is generic**: `Y` is injective on every
  half-plane; in the first half of each slot exactly the crossing pair swaps, and nowhere else
  does any pair swap.
* `Bridge.BentWord.word_eq` — **the bent closure of a word reads the word**: the letter of the
  first half of slot `s` is the `s`-th crossing, with its sign.

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect lvl one_le_lvl lvl_injective)

namespace AngRead

variable {m : ℕ} {M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D : Fin (m + 1) → ℕ → ℝ × ℝ}

/-- **No pair swaps in a sector where the order on both half-planes is the reverse of the order of
one key.** -/
lemma not_swaps_of_key (key : Fin (m + 1) → ℝ) {k : ℕ}
    (h0 : ∀ p q, (D q k).1 < (D p k).1 → key p < key q)
    (h1 : ∀ p q, (angDataNext M σ D q k).1 < (angDataNext M σ D p k).1 → key p < key q)
    (p q : Fin (m + 1)) : ¬ Swaps M σ D k p q := fun h =>
  lt_asymm (h0 p q h.1) (h1 q p h.2)

end AngRead

namespace Bridge

variable {n K : ℕ} {B : GenBraid n K}

lemma pt_one_zero (p : Fin n) {k : ℕ} (hk : k ≤ K) :
    B.pt p k 0 1 = (B.pos p ⟨k, by omega⟩).1 ∧ B.pt p k 0 2 = (B.pos p ⟨k, by omega⟩).2 := by
  rcases lt_or_eq_of_le hk with h | rfl
  · rw [B.pt_strip p h]
    simp [GenBraid.lerpYZ]
  · rw [B.pt_arc p (lt_irrefl _), Nat.sub_self]
    have := B.pos_last p
    simp only [Fin.last] at this
    simp [closureRect, this]

/-- **The data on a strip half-plane.** -/
lemma datS_strip (p : Fin n) {k : ℕ} (hk : k ≤ K) :
    datS B p k = (qq (len B) 1 (B.pos p ⟨k, by omega⟩).1, (B.pos p ⟨k, by omega⟩).2) := by
  unfold datS
  rw [if_pos hk, (pt_one_zero p hk).1, (pt_one_zero p hk).2]

/-- **The data on a corner half-plane.** -/
lemma datS_arc (p : Fin n) {k : ℕ} (hk : ¬ k ≤ K) :
    datS B p k = ((rho (len B) 1 (lvl (B.perm p)))⁻¹, 0) := by
  unfold datS; rw [if_neg hk]

/-- On the strip, `Y` is strictly increasing in `y`. -/
lemma qq_one_lt_iff {m : ℝ} (hm : 0 < m) {y y' : ℝ} : qq m 1 y < qq m 1 y' ↔ y < y' := by
  unfold qq lam
  have : 0 < 2 * 1 / m := by positivity
  constructor
  · intro h; by_contra h'; push_neg at h'; nlinarith
  · intro h; nlinarith

lemma qq_one_inj {m : ℝ} (hm : 0 < m) {y y' : ℝ} (h : qq m 1 y = qq m 1 y') : y = y' := by
  rcases lt_trichotomy y y' with e | e | e
  · exact absurd h ((qq_one_lt_iff hm).2 e).ne
  · exact e
  · exact absurd h ((qq_one_lt_iff hm).2 e).ne'

/-- On the corners, `Y` is strictly decreasing in the arc level. -/
lemma rho_inv_lt_iff {m : ℝ} (hm : 0 < m) {a a' : ℝ} (ha : 1 ≤ a) (ha' : 1 ≤ a') :
    (rho m 1 a)⁻¹ < (rho m 1 a')⁻¹ ↔ a' < a := by
  have h1 := rho_pos hm ⟨zero_le_one, le_rfl⟩ ha
  have h2 := rho_pos hm ⟨zero_le_one, le_rfl⟩ ha'
  rw [inv_lt_inv₀ h1 h2]
  unfold rho; constructor <;> intro h <;> linarith

end Bridge

/-! ## The bent closure of a word -/

namespace Bridge.BentWord

open GeomBraid QOU.BraidKnot QOU.Knot.BraidClosure

variable {m : ℕ} (w : BraidWord (m + 1)) {c : ℝ} (hc : 0 < c)

lemma qmem : (1 / 4 : ℝ) ∈ Icc (0 : ℝ) (1 / 4) := ⟨by norm_num, le_rfl⟩

/-- The perturbed generic braid of `w`. -/
noncomputable abbrev bB : GenBraid (m + 1) (2 * w.length + 1) := bentBraid w (1 / 4) qmem c hc

lemma len_bB : len (bB w hc) = c * (2 * w.length + 1 : ℕ) := rfl

lemma len_bB_pos : 0 < len (bB w hc) := by
  rw [len_bB]; have : (0 : ℝ) < (2 * w.length + 1 : ℕ) := by exact_mod_cast (by omega)
  exact mul_pos hc this

/-- The `y` of strand `p` on strip half-plane `j ≤ 2 L + 1`. -/
lemma pos_bB (p : Fin (m + 1)) (j : Fin (2 * w.length + 2)) :
    (bB w hc).pos p j = bentPos w (1 / 4) p (min j.val (2 * w.length)) := rfl

lemma y_even (p : Fin (m + 1)) (s : ℕ) :
    (bentPos w (1 / 4) p (2 * s)).1 = -lvl (prefixPerm w s p) := by
  rw [bentPos_two_mul, wordPos_two_mul]

lemma y_odd (p : Fin (m + 1)) (s : ℕ) :
    bentPos w (1 / 4) p (2 * s + 1) = pertYZ w (1 / 4) s (prefixPerm w s p) 1 0 := by
  have e1 : (2 * s + 1) / 2 = s := by omega
  have e2 : (2 * s + 1) % 2 = 1 := by omega
  unfold bentPos; rw [e1, e2]

/-- On the middle breakpoint of slot `s` the strands are at distinct `y`. -/
lemma y_odd_inj {s : ℕ} (hs : s < w.length) {q q' : Fin (m + 1)}
    (h : (pertYZ w (1 / 4) s q 1 0).1 = (pertYZ w (1 / 4) s q' 1 0).1) : q = q' := by
  set lo := loIdx (w.get ⟨s, hs⟩).gen
  set hi := hiIdx (w.get ⟨s, hs⟩).gen
  have cls : ∀ q : Fin (m + 1), q = lo ∨ q = hi ∨ (q ≠ lo ∧ q ≠ hi) := by
    intro q; by_cases a : q = lo <;> by_cases b : q = hi <;> tauto
  by_contra hqq
  rcases cls q with rfl | rfl | ⟨h1, h2⟩ <;> rcases cls q' with rfl | rfl | ⟨h1', h2'⟩
  all_goals first | exact hqq rfl | skip
  · rw [pertYZ_lo hs, pertYZ_hi hs] at h; simp only [one_ne_zero, if_false] at h; linarith
  · rw [pertYZ_lo hs, pertYZ_other hs _ _ _ h1' h2'] at h; simp only [one_ne_zero, if_false] at h
    rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · rw [pertYZ_hi hs, pertYZ_lo hs] at h; simp only [one_ne_zero, if_false] at h; linarith
  · rw [pertYZ_hi hs, pertYZ_other hs _ _ _ h1' h2'] at h; simp only [one_ne_zero, if_false] at h
    rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · rw [pertYZ_other hs _ _ _ h1 h2, pertYZ_lo hs] at h; simp only [one_ne_zero, if_false] at h
    rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · rw [pertYZ_other hs _ _ _ h1 h2, pertYZ_hi hs] at h; simp only [one_ne_zero, if_false] at h
    rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · rw [pertYZ_other hs _ _ _ h1 h2, pertYZ_other hs _ _ _ h1' h2'] at h
    exact hqq (lvl_injective (by simpa using h))

/-- **`Y` is injective on every half-plane of the bent closure.** -/
lemma inj (k : ℕ) (hk : k < 2 * w.length + 1 + 5) (p q : Fin (m + 1))
    (h : (datS (bB w hc) p k).1 = (datS (bB w hc) q k).1) : p = q := by
  have hm := len_bB_pos w hc
  by_cases hkK : k ≤ 2 * w.length + 1
  · rw [datS_strip p hkK, datS_strip q hkK] at h
    have h' := qq_one_inj hm h
    rw [pos_bB, pos_bB] at h'
    simp only at h'
    by_cases hk2 : k ≤ 2 * w.length
    · rw [min_eq_left hk2] at h'
      rcases Nat.even_or_odd' k with ⟨s, rfl | rfl⟩
      · rw [y_even w p, y_even w q] at h'
        exact (prefixPerm w s).injective (lvl_injective (by linarith))
      · rw [y_odd, y_odd] at h'
        exact (prefixPerm w s).injective (y_odd_inj w (by omega) h')
    · rw [min_eq_right (by omega), y_even w p, y_even w q] at h'
      exact (prefixPerm w _).injective (lvl_injective (by linarith))
  · rw [datS_arc p hkK, datS_arc q hkK] at h
    have h1 := one_le_lvl ((bB w hc).perm p)
    have h2 := one_le_lvl ((bB w hc).perm q)
    rcases lt_trichotomy (lvl ((bB w hc).perm p)) (lvl ((bB w hc).perm q)) with e | e | e
    · exact absurd h ((rho_inv_lt_iff hm h2 h1).2 e).ne'
    · exact (bB w hc).perm.injective (lvl_injective e)
    · exact absurd h ((rho_inv_lt_iff hm h1 h2).2 e).ne

/-- The `y` of strand `p` on strip half-plane `k`. -/
noncomputable def yS (k : ℕ) (p : Fin (m + 1)) : ℝ := (bentPos w (1 / 4) p (min k (2 * w.length))).1

lemma Y_strip (p : Fin (m + 1)) {k : ℕ} (hk : k ≤ 2 * w.length + 1) :
    (datS (bB w hc) p k).1 = qq (len (bB w hc)) 1 (yS w k p) := by
  rw [datS_strip p hk, pos_bB]; rfl

/-- **On a strip sector, a swap is a swap of `y`.** -/
lemma swaps_strip_iff {k : ℕ} (hk : k + 1 ≤ 2 * w.length + 1) (a b : Fin (m + 1)) :
    AngRead.Swaps (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) k a b ↔
      yS w k b < yS w k a ∧ yS w (k + 1) a < yS w (k + 1) b := by
  have hm := len_bB_pos w hc
  have hlt : k + 1 < 2 * w.length + 1 + 5 := by omega
  unfold AngRead.Swaps angDataNext
  rw [if_pos hlt, if_pos hlt, Y_strip w hc a (by omega), Y_strip w hc b (by omega),
    Y_strip w hc a hk, Y_strip w hc b hk, qq_one_lt_iff hm, qq_one_lt_iff hm]

lemma yS_even (p : Fin (m + 1)) {s : ℕ} (hs : s ≤ w.length) :
    yS w (2 * s) p = -lvl (prefixPerm w s p) := by
  unfold yS; rw [min_eq_left (by omega), y_even]

lemma yS_odd (p : Fin (m + 1)) {s : ℕ} (hs : s < w.length) :
    yS w (2 * s + 1) p = (pertYZ w (1 / 4) s (prefixPerm w s p) 1 0).1 := by
  unfold yS; rw [min_eq_left (by omega), y_odd]

section slot

variable {s : ℕ} (hs : s < w.length)

/-- The middle `y` of each strand position of slot `s`. -/
lemma mid_lo : (pertYZ w (1 / 4) s (loIdx (w.get ⟨s, hs⟩).gen) 1 0).1 =
    -((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - 3 / 4 := by
  rw [pertYZ_lo hs]; simp only [one_ne_zero, if_false]; ring

lemma mid_hi : (pertYZ w (1 / 4) s (hiIdx (w.get ⟨s, hs⟩).gen) 1 0).1 =
    -((w.get ⟨s, hs⟩).gen.val + 1 : ℝ) - 1 / 4 := by
  rw [pertYZ_hi hs]; simp only [one_ne_zero, if_false]; ring

lemma mid_other {q : Fin (m + 1)} (h1 : q ≠ loIdx (w.get ⟨s, hs⟩).gen)
    (h2 : q ≠ hiIdx (w.get ⟨s, hs⟩).gen) : (pertYZ w (1 / 4) s q 1 0).1 = -lvl q := by
  rw [pertYZ_other hs _ _ _ h1 h2]

/-- **In the first half of slot `s` exactly the strand at the lower position swaps outwards past the
strand at the upper one.** -/
lemma swaps_first_iff (a b : Fin (m + 1)) :
    AngRead.Swaps (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) (2 * s) a b ↔
      prefixPerm w s a = loIdx (w.get ⟨s, hs⟩).gen ∧
        prefixPerm w s b = hiIdx (w.get ⟨s, hs⟩).gen := by
  rw [swaps_strip_iff w hc (by omega), yS_even w a hs.le, yS_even w b hs.le, yS_odd w a hs,
    yS_odd w b hs]
  generalize prefixPerm w s a = qa
  generalize prefixPerm w s b = qb
  have hlo := lvl_lo hs
  have hhi := lvl_hi hs
  set lo := loIdx (w.get ⟨s, hs⟩).gen
  set hi := hiIdx (w.get ⟨s, hs⟩).gen
  have cls : ∀ q : Fin (m + 1), q = lo ∨ q = hi ∨ (q ≠ lo ∧ q ≠ hi) := by
    intro q; by_cases a : q = lo <;> by_cases b : q = hi <;> tauto
  have hne : lo ≠ hi := loIdx_ne_hiIdx _
  rcases cls qa with rfl | rfl | ⟨h1, h2⟩ <;> rcases cls qb with rfl | rfl | ⟨h1', h2'⟩
  · simp only [true_and]; constructor
    · rintro ⟨e, -⟩; exact absurd e (lt_irrefl _)
    · intro e; exact absurd e hne
  · simp only [true_and, iff_true]; rw [mid_lo, mid_hi]; constructor <;> linarith
  · simp only [true_and, h2', iff_false]; rw [mid_lo, mid_other w hs h1' h2']
    rintro ⟨e1, e2⟩; rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · simp only [hne.symm, false_and, iff_false]; rw [mid_hi, mid_lo]
    rintro ⟨e1, e2⟩; linarith
  · simp only [hne.symm, false_and, iff_false]
    rintro ⟨e, -⟩; exact lt_irrefl _ e
  · simp only [hne.symm, false_and, iff_false]; rw [mid_hi, mid_other w hs h1' h2']
    rintro ⟨e1, e2⟩; rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · simp only [h1, false_and, iff_false]; rw [mid_other w hs h1 h2, mid_lo]
    rintro ⟨e1, e2⟩; rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · simp only [h1, false_and, iff_false]; rw [mid_other w hs h1 h2, mid_hi]
    rintro ⟨e1, e2⟩; rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · simp only [h1, false_and, iff_false]; rw [mid_other w hs h1 h2, mid_other w hs h1' h2']
    rintro ⟨e1, e2⟩; linarith

include hs in
/-- **No pair swaps in the second half of slot `s`.** -/
lemma not_swaps_second (a b : Fin (m + 1)) :
    ¬ AngRead.Swaps (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) (2 * s + 1) a b := by
  rw [swaps_strip_iff w hc (by omega), yS_odd w a hs, yS_odd w b hs,
    show 2 * s + 1 + 1 = 2 * (s + 1) by ring, yS_even w a (by omega), yS_even w b (by omega),
    prefixPerm_succ w hs, prefixPerm_succ w hs]
  generalize prefixPerm w s a = qa
  generalize prefixPerm w s b = qb
  have hlo := lvl_lo hs
  have hhi := lvl_hi hs
  set lo := loIdx (w.get ⟨s, hs⟩).gen
  set hi := hiIdx (w.get ⟨s, hs⟩).gen
  have cls : ∀ q : Fin (m + 1), q = lo ∨ q = hi ∨ (q ≠ lo ∧ q ≠ hi) := by
    intro q; by_cases a : q = lo <;> by_cases b : q = hi <;> tauto
  have slo : crossingSwap (w.get ⟨s, hs⟩) lo = hi := by simp [crossingSwap, lo, hi]
  have shi : crossingSwap (w.get ⟨s, hs⟩) hi = lo := by simp [crossingSwap, lo, hi]
  have soth : ∀ q, q ≠ lo → q ≠ hi → crossingSwap (w.get ⟨s, hs⟩) q = q := fun q h1 h2 => by
    simp only [crossingSwap]; exact Equiv.swap_apply_of_ne_of_ne h1 h2
  rintro ⟨e1, e2⟩
  rcases cls qa with rfl | rfl | ⟨h1, h2⟩ <;> rcases cls qb with rfl | rfl | ⟨h1', h2'⟩
  all_goals first
    | exact lt_irrefl _ e1
    | skip
  · rw [mid_lo, mid_hi] at e1; linarith
  · rw [mid_lo, mid_other w hs h1' h2'] at e1; rw [slo, soth _ h1' h2'] at e2
    rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · rw [mid_hi, mid_lo] at e1; rw [shi, slo] at e2; linarith
  · rw [mid_hi, mid_other w hs h1' h2'] at e1; rw [shi, soth _ h1' h2'] at e2
    rcases lvl_far hs h1' h2' with hh | hh <;> linarith
  · rw [mid_other w hs h1 h2, mid_lo] at e1; rw [soth _ h1 h2, slo] at e2
    rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · rw [mid_other w hs h1 h2, mid_hi] at e1; rw [soth _ h1 h2, shi] at e2
    rcases lvl_far hs h1 h2 with hh | hh <;> linarith
  · rw [mid_other w hs h1 h2, mid_other w hs h1' h2'] at e1
    rw [soth _ h1 h2, soth _ h1' h2'] at e2; linarith

end slot

/-- **From the end of the strip on, the order is the reverse order of the arc levels.** -/
lemma ray_key {k : ℕ} (hk1 : 2 * w.length ≤ k) (p q : Fin (m + 1))
    (h : (datS (bB w hc) q k).1 < (datS (bB w hc) p k).1) :
    lvl (endPerm w p) < lvl (endPerm w q) := by
  have hm := len_bB_pos w hc
  by_cases hkK : k ≤ 2 * w.length + 1
  · rw [Y_strip w hc q hkK, Y_strip w hc p hkK, qq_one_lt_iff hm] at h
    unfold yS at h
    rw [min_eq_right hk1, y_even, y_even] at h
    exact neg_lt_neg_iff.1 h
  · rw [datS_arc p hkK, datS_arc q hkK] at h
    exact (rho_inv_lt_iff hm (one_le_lvl _) (one_le_lvl _)).1 h

/-- **No pair swaps in the sectors from the end of the strip on.** -/
lemma not_swaps_end {k : ℕ} (hk1 : 2 * w.length ≤ k) (hk2 : k < 2 * w.length + 1 + 5)
    (a b : Fin (m + 1)) :
    ¬ AngRead.Swaps (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) k a b := by
  refine AngRead.not_swaps_of_key (fun p => lvl (endPerm w p)) (fun p q h => ?_)
    (fun p q h => ?_) a b
  · exact ray_key w hc hk1 p q h
  · unfold angDataNext at h
    split_ifs at h with hlt
    · exact ray_key w hc (by omega) p q h
    · have hm := len_bB_pos w hc
      rw [Y_strip w hc _ (by omega), Y_strip w hc _ (by omega), qq_one_lt_iff hm] at h
      unfold yS at h
      rw [min_eq_left (by omega), show (0 : ℕ) = 2 * 0 from rfl, y_even, y_even] at h
      simpa [prefixPerm] using h

/-- **The bent closure of a word is generic.** -/
theorem generic : AngRead.Generic (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) where
  inj k hk p q h := inj w hc k hk p q h
  one k hk p q p' q' h h' := by
    by_cases hk2 : k < 2 * w.length
    · rcases Nat.even_or_odd' k with ⟨s, rfl | rfl⟩
      · have hs : s < w.length := by omega
        rw [swaps_first_iff w hc hs] at h h'
        exact ⟨(prefixPerm w s).injective (h.1.trans h'.1.symm),
          (prefixPerm w s).injective (h.2.trans h'.2.symm)⟩
      · exact absurd h (not_swaps_second w hc (by omega) p q)
    · exact absurd h (not_swaps_end w hc (by omega) hk p q)

/-- The number of strands whose position is below `i` is `i`. -/
lemma card_below (π : Equiv.Perm (Fin (m + 1))) (i : Fin (m + 1)) :
    (Finset.univ.filter fun q => π q < i).card = i.val := by
  have : (Finset.univ.filter fun q => π q < i) = (Finset.Iio i).map π.symm.toEmbedding := by
    ext q; simp
  rw [this, Finset.card_map, Fin.card_Iio]

section slot2

variable {s : ℕ} (hs : s < w.length)

/-- **The rank of the strand at the lower position of a crossing is that position.** -/
lemma rank_lo :
    AngRead.rank (datS (bB w hc)) (2 * s) ((prefixPerm w s).symm (loIdx (w.get ⟨s, hs⟩).gen)) =
      (w.get ⟨s, hs⟩).gen.val := by
  have hm := len_bB_pos w hc
  unfold AngRead.rank
  have e : (Finset.univ.filter fun q => (datS (bB w hc) ((prefixPerm w s).symm
      (loIdx (w.get ⟨s, hs⟩).gen)) (2 * s)).1 < (datS (bB w hc) q (2 * s)).1) =
      Finset.univ.filter fun q => prefixPerm w s q < loIdx (w.get ⟨s, hs⟩).gen := by
    ext q
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rw [Y_strip w hc _ (by omega), Y_strip w hc _ (by omega), qq_one_lt_iff hm,
      yS_even w _ hs.le, yS_even w _ hs.le, Equiv.apply_symm_apply, neg_lt_neg_iff, Fin.lt_def]
    unfold lvl
    constructor
    · intro h; exact_mod_cast (by linarith : ((prefixPerm w s q).val : ℝ) <
        (loIdx (w.get ⟨s, hs⟩).gen).val)
    · intro h; have : ((prefixPerm w s q).val : ℝ) < (loIdx (w.get ⟨s, hs⟩).gen).val := by
        exact_mod_cast h
      linarith
  rw [e, card_below]
  rfl

/-- **The sign of the crossing is read correctly**: the strand at the lower position passes over
exactly for `σ_i`. -/
lemma over_lo :
    AngRead.innerOver (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) (2 * s)
      ((prefixPerm w s).symm (loIdx (w.get ⟨s, hs⟩).gen))
      ((prefixPerm w s).symm (hiIdx (w.get ⟨s, hs⟩).gen)) = (w.get ⟨s, hs⟩).positive := by
  have hm := len_bB_pos w hc
  have h1 : 2 * s ≤ 2 * w.length + 1 := by omega
  have h2 : 2 * s + 1 ≤ 2 * w.length + 1 := by omega
  have hlt : 2 * s + 1 < 2 * w.length + 1 + 5 := by omega
  unfold AngRead.innerOver angDataNext
  rw [if_pos hlt, if_pos hlt, datS_strip _ h1, datS_strip _ h1, datS_strip _ h2, datS_strip _ h2,
    pos_bB, pos_bB, pos_bB, pos_bB]
  simp only
  rw [min_eq_left (by omega), min_eq_left (by omega), bentPos_two_mul, bentPos_two_mul,
    wordPos_two_mul, wordPos_two_mul, y_odd, y_odd]
  simp only [Equiv.apply_symm_apply]
  rw [pertYZ_lo hs, pertYZ_hi hs, lvl_lo hs, lvl_hi hs]
  simp only [one_ne_zero, if_false]
  unfold det2 qq lam sgn
  have hl : 0 < 2 * 1 / len (bB w hc) := by positivity
  cases (w.get ⟨s, hs⟩).positive
  · simp only [Bool.false_eq_true, if_false, decide_eq_false_iff_not, not_lt]; nlinarith
  · simp only [if_true, decide_eq_true_eq]; nlinarith

/-- **The letter of the first half of slot `s` is the crossing of the word.** -/
lemma letter_first :
    AngRead.letter (M := 2 * w.length + 1 + 5) (σ := endPerm w) (D := datS (bB w hc)) (2 * s) =
      some ((⟨(w.get ⟨s, hs⟩).gen.val, by have := (w.get ⟨s, hs⟩).gen.isLt; omega⟩ : Fin m),
        (w.get ⟨s, hs⟩).positive) := by
  have hsw := (swaps_first_iff w hc hs ((prefixPerm w s).symm (loIdx (w.get ⟨s, hs⟩).gen))
    ((prefixPerm w s).symm (hiIdx (w.get ⟨s, hs⟩).gen))).2 (by simp)
  rw [AngRead.letter_of_swaps (generic w hc) (by omega) hsw, over_lo w hc hs]
  congr 2
  exact Fin.ext (rank_lo w hc hs)

end slot2

/-- A crossing of a word on `m + 1` strands as a letter. -/
def toLetter (x : BraidCrossing (m + 1)) : Fin m × Bool :=
  (⟨x.gen.val, by have := x.gen.isLt; omega⟩, x.positive)

/-- Reading the even places of `range N`. -/
lemma filterMap_range_even {α : Type*} (l : List α) (N : ℕ) :
    (List.range N).filterMap (fun k => if k % 2 = 0 then l[k / 2]? else none) =
      l.take ((N + 1) / 2) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [List.range_succ, List.filterMap_append, ih]
    rcases Nat.mod_two_eq_zero_or_one N with h | h
    · have e : (N + 1 + 1) / 2 = (N + 1) / 2 + 1 := by omega
      have e' : (N + 1) / 2 = N / 2 := by omega
      rw [e, List.take_succ, e']
      simp only [List.filterMap_cons, List.filterMap_nil, h, if_true]
      cases l[N / 2]? <;> rfl
    · have e : (N + 1 + 1) / 2 = (N + 1) / 2 := by omega
      rw [e]; simp only [List.filterMap_cons, List.filterMap_nil, h, if_neg one_ne_zero, List.append_nil]

/-- **The bent closure of a word reads the word.** -/
theorem word_eq :
    AngRead.word (2 * w.length + 1 + 5) (endPerm w) (datS (bB w hc)) = w.map toLetter := by
  unfold AngRead.word
  have hf : ∀ k ∈ List.range (2 * w.length + 1 + 5),
      AngRead.letter (M := 2 * w.length + 1 + 5) (σ := endPerm w) (D := datS (bB w hc)) k =
        (fun k => if k % 2 = 0 then (w.map toLetter)[k / 2]? else none) k := by
    intro k hk
    rw [List.mem_range] at hk
    by_cases hk2 : k < 2 * w.length
    · rcases Nat.even_or_odd' k with ⟨s, rfl | rfl⟩
      · have hs : s < w.length := by omega
        rw [letter_first w hc hs]
        simp [hs, toLetter]
      · rw [AngRead.letter_of_not _ (not_swaps_second w hc (by omega))]
        simp
    · rw [AngRead.letter_of_not _ (not_swaps_end w hc (by omega) hk)]
      simp only
      split_ifs
      · symm; rw [List.getElem?_eq_none]; simp; omega
      · rfl
  rw [List.filterMap_congr hf, filterMap_range_even, List.take_of_length_le]
  simp; omega

end Bridge.BentWord

end QOU.MathlibExt.PL
