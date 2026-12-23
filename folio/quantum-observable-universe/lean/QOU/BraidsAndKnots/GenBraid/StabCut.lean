/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabFamily
import BraidKnotOctonion.Topology.PL.FanDrop
import BraidKnotOctonion.Topology.PL.GenBraid.LiftedWindow
import BraidKnotOctonion.Topology.PL.MoveVertexAt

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

/-! ## The cycle through the crossing -/

section Cycle

open GenBraid (period period_pos pow_eq_of_period pow_period)

/-- The number of pieces of a pass. -/
abbrev KS : ℕ := 2 * (stabW w b).length

lemma B1_perm_apply (p : Fin (k + 2)) :
    (B1 w b).perm p = Equiv.swap nLo nN (endOld w p) := endPerm_stabW w b p

lemma B1_perm_nN : (B1 w b).perm nN = nLo := by
  rw [B1_perm_apply, endOld_nN, Equiv.swap_apply_right]

lemma B1_perm_qS : (B1 w b).perm (qS w) = nN := (B1_perm_eq_nN_iff w b _).2 rfl

lemma two_le_period : 2 ≤ period (B1 w b).perm nLo := by
  have h0 := period_pos (B1 w b).perm nLo
  by_contra hc
  have h1 : period (B1 w b).perm nLo = 1 := by omega
  have := pow_period (B1 w b).perm nLo
  rw [h1, pow_one, B1_perm_apply, Equiv.swap_apply_eq_iff, Equiv.swap_apply_left] at this
  exact nLo_ne_nN ((endPerm (inclW w)).injective (this.trans (endOld_nN w).symm))

lemma pow_period_sub_one : ((B1 w b).perm ^ (period (B1 w b).perm nLo - 1)) nLo = nN := by
  apply (B1 w b).perm.injective
  have h2 := two_le_period w b
  rw [← Equiv.Perm.mul_apply, ← pow_succ', Nat.sub_add_cancel (by omega), pow_period, B1_perm_nN]

lemma pow_period_sub_two : ((B1 w b).perm ^ (period (B1 w b).perm nLo - 2)) nLo = qS w := by
  apply (B1 w b).perm.injective
  have h2 := two_le_period w b
  rw [← Equiv.Perm.mul_apply, ← pow_succ', B1_perm_qS,
    show period (B1 w b).perm nLo - 2 + 1 = period (B1 w b).perm nLo - 1 by omega, pow_period_sub_one]

lemma pow_ne_of_lt {s : ℕ} (hs : s < period (B1 w b).perm nLo - 2) :
    ((B1 w b).perm ^ s) nLo ≠ nN ∧ ((B1 w b).perm ^ s) nLo ≠ qS w := by
  have h2 := two_le_period w b
  constructor
  · intro h
    have := pow_eq_of_period (σ := (B1 w b).perm) (r := nLo) (a := s) (b := period (B1 w b).perm nLo - 1)
      (by omega) (by omega) (h.trans (pow_period_sub_one w b).symm)
    omega
  · intro h
    have := pow_eq_of_period (σ := (B1 w b).perm) (r := nLo) (a := s) (b := period (B1 w b).perm nLo - 2)
      (by omega) (by omega) (h.trans (pow_period_sub_two w b).symm)
    omega

end Cycle

/-! ## The vertices of the component through `nLo` -/

section Verts

open GenBraid (period period_pos pow_eq_of_period pow_period vertN_add)

/-- The vertex list of the component through `nLo`. -/
noncomputable abbrev lN : List (Fin 3 → ℝ) := List.ofFn ((B1 w b).verts (B1 w b).perm nLo)

lemma lN_length : (lN w b).length = period (B1 w b).perm nLo * (KS w b + 5) := by
  simp only [lN, List.length_ofFn, vertN_add]

/-- Vertex `r` of pass `q`. -/
lemma lN_get {q r : ℕ} (hr : r < KS w b + 5) (h : q * (KS w b + 5) + r < (lN w b).length) :
    (lN w b)[q * (KS w b + 5) + r] = (B1 w b).pt (((B1 w b).perm ^ q) nLo) r 0 := by
  simp only [lN, List.getElem_ofFn, GenBraidZ.verts, GenBraidZ.compVerts]
  have hM : 0 < KS w b + 5 := by omega
  rw [show q * (KS w b + 5) + r = r + q * (KS w b + 5) by ring, Nat.add_mul_div_right _ _ hM,
    Nat.add_mul_mod_self_right, Nat.div_eq_of_lt hr, Nat.mod_eq_of_lt hr, zero_add]

/-- The width of the lift. -/
noncomputable abbrev DS : ℝ := (w.length : ℝ) + k + 4

lemma hgt_cases : hgt w b = DS w ∨ hgt w b = -DS w := by
  unfold hgt DS
  rcases sg_lastC_cases (k := k) b with h | h <;> rw [h] <;> [right; left] <;> ring

lemma DS_pos : 0 < DS (k := k) w := hgt_D_pos w

lemma KS_eq : KS w b = 2 * w.length + 2 := by simp [KS]; ring

/-- **The arc of `Q`**: at height `H`, on the side `y ≥ -a`, right of `M - D`. -/
lemma arcQ_vert {j : ℕ} (hj : j < 5) :
    (B1 w b).pt (qS w) (KS w b + j) 0 2 = hgt w b ∧
      -((k : ℝ) + 2) ≤ (B1 w b).pt (qS w) (KS w b + j) 0 1 ∧
      (w.length : ℝ) + 1 - DS w < (B1 w b).pt (qS w) (KS w b + j) 0 0 := by
  rw [GenBraidZ.pt_arc _ _ (by simp only [KS]; omega), B1_perm_qS, B1_x_last, lvl_nN,
    show KS w b + j - KS w b = j by omega]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons]
  rw [B1_ζ, if_pos rfl]
  unfold DS
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hL : (0 : ℝ) ≤ w.length := Nat.cast_nonneg _
  interval_cases j <;> simp only [closureRect] <;> refine ⟨trivial, by linarith, by linarith⟩

