/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordList
import QOU.BraidsAndKnots.GenBraid.WordSlab

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The word picture as a list of configurations, and its skewed copies

The closure `GeomBraid.closureLink w` of a braid word `w` is the closure of the generic braid
`geomBraid w` (`closureLink_eq_genClosure`), whose positions at its `2 |w| + 1` breakpoints are
`wordPos w p j`: the standard levels at even `j`, the middle of a crossing at odd `j`. So it is
the closure of the list `Wl 0 w` of these configurations.

For the reading of a braid through the projection `y + ε z` the middles are drawn **skewed**:
`(y, z) ↦ (y - ε z, z)` (`skw`), so that the two strands of a crossing have equal projection.
The skew is linear and injective, so the skewed picture `Wl ε w` keeps its strands apart, and the
straight line from `ε` to `0` is an isotopy (`leq_Wl_zero`). The middles sit at depth `1/2` below
a level and at heights `±1`, so for `|ε| ≤ 1/2` the skewed picture stays at `y ≤ -1`.

Appending a crossing `c` appends two configurations: the skewed middle of `c`, and the levels
permuted by `c` (`Wl_append`).

## What is a DEFINITION here

* `GenBraid.skw ε` — the skew `(y, z) ↦ (y - ε z, z)`.
* `GenBraid.wCfg ε w j`, `GenBraid.WlI ε w`, `GenBraid.Wl ε w` — configuration `j` of the skewed
  word picture, the list without its last configuration, and the whole list.

## What is a THEOREM here

* `GenBraid.adm_Wl` — the skewed picture is admissible for `endPerm w`, `|ε| ≤ 1/2`.
* `GenBraid.leq_Wl_zero` — **the skewed picture has the closure of the word picture.**
* `GenBraid.cl_Wl_zero` — **the closure of the word picture is `closureLink w`.**
* `GenBraid.Wl_append` — appending a crossing.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl wordPos geomBraid mid)
open QOU.BraidKnot QOU.Knot.BraidClosure

namespace GenBraid

variable {n : ℕ}

/-- The skew `(y, z) ↦ (y - ε z, z)`. -/
def skw (ε : ℝ) (v : ℝ × ℝ) : ℝ × ℝ := (v.1 - ε * v.2, v.2)

lemma skw_zero (v : ℝ × ℝ) : skw 0 v = v := by simp [skw]

lemma skw_lerp (ε u : ℝ) (v w : ℝ × ℝ) :
    skw ε ((1 - u) • v + u • w) = (1 - u) • skw ε v + u • skw ε w := by
  ext <;> simp [skw] <;> ring

lemma skw_injective (ε : ℝ) : Function.Injective (skw ε) := by
  intro v w h
  have h2 := congrArg Prod.snd h
  have h1 := congrArg Prod.fst h
  simp only [skw] at h1 h2
  exact Prod.ext (by rw [h2] at h1; linarith) h2

lemma skw_mix (ε ε' s : ℝ) (v : ℝ × ℝ) :
    (1 - s) • skw ε v + s • skw ε' v = skw ((1 - s) * ε + s * ε') v := by
  ext <;> simp [skw] <;> ring

/-- Configuration `j` of the skewed word picture. -/
noncomputable def wCfg (ε : ℝ) (w : BraidWord n) (j : ℕ) : Cfg n :=
  fun p => skw ε (wordPos w p j)

/-- The skewed word picture without its last configuration. -/
noncomputable def WlI (ε : ℝ) (w : BraidWord n) : List (Cfg n) :=
  (List.range (2 * w.length)).map (wCfg ε w)

/-- **The skewed word picture.** -/
noncomputable def Wl (ε : ℝ) (w : BraidWord n) : List (Cfg n) :=
  (List.range (2 * w.length + 1)).map (wCfg ε w)

