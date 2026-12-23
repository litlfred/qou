/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabWord
import BraidKnotOctonion.Topology.PL.GenBraid.LiftedClosure

set_option autoImplicit false

/-!
# Lifting the new strand of a stabilised braid

Let `w` be a braid word on `k + 1` strands and `W = inclW w ++ [σ_k^±]` its stabilisation on
`k + 2` strands. In the word picture of `W` the new strand `N` (start position `k + 1`, level
`a = k + 2`) runs at the lowest level `y = -a` until the last crossing, where it changes places
with the strand at position `k`, and the closing arc at level `a` encloses all the others in the
plane `z = 0`.

`stabBraid w b t`, `0 ≤ t ≤ 1`, moves the new strand and the closing arc at level `a` linearly to
height `t H`, `H = -3 sg` (to the side on which the new strand passes the crossing), and reshapes
the last crossing so that at `t = 1` the new strand and the strand that meets it are separated
by height on the first half of the last slab and by level on the second half. At `t = 0` it is
the word picture of `W`. No two strands meet at any `t` (`stabBraid_distinct`).

## What is a DEFINITION here

* `GenBraid.stabW w b` — the stabilised word `inclW w ++ [lastC b]`.
* `GenBraid.stabFin w b p j` — the position at `t = 1`.
* `GenBraid.stabBraid w b t` — the family, a `GenBraidZ (k + 2) (2 * (w.length + 1))`.

## What is a THEOREM here

* `GenBraid.wordPos_stabW_le`, `GenBraid.wordPos_stabW_tail` — the word picture of `W`.
* `GenBraid.stabBraid_distinct` — **no two strands meet at any `t ∈ [0, 1]`.**
* `GenBraid.stabBraid_zero` — at `t = 0` the family is the word picture of `W`.
* `GenBraidZ.ext`, `GenBraidZ.genClosure_congr` — a lifted braid is determined by its data.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GenBraidZ

variable {n K : ℕ}