/-- **The strip of `N`**: at height `H`, on the side `y ≥ -a`, right of `M - D`. -/
lemma stripN_vert {j : ℕ} (hj : j < KS w b) :
    (B1 w b).pt nN j 0 2 = hgt w b ∧ -((k : ℝ) + 2) ≤ (B1 w b).pt nN j 0 1 ∧
      (w.length : ℝ) + 1 - DS w < (B1 w b).pt nN j 0 0 := by
  rw [GenBraidZ.pt_strip _ _ hj]
  have hyz := stabBraid_lerpYZ w b one_mem_Icc nN ⟨j, hj⟩ 0
  simp only [B1] at hyz ⊢
  rw [hyz]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, GenBraidZ.xlerp, sub_zero, one_mul, zero_mul, add_zero]
  have hx : (0 : ℝ) ≤ ((Fin.castSucc (⟨j, hj⟩ : Fin _)).val : ℝ) / 2 := by positivity
  have hD := DS_pos w
  unfold DS at hD ⊢
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  rcases le_or_gt j (2 * w.length) with hle | hgt'
  · rw [stabPos_nN_le w b 1 hle]
    refine ⟨by ring, by simp, ?_⟩
    show _ < (((Fin.castSucc (⟨j, hj⟩ : Fin _)).val : ℝ) / 2)
    linarith
  · have hj1 : j = 2 * w.length + 1 := by have := KS_eq w b; omega
    subst hj1
    rw [stabPos_nN_tail1]
    refine ⟨by ring, by simp only; linarith, ?_⟩
    show _ < (((Fin.castSucc (⟨2 * w.length + 1, hj⟩ : Fin _)).val : ℝ) / 2)
    linarith

/-- **The apex**: the start of the arc of `N`, at `z = 0`, `x = M`, `y = -(k + 1)`. -/
lemma apex_vert :
    (B1 w b).pt nN (KS w b) 0 2 = 0 ∧ (B1 w b).pt nN (KS w b) 0 0 = (w.length : ℝ) + 1 ∧
      -((k : ℝ) + 2) < (B1 w b).pt nN (KS w b) 0 1 := by
  rw [GenBraidZ.pt_arc _ _ (by simp only [KS]; omega), B1_perm_nN, B1_x_last, lvl_nLo, Nat.sub_self]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, closureRect]
  rw [B1_ζ, if_neg nLo_ne_nN]
  refine ⟨rfl, by ring, by linarith⟩

end Verts

end GenBraid

end QOU.MathlibExt.PL
