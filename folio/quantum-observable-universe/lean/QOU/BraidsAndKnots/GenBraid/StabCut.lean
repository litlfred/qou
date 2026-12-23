/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabFamily
import BraidKnotOctonion.Topology.PL.FanDrop

set_option autoImplicit false

/-!
# Cutting the lifted kink of a stabilised braid

Work in the closure of `stabBraid w b 1`, the stabilised braid with the new strand `N` and its
closing arc lifted to height `H = hgt w b`. Write `Q` for the old strand that ends where `N` crosses
(`endOld w Q = nLo`), `a = k + 2`, `L = w.length`, `M = L + 1` (the `x` of the arcs' start).

Every piece of the closure other than the closing arc of `Q` and the strip of `N` lies in one of
four sets (`piece_mem_fanSets`): the plane `z = 0`, the plane `z = H`, the wall `y = -a` (the last
strip piece of `Q`, climbing to `z = H` along `y = -a`), or the box `x ≤ M - 1`, `|z| ≤ 1` (the
crossings of `w`). That is the hypothesis of the fan of Δ-moves
(`PolygonalLink.reaches_dropFan`).

## What is a DEFINITION here

* `GenBraid.qS w` — the strand `Q`.

## What is a THEOREM here

* `GeomBraid.wordPos_snd_mem` — the word picture has `|z| ≤ 1`.
* `GenBraid.piece_mem_fanSets` — the four sets cover every other piece.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **The word picture has `|z| ≤ 1`.** -/
lemma wordPos_snd_mem {n : ℕ} (w : BraidWord n) (p : Fin n) (j : ℕ) :
    -1 ≤ (wordPos w p j).2 ∧ (wordPos w p j).2 ≤ 1 := by
  unfold wordPos stripYZ zeta
  split_ifs <;> norm_num

end GeomBraid

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

/-- The old strand that ends where the new strand crosses. -/
def qS : Fin (k + 2) := (endPerm (inclW w)).symm nLo

lemma endOld_qS : endOld w (qS w) = nLo := (endPerm (inclW w)).apply_symm_apply _

lemma qS_ne_nN : qS w ≠ nN := fun h => by
  have := endOld_qS w
  rw [h, endOld_nN] at this
  exact nLo_ne_nN this.symm

lemma eq_qS_iff (p : Fin (k + 2)) : p = qS w ↔ endOld w p = nLo := by
  constructor
  · rintro rfl; exact endOld_qS w
  · intro h; exact (endPerm (inclW w)).injective (h.trans (endOld_qS w).symm)

lemma one_mem_Icc : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩

/-- The lifted braid. -/
noncomputable abbrev B1 : GenBraidZ (k + 2) (2 * (stabW w b).length) :=
  stabBraid w b 1 (one_mem_Icc)

lemma B1_perm_eq_nN_iff (p : Fin (k + 2)) : (B1 w b).perm p = nN ↔ p = qS w := by
  show endPerm (stabW w b) p = nN ↔ _
  rw [endPerm_stabW, eq_qS_iff, Equiv.swap_apply_eq_iff, Equiv.swap_apply_right]

lemma B1_ζ (r : Fin (k + 2)) : (B1 w b).ζ r = if r = nN then hgt w b else 0 := by
  show (if r = nN then 1 * hgt w b else 0) = _
  rw [one_mul]

lemma B1_x (j : Fin (2 * (stabW w b).length + 1)) : (B1 w b).x j = (j.val : ℝ) / 2 := rfl

lemma B1_x_last : (B1 w b).x (Fin.last _) = (w.length : ℝ) + 1 := by
  rw [B1_x]; simp

/-- The plane `z = 0`, the plane `z = H`, the wall `y = -a` and the box `x ≤ L`, `|z| ≤ 1`. -/
noncomputable abbrev fS : Set (Fin 3 → ℝ) :=
  fanSets (hgt w b) ((k : ℝ) + 2) ((w.length : ℝ) + 1)

/-- **Every piece other than the arc of `Q` and the strip of `N` is in one of the four sets.** -/
theorem piece_mem_fanSets (p : Fin (k + 2)) {kk : ℕ} (hkk : kk < 2 * (stabW w b).length + 5)
    {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) (hN : p ≠ nN ∨ 2 * (stabW w b).length ≤ kk)
    (hQ : p ≠ qS w ∨ kk < 2 * (stabW w b).length) : (B1 w b).pt p kk u ∈ fS w b := by
  obtain ⟨hu0, hu1⟩ := hu
  have hK : 2 * (stabW w b).length = 2 * w.length + 2 := by simp; ring
  by_cases hA : kk < 2 * (stabW w b).length
  · -- a strip piece of an old strand
    have hp : p ≠ nN := hN.resolve_right (by omega)
    rw [GenBraidZ.pt_strip _ p hA]
    have hyz := stabBraid_lerpYZ w b one_mem_Icc p ⟨kk, hA⟩ u
    simp only [B1] at hyz ⊢
    rw [hyz]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, GenBraidZ.xlerp]
    rcases lt_or_ge kk (2 * w.length) with hlt | hge
    · -- the crossings of `w`: the box
      right
      rw [stabPos_old_le w b 1 hp hlt.le, stabPos_old_le w b 1 hp (by omega : kk + 1 ≤ _)]
      obtain ⟨h1, h1'⟩ := wordPos_snd_mem (stabW w b) p kk
      obtain ⟨h2, h2'⟩ := wordPos_snd_mem (stabW w b) p (kk + 1)
      have hx0 : ((Fin.castSucc (⟨kk, hA⟩ : Fin _)).val : ℝ) = kk := rfl
      have hx1 : ((Fin.succ (⟨kk, hA⟩ : Fin _)).val : ℝ) = kk + 1 := by simp
      show (1 - u) * (((Fin.castSucc (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) +
          u * (((Fin.succ (⟨kk, hA⟩ : Fin _)).val : ℝ) / 2) ≤ (w.length : ℝ) + 1 - 1 ∧ _
      rw [hx0, hx1]
      have hkL : (kk : ℝ) + 1 ≤ 2 * w.length := by exact_mod_cast hlt
      have e1 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ (wordPos (stabW w b) p kk).2 + 1)
      have e2 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ (wordPos (stabW w b) p (kk + 1)).2 + 1)
      have e3 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ 1 - (wordPos (stabW w b) p kk).2)
      have e4 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ 1 - (wordPos (stabW w b) p (kk + 1)).2)
      have e5 := mul_nonneg hu0 (by linarith : (0 : ℝ) ≤ 2 * w.length - (kk + 1))
      have e6 := mul_nonneg (sub_nonneg.2 hu1) (by linarith : (0 : ℝ) ≤ 2 * w.length - kk)
      refine ⟨?_, ?_, ?_⟩
      · linarith
      · show -1 ≤ (1 - u) * (wordPos (stabW w b) p kk).2 + u * (wordPos (stabW w b) p (kk + 1)).2
        linarith
      · show (1 - u) * (wordPos (stabW w b) p kk).2 + u * (wordPos (stabW w b) p (kk + 1)).2 ≤ 1
        linarith
    · obtain ⟨i, rfl⟩ : ∃ i, kk = 2 * w.length + i := ⟨kk - 2 * w.length, by omega⟩
      have hi : i ≤ 1 := by omega
      by_cases hq : p = qS w
      · subst hq
        have hq' := endOld_qS w
        have hp' := qS_ne_nN w
        interval_cases i
        · -- `Q` on the first half of the last slab: `z = 0`
          left; left; left
          show (1 - u) * (stabPos w b 1 _ (2 * w.length + 0)).2 +
            u * (stabPos w b 1 _ (2 * w.length + 0 + 1)).2 = 0
          rw [Nat.add_zero, stabPos_Q_tail0 w b 1 hp' hq', stabPos_Q_tail1 w b 1 hp' hq']
          simp
        · -- `Q` climbing along the wall
          left; right
          show (1 - u) * (stabPos w b 1 _ (2 * w.length + 1)).1 +
            u * (stabPos w b 1 _ (2 * w.length + 1 + 1)).1 = -((k : ℝ) + 2)
          rw [stabPos_Q_tail1 w b 1 hp' hq', stabPos_Q_tail2 w b 1 hp' hq']
          simp only; ring
      · -- another strand on the last slab: `z = 0`
        have hq' : endOld w p ≠ nLo := fun h => hq ((eq_qS_iff w p).2 h)
        left; left; left
        show (1 - u) * (stabPos w b 1 p (2 * w.length + i)).2 +
          u * (stabPos w b 1 p (2 * w.length + i + 1)).2 = 0
        rw [stabPos_other w b 1 hp hq' i (by omega), Nat.add_assoc,
          stabPos_other w b 1 hp hq' (i + 1) (by omega)]
        simp
  · -- a closing arc other than that of `Q`: `z = 0`
    have hp : p ≠ qS w := hQ.resolve_right hA
    rw [GenBraidZ.pt_arc _ p hA]
    left; left; left
    show (B1 w b).ζ ((B1 w b).perm p) = 0
    rw [B1_ζ, if_neg (fun h => hp ((B1_perm_eq_nN_iff w b p).1 h))]

end GenBraid

end QOU.MathlibExt.PL
