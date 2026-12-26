-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase

set_option autoImplicit false

/-!
# The directions of a bent closure turn once around the axis

The directions `dirS B` of the bent closure of a generic braid are, with `h = m / 2` and
`X j = (x j - h) / 2`: the strip directions `(X j, -h)`, `j ≤ K`, from `(-h / 2, -h)` to
`(h / 2, -h)`, then the corners `(1, -1)`, `(1, 1)`, `(-1, 1)`, `(-1, -1)`. Consecutive directions
turn positively (`det2_pos`). The half-open sectors are pairwise disjoint (`sectorsDisjoint`):
each lies in a region cut out by linear inequalities (`region`), and the regions are pairwise
disjoint.

* strip sector `k < K`: `b < 0`, `X k (-b) ≤ a h < X (k + 1) (-b)`;
* sector `K`: `b < 0`, `-b ≤ 2 a`, `a < -b`;
* the corner sectors: `a > 0, -a ≤ b < a`; `b > 0, -b < a ≤ b`; `a < 0, a < b ≤ -a`;
  `b < 0, b ≤ a, 2 a < b`.

## What is a THEOREM here

* `Bridge.det2_pos` — consecutive directions turn positively.
* `Bridge.sectorsDisjoint` — **the sectors of the bent closure are pairwise disjoint.**

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Bridge

variable {n K : ℕ} {B : GenBraid n K}

/-- The `x` coordinate of strip direction `j`. -/
noncomputable def Xd (B : GenBraid n K) (j : ℕ) : ℝ :=
  if h : j ≤ K then (B.x ⟨j, by omega⟩ - len B / 2) / 2 else len B / 4

lemma dirS_strip {j : ℕ} (hj : j ≤ K) : dirS B j = (Xd B j, -(len B / 2)) := by
  unfold dirS Xd; rw [dif_pos hj, dif_pos hj]

lemma dirS_corner (j : ℕ) (hj : 1 ≤ j) : dirS B (K + j) = cdir j := by
  unfold dirS; rw [dif_neg (by omega), Nat.add_sub_cancel_left]