theorem ext {B B' : GenBraidZ n K} (hx : B.x = B'.x) (hpos : B.pos = B'.pos)
    (hperm : B.perm = B'.perm) (hζ : B.ζ = B'.ζ) : B = B' := by
  cases B; cases B'; simp only at hx hpos hperm hζ; subst hx hpos hperm hζ; rfl

lemma genClosure_congr {B B' : GenBraidZ n K} (h : B = B') (hB : B.Distinct) (hB' : B'.Distinct) :
    B.genClosure hB = B'.genClosure hB' := by
  subst h; rfl

end GenBraidZ

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

/-- The stabilised word `inclW w ++ [σ_k^±]`. -/
def stabW : BraidWord (k + 2) := inclW w ++ [lastC b]

@[simp] lemma stabW_length : (stabW w b).length = w.length + 1 := by simp [stabW]

/-- The new strand. -/
abbrev nN : Fin (k + 2) := Fin.last (k + 1)

/-- The position the new strand changes places with. -/
abbrev nLo : Fin (k + 2) := Fin.castSucc (Fin.last k)

lemma loIdx_lastC : loIdx (lastC (k := k) b).gen = nLo := Fin.ext rfl
lemma hiIdx_lastC : hiIdx (lastC (k := k) b).gen = nN := Fin.ext rfl

lemma lvl_nN : lvl (nN (k := k)) = (k : ℝ) + 2 := by simp [lvl]; ring
lemma lvl_nLo : lvl (nLo (k := k)) = (k : ℝ) + 1 := by simp [lvl]

lemma nLo_ne_nN : (nLo (k := k)) ≠ nN := (Fin.castSucc_lt_last _).ne

lemma swap_lastC : crossingSwap (lastC (k := k) b) = Equiv.swap nLo nN := by
  unfold crossingSwap; rw [loIdx_lastC, hiIdx_lastC]

/-- A position other than the two of the last crossing has level at most `k`. -/
lemma lvl_le_of_ne {r : Fin (k + 2)} (h1 : r ≠ nLo) (h2 : r ≠ nN) : lvl r ≤ k := by
  have hr := r.isLt
  have : r.val < k := by
    by_contra hc
    have : r.val = k ∨ r.val = k + 1 := by omega
    rcases this with h | h
    · exact h1 (Fin.ext (by simp [h]))
    · exact h2 (Fin.ext (by simp [h]))
  unfold lvl
  have : (r.val : ℝ) + 1 ≤ k := by exact_mod_cast this
  linarith

/-- Every position of `k + 2` strands has level at most `k + 2`; every old one at most `k + 1`. -/
lemma lvl_le_old (r : Fin (k + 1)) : lvl r ≤ (k : ℝ) + 1 := by
  have := r.isLt
  unfold lvl
  have : (r.val : ℝ) ≤ k := by exact_mod_cast (by omega : r.val ≤ k)
  linarith

/-- The position, after the old crossings, of the strand starting at `p`. -/
def endOld (p : Fin (k + 2)) : Fin (k + 2) := endPerm (inclW w) p

lemma endOld_nN : endOld w nN = nN := endPerm_inclW_last w

/-- **The word picture of `W` before the last crossing** is the word picture of `inclW w`. -/
lemma wordPos_stabW_le (p : Fin (k + 2)) {j : ℕ} (hj : j ≤ 2 * w.length) :
    wordPos (stabW w b) p j = wordPos (inclW w) p j := by
  have := wordPos_append_le (inclW w) [lastC b] [] p (j := j) (by simpa using hj)
  simpa [stabW] using this

/-- **The word picture of `W` on the last crossing.** -/
lemma wordPos_stabW_tail (p : Fin (k + 2)) (i : ℕ) (hi : i ≤ 2) :
    wordPos (stabW w b) p (2 * w.length + i) = wordPos [lastC b] (endOld w p) i := by
  have := wordPos_slab (inclW w) [lastC b] [] p (i := i) (by simpa using hi)
  simpa [stabW, endOld] using this

lemma wordPos_one_zero (c : BraidCrossing (k + 2)) (r : Fin (k + 2)) :
    wordPos [c] r 0 = (-lvl r, 0) := by simp [wordPos, stripYZ, prefixPerm]

lemma wordPos_one_one (c : BraidCrossing (k + 2)) (r : Fin (k + 2)) : wordPos [c] r 1 = mid c r := by
  have := stripYZ_mid [c] (s := 0) (by simp) r
  simpa [wordPos, prefixPerm] using this

lemma wordPos_one_two (c : BraidCrossing (k + 2)) (r : Fin (k + 2)) :
    wordPos [c] r 2 = (-lvl (crossingSwap c r), 0) := by simp [wordPos, stripYZ, prefixPerm]

/-- The old strands stay at levels at most `k + 1` (`y ≥ -(k + 1)`) before the last crossing. -/
lemma wordPos_inclW_fst_ge (p : Fin (k + 1)) (j : ℕ) :
    -((k : ℝ) + 1) ≤ (wordPos (inclW w) (Fin.castSucc p) j).1 := by
  rw [wordPos_inclW_castSucc]
  unfold wordPos stripYZ
  generalize prefixPerm w (j / 2) p = q
  generalize (if h : j / 2 < w.length then crossingSwap (w.get ⟨j / 2, h⟩) q else q) = q1
  have h1 := lvl_le_old q
  have h2 := lvl_le_old q1
  split_ifs <;> simp only <;> linarith

/-! ## The family -/

/-- The height to which the new strand is lifted: the side on which it passes the crossing. The
height exceeds the width of the closing arcs, so that the cone from the arc of level `k + 1`
to the lifted strand stays clear of the crossings of `w`. -/
noncomputable def hgt : ℝ := -((w.length : ℝ) + k + 4) * sg (lastC (k := k) b)

lemma hgt_D_pos : (0 : ℝ) < (w.length : ℝ) + k + 4 := by positivity

/-- **The positions at `t = 1`.** -/
noncomputable def stabFin (p : Fin (k + 2)) (j : ℕ) : ℝ × ℝ :=
  if p = nN then
    (if j ≤ 2 * w.length then (-((k : ℝ) + 2), hgt w b)
      else if j = 2 * w.length + 1 then (-((k : ℝ) + 1), hgt w b) else (-((k : ℝ) + 1), 0))
  else if endOld w p = nLo ∧ 2 * w.length < j then
    (if j = 2 * w.length + 1 then (-((k : ℝ) + 2), 0) else (-((k : ℝ) + 2), hgt w b))
  else wordPos (stabW w b) p j

/-- The positions at time `t`. -/
noncomputable def stabPos (t : ℝ) (p : Fin (k + 2)) (j : ℕ) : ℝ × ℝ :=
  ((1 - t) * (wordPos (stabW w b) p j).1 + t * (stabFin w b p j).1,
    (1 - t) * (wordPos (stabW w b) p j).2 + t * (stabFin w b p j).2)

lemma endOld_ne_nN {p : Fin (k + 2)} (hp : p ≠ nN) : endOld w p ≠ nN := by
  intro h
  apply hp
  have := endOld_nN w
  exact (endPerm (inclW w)).injective (h.trans this.symm)

lemma endPerm_stabW (p : Fin (k + 2)) :
    endPerm (stabW w b) p = Equiv.swap nLo nN (endOld w p) := by
  rw [stabW, endPerm_append]
  simp [endPerm, prefixPerm, swap_lastC, endOld]

lemma wordPos_stabW_zero (p : Fin (k + 2)) : wordPos (stabW w b) p 0 = (-lvl p, 0) := by
  simpa [prefixPerm] using wordPos_two_mul (stabW w b) p 0

lemma wordPos_stabW_last (p : Fin (k + 2)) :
    wordPos (stabW w b) p (2 * (stabW w b).length) = (-lvl (endPerm (stabW w b) p), 0) := by
  simpa [endPerm] using wordPos_two_mul (stabW w b) p (stabW w b).length

variable (t : ℝ)

lemma stabPos_nN_le {i : ℕ} (hi : i ≤ 2 * w.length) :
    stabPos w b t nN i = (-((k : ℝ) + 2), t * hgt w b) := by
  simp only [stabPos, stabFin, if_pos rfl, if_pos hi]
  rw [wordPos_stabW_le w b _ hi, wordPos_inclW_last, lvl_nN]
  ext <;> simp <;> ring

lemma stabPos_old_le {p : Fin (k + 2)} (hp : p ≠ nN) {i : ℕ} (hi : i ≤ 2 * w.length) :
    stabPos w b t p i = wordPos (stabW w b) p i := by
  have : ¬ (endOld w p = nLo ∧ 2 * w.length < i) := fun h => by omega
  simp only [stabPos, stabFin, if_neg hp, if_neg this]
  ext <;> simp <;> ring

lemma stabPos_other {p : Fin (k + 2)} (hp : p ≠ nN) (hq : endOld w p ≠ nLo) (i : ℕ) (hi : i ≤ 2) :
    stabPos w b t p (2 * w.length + i) = (-lvl (endOld w p), 0) := by
  have : ¬ (endOld w p = nLo ∧ 2 * w.length < 2 * w.length + i) := fun h => hq h.1
  simp only [stabPos, stabFin, if_neg hp, if_neg this]
  rw [wordPos_stabW_tail w b p i hi]
  have hN := endOld_ne_nN w hp
  have hs : crossingSwap (lastC b) (endOld w p) = endOld w p := by
    rw [swap_lastC]; exact Equiv.swap_apply_of_ne_of_ne hq hN
  interval_cases i
  · rw [wordPos_one_zero]; ext <;> simp <;> ring
  · rw [wordPos_one_one]
    unfold mid
    rw [hs, loIdx_lastC, hiIdx_lastC, if_neg hq, if_neg hN]
    ext <;> simp <;> ring
  · rw [wordPos_one_two, hs]; ext <;> simp <;> ring

lemma stabPos_nN_tail0 : stabPos w b t nN (2 * w.length) = (-((k : ℝ) + 2), t * hgt w b) :=
  stabPos_nN_le w b t le_rfl

lemma stabPos_nN_tail1 : stabPos w b t nN (2 * w.length + 1) =
    ((1 - t) * (-(2 * (k : ℝ) + 3) / 2) + t * (-((k : ℝ) + 1)),
      (1 - t) * -sg (lastC (k := k) b) + t * hgt w b) := by
  have h1 : ¬ (2 * w.length + 1 ≤ 2 * w.length) := by omega
  simp only [stabPos, stabFin, if_pos rfl, if_neg h1]
  rw [wordPos_stabW_tail w b nN 1 (by norm_num), endOld_nN, wordPos_one_one]
  unfold mid
  rw [loIdx_lastC, hiIdx_lastC, if_neg nLo_ne_nN.symm, swap_lastC, Equiv.swap_apply_right,
    lvl_nN, lvl_nLo]
  refine Prod.ext ?_ ?_ <;> simp only [if_true, ↓reduceIte] <;> ring

lemma stabPos_nN_tail2 : stabPos w b t nN (2 * w.length + 2) = (-((k : ℝ) + 1), 0) := by
  have h1 : ¬ (2 * w.length + 2 ≤ 2 * w.length) := by omega
  have h2 : ¬ (2 * w.length + 2 = 2 * w.length + 1) := by omega
  simp only [stabPos, stabFin, if_pos rfl, if_neg h1, if_neg h2]
  rw [wordPos_stabW_tail w b nN 2 (by norm_num), endOld_nN, wordPos_one_two, swap_lastC,
    Equiv.swap_apply_right, lvl_nLo]
  ext <;> simp <;> ring

section Q

variable {p : Fin (k + 2)} (hp : p ≠ nN) (hq : endOld w p = nLo)
include hp hq

lemma stabPos_Q_tail0 : stabPos w b t p (2 * w.length) = (-((k : ℝ) + 1), 0) := by
  rw [stabPos_old_le w b t hp le_rfl]
  have := wordPos_stabW_tail w b p 0 (by norm_num)
  simp only [Nat.add_zero] at this
  rw [this, hq, wordPos_one_zero, lvl_nLo]

lemma stabPos_Q_tail1 : stabPos w b t p (2 * w.length + 1) =
    ((1 - t) * (-(2 * (k : ℝ) + 3) / 2) + t * (-((k : ℝ) + 2)),
      (1 - t) * sg (lastC (k := k) b)) := by
  have h1 : endOld w p = nLo ∧ 2 * w.length < 2 * w.length + 1 := ⟨hq, by omega⟩
  simp only [stabPos, stabFin, if_neg hp, if_pos h1, if_pos rfl]
  rw [wordPos_stabW_tail w b p 1 (by norm_num), hq, wordPos_one_one]
  unfold mid
  rw [loIdx_lastC, if_pos rfl, swap_lastC, Equiv.swap_apply_left, lvl_nN, lvl_nLo]
  refine Prod.ext ?_ ?_ <;> simp only [if_true, ↓reduceIte] <;> ring

lemma stabPos_Q_tail2 : stabPos w b t p (2 * w.length + 2) = (-((k : ℝ) + 2), t * hgt w b) := by
  have h1 : endOld w p = nLo ∧ 2 * w.length < 2 * w.length + 2 := ⟨hq, by omega⟩
  have h2 : ¬ (2 * w.length + 2 = 2 * w.length + 1) := by omega
  simp only [stabPos, stabFin, if_neg hp, if_pos h1, if_neg h2]
  rw [wordPos_stabW_tail w b p 2 (by norm_num), hq, wordPos_one_two, swap_lastC,
    Equiv.swap_apply_left, lvl_nN]
  ext <;> simp <;> ring

end Q

/-! ## The braid at time `t` -/

lemma stabPos_fst_le {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (p : Fin (k + 2)) (j : ℕ) :
    (stabPos w b t p j).1 ≤ -1 := by
  obtain ⟨h0, h1⟩ := ht
  have hw : (wordPos (stabW w b) p j).1 ≤ -1 :=
    stripYZ_fst_le _ _ _ _ ⟨le_rfl, zero_lt_one⟩
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hf : (stabFin w b p j).1 ≤ -1 := by
    unfold stabFin
    split_ifs <;> first | exact hw | (simp only; linarith)
  simp only [stabPos]
  nlinarith

/-- **The braid at time `t`.** -/
noncomputable def stabBraid (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    GenBraidZ (k + 2) (2 * (stabW w b).length) where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a b h => by
    have : (a.val : ℝ) < b.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p j := stabPos w b t p j.val
  perm := endPerm (stabW w b)
  ζ r := if r = nN then t * hgt w b else 0
  pos_zero p := by
    by_cases hp : p = nN
    · subst hp
      rw [Fin.val_zero, stabPos_nN_le w b t (Nat.zero_le _), lvl_nN, if_pos rfl]
    · rw [Fin.val_zero, stabPos_old_le w b t hp (Nat.zero_le _), wordPos_stabW_zero, if_neg hp]
  pos_last p := by
    have e : (Fin.last (2 * (stabW w b).length)).val = 2 * w.length + 2 := by simp; ring
    rw [e, endPerm_stabW]
    by_cases hp : p = nN
    · subst hp
      rw [stabPos_nN_tail2, endOld_nN, Equiv.swap_apply_right, lvl_nLo, if_neg nLo_ne_nN]
    · by_cases hq : endOld w p = nLo
      · rw [stabPos_Q_tail2 w b t hp hq, hq, Equiv.swap_apply_left, lvl_nN, if_pos rfl]
      · have hN := endOld_ne_nN w hp
        rw [stabPos_other w b t hp hq 2 (by norm_num), Equiv.swap_apply_of_ne_of_ne hq hN,
          if_neg hN]
  pos_fst_le p j := stabPos_fst_le w b ht p j.val

lemma stabBraid_lerpYZ {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) (p : Fin (k + 2))
    (j : Fin (2 * (stabW w b).length)) (u : ℝ) :
    (stabBraid w b t ht).lerpYZ p j u =
      ((1 - u) * (stabPos w b t p j.val).1 + u * (stabPos w b t p (j.val + 1)).1,
        (1 - u) * (stabPos w b t p j.val).2 + u * (stabPos w b t p (j.val + 1)).2) := rfl

/-- The `y` of the new strand and of the strand that meets it lies in `[-(k + 2), -(k + 1)]`
on the last slab. -/
lemma stabPos_band {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) {p : Fin (k + 2)}
    (hp : p = nN ∨ (p ≠ nN ∧ endOld w p = nLo)) {i : ℕ} (hi : i ≤ 2) :
    -((k : ℝ) + 2) ≤ (stabPos w b t p (2 * w.length + i)).1 ∧
      (stabPos w b t p (2 * w.length + i)).1 ≤ -((k : ℝ) + 1) := by
  obtain ⟨h0, h1⟩ := ht
  rcases hp with rfl | ⟨hp, hq⟩
  · interval_cases i
    · rw [Nat.add_zero, stabPos_nN_tail0]; constructor <;> simp only <;> linarith
    · rw [stabPos_nN_tail1]; constructor <;> simp only <;> nlinarith
    · rw [stabPos_nN_tail2]; constructor <;> simp only <;> linarith
  · interval_cases i
    · rw [Nat.add_zero, stabPos_Q_tail0 w b t hp hq]; constructor <;> simp only <;> linarith
    · rw [stabPos_Q_tail1 w b t hp hq]; constructor <;> simp only <;> nlinarith
    · rw [stabPos_Q_tail2 w b t hp hq]; constructor <;> simp only <;> linarith

lemma sg_lastC_cases : sg (lastC (k := k) b) = 1 ∨ sg (lastC (k := k) b) = -1 := by
  unfold sg; split_ifs <;> simp

/-- On the last slab, the strands of the last crossing stay at `y ≤ -(k + 1)`. -/
lemma band_lerp {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) {r : Fin (k + 2)}
    (hr : r = nN ∨ (r ≠ nN ∧ endOld w r = nLo)) {i : ℕ} (hi : i ≤ 1) {u : ℝ}
    (hu : u ∈ Set.Icc (0 : ℝ) 1) :
    (1 - u) * (stabPos w b t r (2 * w.length + i)).1 +
      u * (stabPos w b t r (2 * w.length + (i + 1))).1 ≤ -((k : ℝ) + 1) := by
  have h0 := (stabPos_band w b ht hr (i := i) (by omega)).2
  have h1 := (stabPos_band w b ht hr (i := i + 1) (by omega)).2
  have := mul_le_mul_of_nonneg_left h0 (sub_nonneg.2 hu.2)
  have := mul_le_mul_of_nonneg_left h1 hu.1
  nlinarith

/-- On the last slab, the other strands stay at their level, `y ≥ -k`. -/
lemma other_lerp {t : ℝ} {r : Fin (k + 2)} (h1 : r ≠ nN) (h2 : endOld w r ≠ nLo) {i : ℕ}
    (hi : i ≤ 1) (u : ℝ) :
    (1 - u) * (stabPos w b t r (2 * w.length + i)).1 +
      u * (stabPos w b t r (2 * w.length + (i + 1))).1 = -lvl (endOld w r) := by
  rw [stabPos_other w b t h1 h2 i (by omega), stabPos_other w b t h1 h2 (i + 1) (by omega)]
  simp only; ring

set_option maxHeartbeats 1000000 in
/-- **The new strand never meets the strand it crosses.** -/
lemma nQ_lerp_ne {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) {r : Fin (k + 2)} (h1 : r ≠ nN)
    (h2 : endOld w r = nLo) {i : ℕ} (hi : i ≤ 1) {u : ℝ} (hu : u ∈ Set.Icc (0 : ℝ) 1)
    (hy : (1 - u) * (stabPos w b t nN (2 * w.length + i)).1 +
      u * (stabPos w b t nN (2 * w.length + (i + 1))).1 =
      (1 - u) * (stabPos w b t r (2 * w.length + i)).1 +
      u * (stabPos w b t r (2 * w.length + (i + 1))).1)
    (hz : (1 - u) * (stabPos w b t nN (2 * w.length + i)).2 +
      u * (stabPos w b t nN (2 * w.length + (i + 1))).2 =
      (1 - u) * (stabPos w b t r (2 * w.length + i)).2 +
      u * (stabPos w b t r (2 * w.length + (i + 1))).2) : False := by
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨ht0, ht1⟩ := ht
  have hD := hgt_D_pos (k := k) w
  have a1 := mul_nonneg hu0 ht0
  have a2 := mul_nonneg (sub_nonneg.2 hu1) ht0
  have a3 := mul_nonneg hu0 (sub_nonneg.2 ht1)
  interval_cases i
  · simp only [Nat.add_zero, zero_add, stabPos_nN_tail0, stabPos_nN_tail1,
      stabPos_Q_tail0 w b t h1 h2, stabPos_Q_tail1 w b t h1 h2, hgt] at hy hz
    rcases sg_lastC_cases (k := k) b with hs | hs <;> rw [hs] at hz
    · nlinarith
    · nlinarith
  · simp only [stabPos_nN_tail1, stabPos_nN_tail2, stabPos_Q_tail1 w b t h1 h2,
      stabPos_Q_tail2 w b t h1 h2, hgt] at hy hz
    rcases sg_lastC_cases (k := k) b with hs | hs <;> rw [hs] at hz
    · nlinarith
    · nlinarith

/-- **No two strands meet, at any `t ∈ [0, 1]`.** -/
theorem stabBraid_distinct {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    (stabBraid w b t ht).Distinct := by
  intro j u hu p p' h
  rw [stabBraid_lerpYZ, stabBraid_lerpYZ] at h
  have hj := j.isLt
  simp only [stabW_length] at hj
  have hy := congrArg Prod.fst h
  have hz := congrArg Prod.snd h
  simp only at hy hz
  rcases lt_or_ge j.val (2 * w.length) with hlt | hge
  · -- before the last crossing
    have hle0 : j.val ≤ 2 * w.length := hlt.le
    have hle1 : j.val + 1 ≤ 2 * w.length := hlt
    have old_y : ∀ {r : Fin (k + 2)}, r ≠ nN → ∀ i, i ≤ 2 * w.length →
        -((k : ℝ) + 1) ≤ (stabPos w b t r i).1 := by
      intro r hr i hi
      obtain ⟨r', rfl⟩ := Fin.exists_castSucc_eq.2 hr
      rw [stabPos_old_le w b t hr hi, wordPos_stabW_le w b _ hi]
      exact wordPos_inclW_fst_ge w r' i
    have new_y : (1 - u) * (stabPos w b t nN j.val).1 + u * (stabPos w b t nN (j.val + 1)).1 =
        -((k : ℝ) + 2) := by
      rw [stabPos_nN_le w b t hle0, stabPos_nN_le w b t hle1]; simp only; ring
    have old_lerp : ∀ {r : Fin (k + 2)}, r ≠ nN →
        -((k : ℝ) + 1) ≤ (1 - u) * (stabPos w b t r j.val).1 + u * (stabPos w b t r (j.val + 1)).1 := by
      intro r hr
      have := mul_le_mul_of_nonneg_left (old_y hr _ hle0) (sub_nonneg.2 hu.2)
      have := mul_le_mul_of_nonneg_left (old_y hr _ hle1) hu.1
      nlinarith
    by_cases hp : p = nN <;> by_cases hp' : p' = nN
    · rw [hp, hp']
    · exfalso; subst hp; have := old_lerp hp'; linarith
    · exfalso; subst hp'; have := old_lerp hp; linarith
    · rw [stabPos_old_le w b t hp hle0, stabPos_old_le w b t hp hle1,
        stabPos_old_le w b t hp' hle0, stabPos_old_le w b t hp' hle1] at h
      exact geomBraid_distinct (stabW w b) j u hu p p' h
  · -- on the last crossing: `j = 2L + i`, `i ∈ {0, 1}`
    obtain ⟨i, hi, hji⟩ : ∃ i, i ≤ 1 ∧ j.val = 2 * w.length + i :=
      ⟨j.val - 2 * w.length, by omega, by omega⟩
    rw [hji, show 2 * w.length + i + 1 = 2 * w.length + (i + 1) by ring] at hy hz
    have cls : ∀ r : Fin (k + 2), r = nN ∨ (r ≠ nN ∧ endOld w r = nLo) ∨
        (r ≠ nN ∧ endOld w r ≠ nLo) := by
      intro r
      by_cases h1 : r = nN
      · exact Or.inl h1
      · by_cases h2 : endOld w r = nLo
        · exact Or.inr (Or.inl ⟨h1, h2⟩)
        · exact Or.inr (Or.inr ⟨h1, h2⟩)
    have hkk : ∀ {r : Fin (k + 2)}, r ≠ nN → endOld w r ≠ nLo → -(k : ℝ) ≤ -lvl (endOld w r) :=
      fun h1 h2 => by have := lvl_le_of_ne h2 (endOld_ne_nN w h1); linarith
    rcases cls p with hpN | hpQ | ⟨hp1, hp2⟩ <;> rcases cls p' with hpN' | hpQ' | ⟨hp1', hp2'⟩
    · rw [hpN, hpN']
    · exact (nQ_lerp_ne w b ht hpQ'.1 hpQ'.2 hi hu (hpN ▸ hy) (hpN ▸ hz)).elim
    · exfalso
      have := band_lerp w b ht (Or.inl hpN) hi hu
      rw [other_lerp w b hp1' hp2' hi] at hy
      have := hkk hp1' hp2'
      linarith
    · exact (nQ_lerp_ne w b ht hpQ.1 hpQ.2 hi hu (hpN' ▸ hy.symm) (hpN' ▸ hz.symm)).elim
    · exact (endPerm (inclW w)).injective (hpQ.2.trans hpQ'.2.symm)
    · exfalso
      have := band_lerp w b ht (Or.inr hpQ) hi hu
      rw [other_lerp w b hp1' hp2' hi] at hy
      have := hkk hp1' hp2'
      linarith
    · exfalso
      have := band_lerp w b ht (Or.inl hpN') hi hu
      rw [other_lerp w b hp1 hp2 hi] at hy
      have := hkk hp1 hp2
      linarith
    · exfalso
      have := band_lerp w b ht (Or.inr hpQ') hi hu
      rw [other_lerp w b hp1 hp2 hi] at hy
      have := hkk hp1 hp2
      linarith
    · rw [other_lerp w b hp1 hp2 hi, other_lerp w b hp1' hp2' hi] at hy
      have : lvl (endOld w p) = lvl (endOld w p') := by linarith
      exact (endPerm (inclW w)).injective (lvl_injective this)

/-- **At `t = 0` the family is the word picture of the stabilised word.** -/
lemma stabBraid_zero :
    stabBraid w b 0 ⟨le_rfl, zero_le_one⟩ = (geomBraid (stabW w b)).toZ := by
  have hpos : (stabBraid w b 0 ⟨le_rfl, zero_le_one⟩).pos = (geomBraid (stabW w b)).toZ.pos := by
    funext p j
    show stabPos w b 0 p j.val = wordPos (stabW w b) p j.val
    simp [stabPos]
  have hζ : (stabBraid w b 0 ⟨le_rfl, zero_le_one⟩).ζ = (geomBraid (stabW w b)).toZ.ζ := by
    funext r
    show (if r = nN then 0 * hgt w b else 0) = 0
    simp
  exact GenBraidZ.ext rfl hpos rfl hζ

end GenBraid

end QOU.MathlibExt.PL