lemma wCfg_even (ε : ℝ) (w : BraidWord n) (s : ℕ) :
    wCfg ε w (2 * s) = stdCfg (GeomBraid.prefixPerm w s) := by
  funext p; simp [wCfg, GeomBraid.wordPos_two_mul, skw, stdCfg]

lemma wCfg_last (ε : ℝ) (w : BraidWord n) :
    wCfg ε w (2 * w.length) = stdCfg (GeomBraid.endPerm w) := wCfg_even ε w w.length

lemma Wl_eq (ε : ℝ) (w : BraidWord n) :
    Wl ε w = WlI ε w ++ [stdCfg (GeomBraid.endPerm w)] := by
  rw [Wl, WlI, List.range_succ, List.map_append, List.map_cons, List.map_nil, wCfg_last]

lemma Wl_length (ε : ℝ) (w : BraidWord n) : (Wl ε w).length = 2 * w.length + 1 := by
  simp [Wl]

lemma Wl_skw (ε : ℝ) (w : BraidWord n) : Wl ε w = (Wl 0 w).map fun X p => skw ε (X p) := by
  simp only [Wl, List.map_map]
  refine List.map_congr_left fun j _ => ?_
  funext p; simp [wCfg, skw_zero]

/-- The middles of the word picture: depth `1/2` below a level when the height is not `0`. -/
lemma wordPos_bound (w : BraidWord n) (p : Fin n) (j : ℕ) :
    (wordPos w p j).1 ≤ -1 ∧ |(wordPos w p j).2| ≤ 1 ∧
      ((wordPos w p j).2 ≠ 0 → (wordPos w p j).1 ≤ -3 / 2) := by
  by_cases hj : j % 2 = 0
  · rw [GeomBraid.wordPos_even w p hj]
    simp only [abs_zero, zero_le_one, ne_eq, not_true_eq_false, IsEmpty.forall_iff, and_true]
    linarith [GeomBraid.one_le_lvl (GeomBraid.prefixPerm w (j / 2) p)]
  · have hj1 : j % 2 = 1 := by omega
    by_cases hs : j / 2 < w.length
    · have e : wordPos w p j = mid (w.get ⟨j / 2, hs⟩) (GeomBraid.prefixPerm w (j / 2) p) := by
        rw [GeomBraid.wordPos, hj1, GeomBraid.stripYZ_mid w hs]
      rw [e]
      set c := w.get ⟨j / 2, hs⟩
      set q := GeomBraid.prefixPerm w (j / 2) p
      have hsg : GeomBraid.sg c = 1 ∨ GeomBraid.sg c = -1 := by
        unfold GeomBraid.sg; split_ifs <;> simp
      by_cases h1 : q = loIdx c.gen
      · rw [h1, GeomBraid.mid_lo]
        have := GeomBraid.one_le_lvl (loIdx c.gen)
        refine ⟨by linarith, ?_, fun _ => by linarith⟩
        rcases hsg with h | h <;> simp [h]
      · by_cases h2 : q = hiIdx c.gen
        · rw [h2, GeomBraid.mid_hi]
          have := GeomBraid.one_le_lvl (loIdx c.gen)
          refine ⟨by linarith, ?_, fun _ => by linarith⟩
          rcases hsg with h | h <;> simp [h]
        · rw [GeomBraid.mid_other c h1 h2]
          simp only [abs_zero, zero_le_one, ne_eq, not_true_eq_false, IsEmpty.forall_iff,
            and_true]
          linarith [GeomBraid.one_le_lvl q]
    · have e : wordPos w p j = (-lvl (GeomBraid.prefixPerm w (j / 2) p), 0) := by
        simp only [GeomBraid.wordPos, GeomBraid.stripYZ, hj1, one_ne_zero, if_false,
          dif_neg hs, GeomBraid.zeta]
        ext <;> simp
      rw [e]
      simp only [abs_zero, zero_le_one, ne_eq, not_true_eq_false, IsEmpty.forall_iff, and_true]
      linarith [GeomBraid.one_le_lvl (GeomBraid.prefixPerm w (j / 2) p)]