lemma Xd_mono {j j' : ℕ} (hj : j ≤ j') (hj' : j' ≤ K) : Xd B j ≤ Xd B j' := by
  unfold Xd; rw [dif_pos (by omega), dif_pos hj']
  have := B.x_strictMono.monotone (show (⟨j, by omega⟩ : Fin (K + 1)) ≤ ⟨j', by omega⟩ from hj)
  linarith

lemma Xd_strictMono {j j' : ℕ} (hj : j < j') (hj' : j' ≤ K) : Xd B j < Xd B j' := by
  unfold Xd; rw [dif_pos (by omega), dif_pos hj']
  have := B.x_strictMono (show (⟨j, by omega⟩ : Fin (K + 1)) < ⟨j', by omega⟩ from hj)
  linarith

lemma Xd_zero : Xd B 0 = -(len B / 4) := by
  unfold Xd; rw [dif_pos (Nat.zero_le _)]
  have : B.x ⟨0, by omega⟩ = 0 := B.x_zero
  rw [this]; ring

lemma Xd_K : Xd B K = len B / 4 := by
  unfold Xd; rw [dif_pos le_rfl]
  show (B.x (Fin.last K) - len B / 2) / 2 = len B / 4
  unfold len; ring

variable (hG : Good B)
include hG

/-- **Consecutive directions turn positively.** -/
theorem det2_pos (k : ℕ) (hk : k < K + 5) : 0 < det2 (dirS B k) (angDirNext (K + 5) (dirS B) k) := by
  have hm := len_pos hG
  unfold angDirNext
  by_cases hkK : k < K
  · rw [if_pos (by omega), dirS_strip hkK.le, dirS_strip (show k + 1 ≤ K by omega)]
    have := Xd_strictMono (B := B) (show k < k + 1 by omega) (show k + 1 ≤ K by omega)
    unfold det2; simp only; nlinarith
  · rcases (show k = K ∨ k = K + 1 ∨ k = K + 2 ∨ k = K + 3 ∨ k = K + 4 by omega) with
      rfl | rfl | rfl | rfl | rfl
    · rw [if_pos (by omega), dirS_strip le_rfl, dirS_corner 1 le_rfl, Xd_K]
      unfold det2 cdir; simp only; linarith
    · rw [if_pos (by omega), dirS_corner 1 le_rfl, show K + 1 + 1 = K + 2 by ring,
        dirS_corner 2 (by norm_num)]
      unfold det2 cdir; norm_num
    · rw [if_pos (by omega), dirS_corner 2 (by norm_num), show K + 2 + 1 = K + 3 by ring,
        dirS_corner 3 (by norm_num)]
      unfold det2 cdir; norm_num
    · rw [if_pos (by omega), dirS_corner 3 (by norm_num), show K + 3 + 1 = K + 4 by ring,
        dirS_corner 4 (by norm_num)]
      unfold det2 cdir; norm_num
    · rw [if_neg (by omega), dirS_corner 4 (by norm_num), dirS_strip (Nat.zero_le _), Xd_zero]
      unfold det2 cdir; simp only; linarith

/-- The region of sector `k`. -/
def Region (B : GenBraid n K) (k : ℕ) (v : ℝ × ℝ) : Prop :=
  if k < K then v.2 < 0 ∧ Xd B k * (-v.2) ≤ v.1 * (len B / 2) ∧
    v.1 * (len B / 2) < Xd B (k + 1) * (-v.2)
  else if k = K then v.2 < 0 ∧ -v.2 ≤ 2 * v.1 ∧ v.1 < -v.2
  else if k = K + 1 then 0 < v.1 ∧ -v.1 ≤ v.2 ∧ v.2 < v.1
  else if k = K + 2 then 0 < v.2 ∧ -v.2 < v.1 ∧ v.1 ≤ v.2
  else if k = K + 3 then v.1 < 0 ∧ v.1 < v.2 ∧ v.2 ≤ -v.1
  else v.2 < 0 ∧ v.2 ≤ v.1 ∧ 2 * v.1 < v.2

/-- **Every point of the half-open sector `k` lies in its region.** -/
theorem region (k : ℕ) (hk : k < K + 5) {α β : ℝ} (hα : 0 < α) (hβ : 0 ≤ β) :
    Region B k (α • dirS B k + β • angDirNext (K + 5) (dirS B) k) := by
  have hm := len_pos hG
  unfold angDirNext
  by_cases hkK : k < K
  · rw [if_pos (by omega), dirS_strip hkK.le, dirS_strip (show k + 1 ≤ K by omega)]
    have := Xd_strictMono (B := B) (show k < k + 1 by omega) (show k + 1 ≤ K by omega)
    unfold Region; rw [if_pos hkK]
    simp only [Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
    refine ⟨by nlinarith, ?_, ?_⟩
    · nlinarith [mul_nonneg (mul_nonneg hβ hm.le) (sub_nonneg.2 this.le)]
    · nlinarith [mul_pos (mul_pos hα hm) (sub_pos.2 this)]
  · rcases (show k = K ∨ k = K + 1 ∨ k = K + 2 ∨ k = K + 3 ∨ k = K + 4 by omega) with
      rfl | rfl | rfl | rfl | rfl
    · rw [if_pos (by omega), dirS_strip le_rfl, dirS_corner 1 le_rfl, Xd_K]
      unfold Region
      simp only [cdir, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
      split_ifs <;> first | (exfalso; omega) | (refine ⟨?_, ?_, ?_⟩ <;> nlinarith)
    · rw [if_pos (by omega), dirS_corner 1 le_rfl, show K + 1 + 1 = K + 2 by ring,
        dirS_corner 2 (by norm_num)]
      unfold Region
      simp only [cdir, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
      split_ifs <;> first | (exfalso; omega) | (refine ⟨?_, ?_, ?_⟩ <;> nlinarith)
    · rw [if_pos (by omega), dirS_corner 2 (by norm_num), show K + 2 + 1 = K + 3 by ring,
        dirS_corner 3 (by norm_num)]
      unfold Region
      simp only [cdir, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
      split_ifs <;> first | (exfalso; omega) | (refine ⟨?_, ?_, ?_⟩ <;> nlinarith)
    · rw [if_pos (by omega), dirS_corner 3 (by norm_num), show K + 3 + 1 = K + 4 by ring,
        dirS_corner 4 (by norm_num)]
      unfold Region
      simp only [cdir, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
      split_ifs <;> first | (exfalso; omega) | (refine ⟨?_, ?_, ?_⟩ <;> nlinarith)
    · rw [if_neg (by omega), dirS_corner 4 (by norm_num), dirS_strip (Nat.zero_le _), Xd_zero]
      unfold Region
      simp only [cdir, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
      split_ifs <;> first | (exfalso; omega) | (refine ⟨?_, ?_, ?_⟩ <;> nlinarith)

omit hG in
/-- A point of a strip region has ratio `a / (-b)` in `[-1/2, 1/2)`. -/
lemma strip_bounds (hm : 0 < len B) {j : ℕ} (hj : j < K) {a b : ℝ} (h1 : b < 0)
    (h2 : Xd B j * (-b) ≤ a * (len B / 2)) (h3 : a * (len B / 2) < Xd B (j + 1) * (-b)) :
    b ≤ 2 * a ∧ 2 * a < -b := by
  have l := Xd_zero (B := B) ▸ Xd_mono (B := B) (Nat.zero_le j) hj.le
  have u := Xd_K (B := B) ▸ Xd_mono (B := B) (show j + 1 ≤ K by omega) le_rfl
  have e1 : -(len B / 4) * (-b) ≤ Xd B j * (-b) := mul_le_mul_of_nonneg_right l (by linarith)
  have e2 : Xd B (j + 1) * (-b) ≤ len B / 4 * (-b) := mul_le_mul_of_nonneg_right u (by linarith)
  constructor <;> nlinarith

omit hG in
/-- Two strip regions are disjoint. -/
lemma strip_strip {j j' : ℕ} (hjj : j < j') (hj' : j' < K) {a b : ℝ} (h1 : b < 0)
    (h3 : a * (len B / 2) < Xd B (j + 1) * (-b)) (h2' : Xd B j' * (-b) ≤ a * (len B / 2)) :
    False := by
  have := mul_le_mul_of_nonneg_right (Xd_mono (B := B) (show j + 1 ≤ j' by omega) hj'.le)
    (show 0 ≤ -b by linarith)
  linarith

/-- **The regions of distinct sectors are disjoint.** -/
theorem region_unique {k k' : ℕ} (hk : k < K + 5) (hk' : k' < K + 5) {v : ℝ × ℝ}
    (h : Region B k v) (h' : Region B k' v) : k = k' := by
  have hm := len_pos hG
  obtain ⟨a, b⟩ := v
  by_contra hne
  unfold Region at h h'
  simp only at h h'
  split_ifs at h with c1 c2 c3 c4 c5 <;> obtain ⟨h1, h2, h3⟩ := h <;>
    split_ifs at h' with d1 d2 d3 d4 d5 <;> obtain ⟨h1', h2', h3'⟩ := h'
  all_goals first
    | omega
    | (rcases Nat.lt_or_gt_of_ne hne with hl | hl
       · exact strip_strip hl d1 h1 h3 h2'
       · exact strip_strip hl c1 h1 h3' h2)
    | (have := strip_bounds hm c1 h1 h2 h3; linarith)
    | (have := strip_bounds hm d1 h1' h2' h3'; linarith)
    | linarith

/-- **The sectors of the bent closure are pairwise disjoint.** -/
theorem sectorsDisjoint : SectorsDisjoint (K + 5) (dirS B) := by
  intro k k' hk hk' α β α' β' hα hβ hα' hβ' h
  have r := region hG k hk hα hβ
  have r' := region hG k' hk' hα' hβ'
  rw [h] at r
  exact region_unique hG hk hk' r r'

end Bridge

end QOU.MathlibExt.PL
