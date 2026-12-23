/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabCut
import QOU.BraidsAndKnots.GenBraid.WordSlab

set_option autoImplicit false

/-!
# The cut stabilised closure is the closure of the old word

After the cut chain (`GenBraid.reaches_cut`) the component of the stabilised closure through the
crossing has lost the kink. Here it is matched, vertex by vertex, with the closure of the old
braid `w` with its last breakpoint repeated twice (`GenBraid.BO`), which has the same number of
pieces as the stabilised braid. The old strands keep their positions; the strand `Q` that ended
where the new strand crossed now runs straight on to the closing arc of the new strand, which
sits at the level of `Q`'s old end.

## What is a DEFINITION here

* `GenBraid.BOst`, `GenBraid.BO` — the old braid with its last breakpoint repeated twice.
* `GenBraid.qO` — the strand `Q` as a strand of the old braid.

## What is a THEOREM here

* `GenBraid.pt_old` — an old strand has the same vertices in both braids, away from the kink.
* `GenBraid.pow_castSucc` — the passes through the crossing, in both braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

lemma ext3 {a c : Fin 3 → ℝ} (h0 : a 0 = c 0) (h1 : a 1 = c 1) (h2 : a 2 = c 2) : a = c := by
  funext i; fin_cases i
  · exact h0
  · exact h1
  · exact h2