lemma wCfg_low {ε : ℝ} (hε : |ε| ≤ 1 / 2) (w : BraidWord n) (j : ℕ) (p : Fin n) :
    (wCfg ε w j p).1 ≤ -1 := by
  obtain ⟨h1, h2, h3⟩ := wordPos_bound w p j
  simp only [wCfg, skw]
  by_cases hz : (wordPos w p j).2 = 0
  · rw [hz]; linarith
  · have := h3 hz
    have : |ε * (wordPos w p j).2| ≤ 1 / 2 := by
      rw [abs_mul]; nlinarith [abs_nonneg ε, abs_nonneg (wordPos w p j).2]
    linarith [neg_abs_le (ε * (wordPos w p j).2)]

lemma Wl_zero_getD (w : BraidWord n) (j : Fin (2 * w.length + 1)) (p : Fin n) :
    (Wl 0 w).getD j.val 0 p = (geomBraid w).pos p j := by
  rw [getD_eq' (by rw [Wl_length]; exact j.isLt)]
  simp [Wl, wCfg, skw_zero, GeomBraid.geomBraid_pos]

lemma Wl_zero_chain (w : BraidWord n) : (Wl 0 w).IsChain PieceOK := by
  rw [← distinctPos_iff_isChain _ (Wl_length 0 w)]
  have := (distinct_iff _).1 (GeomBraid.geomBraid_distinct w)
  have e : (geomBraid w).pos = fun p (j : Fin (2 * w.length + 1)) => (Wl 0 w).getD j.val 0 p :=
    funext fun p => funext fun j => (Wl_zero_getD w j p).symm
  rwa [e] at this

lemma pieceOK_skw (ε : ℝ) {X Y : Cfg n} (h : PieceOK X Y) :
    PieceOK (fun p => skw ε (X p)) (fun p => skw ε (Y p)) := by
  intro u hu p q hpq
  rw [← skw_lerp, ← skw_lerp] at hpq
  exact h u hu p q (skw_injective ε hpq)

/-- **The skewed picture is admissible**, for `|ε| ≤ 1/2`. -/
theorem adm_Wl {ε : ℝ} (hε : |ε| ≤ 1 / 2) (w : BraidWord n) :
    Adm (GeomBraid.endPerm w) (Wl ε w) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Wl, List.range_succ_eq_map, List.map_cons, List.head?_cons]
    have := wCfg_even ε w 0
    simp only [Nat.mul_zero] at this
    rw [this]; rfl
  · rw [Wl_eq, List.getLast?_append, List.getLast?_singleton]; rfl
  · intro X hX p
    simp only [Wl, List.mem_map] at hX
    obtain ⟨j, -, rfl⟩ := hX
    exact wCfg_low hε w j p
  · rw [Wl_skw]
    exact List.isChain_map_of_isChain _ (fun X Y h => pieceOK_skw ε h) (Wl_zero_chain w)

/-- **The skewed picture has the closure of the word picture.** -/
theorem leq_Wl_zero {ε : ℝ} (hε : |ε| ≤ 1 / 2) (w : BraidWord n) :
    LEq (GeomBraid.endPerm w) (Wl ε w) (Wl 0 w) := by
  refine leq_iso (adm_Wl hε w) (adm_Wl (by simp) w) (by simp [Wl]) fun s hs => ?_
  have e : lerpL s (Wl ε w) (Wl 0 w) = Wl ((1 - s) * ε) w := by
    simp only [lerpL, Wl, List.zipWith_map, List.zipWith_self]
    refine List.map_congr_left fun j _ => ?_
    funext p
    simp only [wCfg, Pi.add_apply, Pi.smul_apply, skw_mix, mul_zero, add_zero]
  rw [e]
  refine (adm_Wl ?_ w).chain
  rw [abs_mul, abs_of_nonneg (by linarith [hs.2] : (0 : ℝ) ≤ 1 - s)]
  nlinarith [hs.1, abs_nonneg ε]