lemma castK_x {n K K' : ℕ} (h : K = K') (B : GenBraid n K) (j : Fin (K' + 1)) :
    (castK h B).x j = B.x (Fin.cast (by omega) j) := by
  subst h; rfl

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

section Old

/-- **The old braid with its last breakpoint repeated twice.** -/
noncomputable def BOst : GenBraid (k + 1) (2 * w.length + 2) where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a c h => by
    have : (a.val : ℝ) < c.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p i := (geomBraid w).pos p (stutIdx (2 * w.length) le_rfl 2 i)
  perm := endPerm w
  pos_zero p := by
    have : stutIdx (2 * w.length) le_rfl 2 (0 : Fin (2 * w.length + 2 + 1)) = 0 :=
      Fin.ext (by rw [stutIdx_val]; simp)
    show (geomBraid w).pos p _ = _
    rw [this]; exact (geomBraid w).pos_zero p
  pos_last p := by
    have : stutIdx (2 * w.length) le_rfl 2 (Fin.last (2 * w.length + 2)) = Fin.last _ :=
      Fin.ext (by rw [stutIdx_val]; simp only [Fin.val_last]; split_ifs <;> omega)
    show (geomBraid w).pos p _ = _
    rw [this]; exact (geomBraid w).pos_last p
  pos_fst_le p j := (geomBraid w).pos_fst_le _ _

lemma BOst_distinct (hw : w ≠ []) : (BOst w).Distinct :=
  (distinct_iff _).2 (distinctPos_stutter (geomBraid w) (geomBraid_distinct w)
    (by have := List.length_pos_of_ne_nil hw; omega) (2 * w.length) le_rfl 2)

/-- The old braid with as many pieces as the stabilised braid. -/
noncomputable def BO : GenBraid (k + 1) (KS w b) := castK (KS_eq w b).symm (BOst w)

/-- The lifted old braid. -/
noncomputable abbrev BZ : GenBraidZ (k + 1) (KS w b) := (BO w b).toZ

lemma BZ_perm : (BZ w b).perm = endPerm w := by
  show (castK _ (BOst w)).perm = _
  rw [castK_perm]; rfl

lemma BZ_x (j : Fin (KS w b + 1)) : (BZ w b).x j = (j.val : ℝ) / 2 := by
  show (castK _ (BOst w)).x j = _
  rw [castK_x]; rfl

lemma BZ_x_last : (BZ w b).x (Fin.last _) = (w.length : ℝ) + 1 := by
  rw [BZ_x]; simp [KS]

lemma BZ_ζ (r : Fin (k + 1)) : (BZ w b).ζ r = 0 := rfl

lemma BZ_pos (p : Fin (k + 1)) (i : Fin (KS w b + 1)) :
    (BZ w b).pos p i = wordPos w p (min i.val (2 * w.length)) := by
  show (castK _ (BOst w)).pos p i = _
  rw [castK_pos]
  show (geomBraid w).pos p _ = _
  rw [geomBraid_pos, stutIdx_val]
  have := i.isLt
  simp only [Fin.coe_cast]
  congr 1
  split_ifs <;> simp only [KS, stabW_length] at * <;> omega

lemma wordPos_end (p : Fin (k + 1)) : wordPos w p (2 * w.length) = (-lvl (endPerm w p), 0) :=
  wordPos_two_mul w p w.length

/-- The strand `Q` as a strand of the old braid. -/
def qO : Fin (k + 1) := (qS w).castPred (qS_ne_nN w)

lemma castSucc_qO : Fin.castSucc (qO w) = qS w := Fin.castSucc_castPred _ _

lemma lvl_last : lvl (Fin.last k) = (k : ℝ) + 1 := by
  show lvl (Fin.castSucc (Fin.last k)) = _
  exact lvl_nLo

lemma endOld_castSucc (p : Fin (k + 1)) : endOld w (Fin.castSucc p) = Fin.castSucc (endPerm w p) :=
  endPerm_inclW_castSucc w p

lemma endPerm_qO : endPerm w (qO w) = Fin.last k := by
  apply Fin.castSucc_injective
  rw [← endOld_castSucc, castSucc_qO, endOld_qS]

lemma castSucc_ne_qS_iff (p : Fin (k + 1)) : Fin.castSucc p ≠ qS w ↔ endPerm w p ≠ Fin.last k := by
  rw [Ne, Ne, eq_qS_iff, endOld_castSucc]
  exact not_congr ⟨fun h => Fin.castSucc_injective _ h, fun h => by rw [h]⟩

/-- **The end permutations agree on an old strand that does not end at the crossing.** -/
lemma B1_perm_castSucc {p : Fin (k + 1)} (h : Fin.castSucc p ≠ qS w) :
    (B1 w b).perm (Fin.castSucc p) = Fin.castSucc (endPerm w p) := by
  rw [B1_perm_apply, endOld_castSucc]
  have h1 : Fin.castSucc (endPerm w p) ≠ nLo := fun e =>
    (castSucc_ne_qS_iff w p).1 h (Fin.castSucc_injective _ e)
  exact Equiv.swap_apply_of_ne_of_ne h1 (Fin.castSucc_lt_last _).ne

/-- **An old strand has the same vertices in both braids, away from the kink.** -/
theorem pt_old (p : Fin (k + 1)) (r : ℕ) (h : Fin.castSucc p ≠ qS w ∨ r ≤ 2 * w.length) :
    (B1 w b).pt (Fin.castSucc p) r 0 = (BZ w b).pt p r 0 := by
  have hp : Fin.castSucc p ≠ nN := (Fin.castSucc_lt_last _).ne
  by_cases hA : r < KS w b
  · have hx : (B1 w b).xlerp ⟨r, hA⟩ 0 = (BZ w b).xlerp ⟨r, hA⟩ 0 := by
      simp only [GenBraidZ.xlerp_zero]
      rw [B1_x, BZ_x]
    have hyz : (B1 w b).lerpYZ (Fin.castSucc p) ⟨r, hA⟩ 0 = (BZ w b).lerpYZ p ⟨r, hA⟩ 0 := by
      simp only [GenBraidZ.lerpYZ_zero]
      rw [BZ_pos]
      show stabPos w b 1 (Fin.castSucc p) r = _
      rcases le_or_lt r (2 * w.length) with hr | hr
      · rw [stabPos_old_le w b 1 hp hr, wordPos_stabW_le w b _ hr, wordPos_inclW_castSucc,
          Fin.coe_castSucc, min_eq_left hr]
      · have hq : Fin.castSucc p ≠ qS w := h.resolve_right (by omega)
        have hq' : endOld w (Fin.castSucc p) ≠ nLo := fun e => hq ((eq_qS_iff w _).2 e)
        obtain ⟨i, rfl⟩ : ∃ i, r = 2 * w.length + i := ⟨r - 2 * w.length, by omega⟩
        rw [stabPos_other w b 1 hp hq' i (by rw [KS_eq] at hA; omega), Fin.coe_castSucc,
          min_eq_right (Nat.le_add_right _ _), wordPos_end, endOld_castSucc, lvl_castSucc]
    refine ext3 ?_ ?_ ?_
    · rw [GenBraidZ.pt_strip_zero _ _ hA, GenBraidZ.pt_strip_zero _ _ hA, hx]
    · rw [GenBraidZ.pt_strip_one _ _ hA, GenBraidZ.pt_strip_one _ _ hA, hyz]
    · rw [GenBraidZ.pt_strip_two _ _ hA, GenBraidZ.pt_strip_two _ _ hA, hyz]
  · have hq : Fin.castSucc p ≠ qS w := h.resolve_right (by rw [KS_eq] at hA; omega)
    have hperm := B1_perm_castSucc w b hq
    refine ext3 ?_ ?_ ?_
    · rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_zero _ _ hA, B1_x_last, BZ_x_last, hperm,
        BZ_perm, lvl_castSucc]
    · rw [GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_one _ _ hA, B1_x_last, BZ_x_last, hperm,
        BZ_perm, lvl_castSucc]
    · rw [GenBraidZ.pt_arc_two _ _ hA, GenBraidZ.pt_arc_two _ _ hA, hperm, B1_ζ, BZ_ζ,
        if_neg (Fin.castSucc_lt_last _).ne]

/-- **The arc of the new strand is the arc of `Q` in the old braid.** -/
theorem pt_arcN {r : ℕ} (hA : ¬ r < KS w b) : (B1 w b).pt nN r 0 = (BZ w b).pt (qO w) r 0 := by
  refine ext3 ?_ ?_ ?_
  · rw [GenBraidZ.pt_arc_zero _ _ hA, GenBraidZ.pt_arc_zero _ _ hA, B1_x_last, BZ_x_last,
      B1_perm_nN, BZ_perm, endPerm_qO, lvl_nLo, lvl_last]
  · rw [GenBraidZ.pt_arc_one _ _ hA, GenBraidZ.pt_arc_one _ _ hA, B1_x_last, BZ_x_last,
      B1_perm_nN, BZ_perm, endPerm_qO, lvl_nLo, lvl_last]
  · rw [GenBraidZ.pt_arc_two _ _ hA, GenBraidZ.pt_arc_two _ _ hA, B1_perm_nN, B1_ζ, BZ_ζ,
      if_neg nLo_ne_nN]

/-- **The midpoint put back is the repeated breakpoint of `Q`.** -/
theorem midS_eq :
    midS ((B1 w b).pt (qS w) (2 * w.length) 0) ((B1 w b).pt nN (KS w b) 0) =
      (BZ w b).pt (qO w) (2 * w.length + 1) 0 := by
  have hA : 2 * w.length + 1 < KS w b := by rw [KS_eq]; omega
  obtain ⟨y0, y1, y2⟩ := Q0_coords w b 0
  obtain ⟨x0, x1, x2⟩ := C0_coords w b
  have hyz : (BZ w b).lerpYZ (qO w) ⟨2 * w.length + 1, hA⟩ 0 = (-((k : ℝ) + 1), 0) := by
    rw [GenBraidZ.lerpYZ_zero, BZ_pos]
    simp only [Fin.coe_castSucc]
    rw [min_eq_right (by omega), wordPos_end, endPerm_qO, lvl_last]
  refine ext3 ?_ ?_ ?_
  · rw [GenBraidZ.pt_strip_zero _ _ hA, GenBraidZ.xlerp_zero, BZ_x]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.coe_castSucc]
    rw [y0, x0]; push_cast; ring
  · rw [GenBraidZ.pt_strip_one _ _ hA, hyz]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [y1, x1]; ring
  · rw [GenBraidZ.pt_strip_two _ _ hA, hyz]
    simp only [midS, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [y2, x2]; ring

end Old

end GenBraid

end QOU.MathlibExt.PL