/-- **The closure of the word picture is `closureLink w`.** -/
theorem cl_Wl_zero (w : BraidWord n) (h : Adm (GeomBraid.endPerm w) (Wl 0 w)) :
    DeltaEquiv (cl (GeomBraid.endPerm w) (Wl 0 w) h) (GeomBraid.closureLink w) := by
  rw [cl_eq _ (2 * w.length) _ (Wl_length 0 w) h, GeomBraid.closureLink_eq_genClosure]
  exact deltaEquiv_of_pos_eq (brd _ _ _ (Wl_length 0 w) h) (geomBraid w)
    (funext fun p => funext fun j => Wl_zero_getD w j p) rfl _ _

/-- One crossing as a word picture. -/
lemma picPos_one_one (c : BraidCrossing n) (q : Fin n) : wordPos [c] q 1 = mid c q := by
  have := GeomBraid.stripYZ_mid [c] (s := 0) (by simp) q
  simpa [GeomBraid.wordPos, GeomBraid.prefixPerm] using this

lemma picPos_one_two (c : BraidCrossing n) (q : Fin n) :
    wordPos [c] q 2 = (-lvl (crossingSwap c q), 0) := by
  simp [GeomBraid.wordPos, GeomBraid.stripYZ, GeomBraid.prefixPerm]

/-- **Appending a crossing** appends its skewed middle and the permuted levels. -/
theorem Wl_append (ε : ℝ) (w : BraidWord n) (c : BraidCrossing n) :
    Wl ε (w ++ [c]) = WlI ε w ++
      [stdCfg (GeomBraid.endPerm w), fun p => skw ε (mid c (GeomBraid.endPerm w p)),
        stdCfg (crossingSwap c * GeomBraid.endPerm w)] := by
  have hl : (w ++ [c]).length = w.length + 1 := by simp
  rw [Wl, hl, show 2 * (w.length + 1) + 1 = 2 * w.length + 1 + 1 + 1 by ring, List.range_succ,
    List.range_succ, List.range_succ, List.map_append, List.map_append, List.map_append]
  simp only [List.map_cons, List.map_nil, List.append_assoc, List.singleton_append]
  congr 1
  · simp only [WlI]
    refine List.map_congr_left fun j hj => ?_
    rw [List.mem_range] at hj
    funext p
    simp only [wCfg]
    have := GeomBraid.wordPos_append_le w [c] [] p (j := j) (by omega)
    rw [this, List.append_nil]
  · have e0 : ∀ i, i ≤ 2 → wCfg ε (w ++ [c]) (2 * w.length + i) =
        fun p => skw ε (wordPos [c] (GeomBraid.endPerm w p) i) := by
      intro i hi
      funext p
      have := GeomBraid.wordPos_slab w [c] [] p (i := i) (by simpa using hi)
      simp only [List.append_nil] at this
      simp only [wCfg, this]
    rw [show 2 * w.length = 2 * w.length + 0 by ring, e0 0 (by norm_num),
      show 2 * w.length + 0 + 1 = 2 * w.length + 1 by ring, e0 1 (by norm_num),
      show 2 * w.length + 1 + 1 = 2 * w.length + 2 by ring, e0 2 (by norm_num)]
    simp only [List.cons_append, List.singleton_append, List.nil_append]
    refine congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ (congrArg₂ List.cons ?_ rfl))
    · funext p
      rw [show 0 = 2 * 0 by rfl, GeomBraid.wordPos_two_mul]
      simp [skw, stdCfg, GeomBraid.prefixPerm]
    · funext p; rw [picPos_one_one]
    · funext p
      rw [picPos_one_two]
      simp [skw, stdCfg]

end GenBraid

end QOU.MathlibExt.PL
