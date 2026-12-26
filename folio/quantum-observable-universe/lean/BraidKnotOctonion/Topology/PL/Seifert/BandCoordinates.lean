/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.NestedCones

set_option autoImplicit false

/-!
# The twisted band of a crossing, in coordinates

`Crossings n m`: `m` crossings between neighbouring levels of `n`, with signs. For the crossing `s` between the levels `g` and `g + 1` there
is a **band** with a half twist, of six triangles on eight vertices (`loc`, `bandTri`): the points of the two rims at `x = s, s + 1/2, s + 1`,
and the two points over the middle of the crossing at the heights `1` and `-1`.

`exists_coef`: a point of a triangle of the band in these coordinates. `coef_unique`: the band is embedded.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.Seifert

open Set
open GeomBraid (lvl one_le_lvl lvl_injective)

/-- `m` bands between levels, with signs. A band either joins neighbouring levels, with the middle of its two edges at the heights `± 1`, or it
joins any two levels and runs above the plane of the rims, with the middle of its two edges at the heights `z ± 1`, `z > 1`. -/
structure Crossings (n m : ℕ) where
  /-- The lower level. -/
  g : Fin m → ℕ
  /-- The upper level. -/
  h : Fin m → ℕ
  hgh : ∀ s, g s < h s
  hh : ∀ s, h s < n
  /-- The sign. -/
  sg : Fin m → ℝ
  hsg : ∀ s, sg s = 1 ∨ sg s = -1
  /-- The mean height of the two edges over the middle. -/
  z : Fin m → ℝ
  hz : ∀ s, (z s = 0 ∧ h s = g s + 1) ∨ 1 < z s

variable {n m : ℕ} (D : Crossings n m)

namespace Crossings

/-- The first level of a crossing. -/
def lo (s : Fin m) : Fin n := ⟨D.g s, (D.hgh s).trans (D.hh s)⟩

/-- The second level of a crossing. -/
def hi (s : Fin m) : Fin n := ⟨D.h s, D.hh s⟩

/-- The column `2 s + j`. -/
def col (s : Fin m) (j : Fin 3) : Fin (2 * m + 5) := ⟨2 * s.val + j.val, by omega⟩

/-- The eight vertices of the band of a crossing. -/
def loc (s : Fin m) : Fin 8 → V n m :=
  ![rim (D.lo s) (col s 0), rim (D.lo s) (col s 1), rim (D.lo s) (col s 2), rim (D.hi s) (col s 0), rim (D.hi s) (col s 1),
    rim (D.hi s) (col s 2), mid s false, mid s true]

/-- The six triangles of a band. -/
def bt : Fin 6 → Fin 3 → Fin 8 := ![![0, 6, 1], ![1, 6, 7], ![1, 7, 2], ![6, 5, 4], ![6, 4, 7], ![7, 4, 3]]

/-- The triangles of the bands. -/
def bandTri (s : Fin m) (i : Fin 6) (k : Fin 3) : V n m := D.loc s (bt i k)

/-- The two points over the middle of a crossing. -/
noncomputable def midPt (x : Fin m × Bool) : Fin 3 → ℝ :=
  ![(x.1.val : ℝ) + 1 / 2, -((D.g x.1 : ℝ) + 1) - ((D.h x.1 : ℝ) - D.g x.1) * (1 / 2), D.z x.1 + D.sg x.1 * (if x.2 then -1 else 1)]

/-- The positions of all vertices. -/
noncomputable def pos : V n m → Fin 3 → ℝ := posOf D.midPt

/-- The coordinates in the slab of a crossing. -/
noncomputable def X : Fin 8 → ℝ := ![0, 1 / 2, 1, 0, 1 / 2, 1, 1 / 2, 1 / 2]
/-- The second coordinate. -/
noncomputable def Y : Fin 8 → ℝ := ![0, 0, 0, 1, 1, 1, 1 / 2, 1 / 2]
/-- The third coordinate. -/
noncomputable def Z : Fin 8 → ℝ := ![0, 0, 0, 0, 0, 0, 1, -1]
/-- One over the middle. -/
noncomputable def W : Fin 8 → ℝ := ![0, 0, 0, 0, 0, 0, 1, 1]

lemma col_succ (s : Fin m) : col s 0 + 1 = col s 1 ∧ col s 1 + 1 = col s 2 := by
  have h := s.isLt
  constructor <;> refine Fin.ext ?_ <;> rw [Fin.val_add_one_of_lt' (by simp [col]; omega)] <;> simp [col]

lemma rimPt_col (l : Fin n) (s : Fin m) (j : Fin 3) : rimPt (m := m) l (col s j) = ![(s.val : ℝ) + j.val / 2, -lvl l, 0] := by
  have hs := s.isLt
  have hj := j.isLt
  unfold rimPt
  by_cases h : (col s j).val < 2 * m
  · rw [(flat n m).pt_strip l h, GenBraid.xlerp_zero, GenBraid.lerpYZ_zero]
    simp only [flat, col, Fin.castSucc_mk]
    push_cast
    congr 1; ring
  · rw [(flat n m).pt_arc l h]
    have e1 : (flat n m).x (Fin.last (2 * m)) = m := by simp [flat]
    have e3 : (col s j).val = 2 * m := by simp only [col] at h ⊢; omega
    have e4 : (s.val : ℝ) + j.val / 2 = m := by
      have : (2 * s.val + j.val : ℝ) = 2 * m := by exact_mod_cast e3
      linarith
    rw [e1, e3, e4, Nat.sub_self]
    simp [GeomBraid.closureRect, flat]

lemma pos_loc (s : Fin m) (j : Fin 8) :
    D.pos (D.loc s j) = ![(s.val : ℝ) + X j, -((D.g s : ℝ) + 1) - ((D.h s : ℝ) - D.g s) * Y j, D.z s * W j + D.sg s * Z j] := by
  have h1 : lvl (D.lo s) = (D.g s : ℝ) + 1 := rfl
  have h2 : lvl (D.hi s) = (D.h s : ℝ) + 1 := rfl
  have e : ∀ {l : Fin n} {j : Fin 3}, D.pos (rim l (col s j)) = ![(s.val : ℝ) + j.val / 2, -lvl l, 0] := fun {l j} => rimPt_col l s j
  have e' : ∀ b, D.pos (mid s b) = D.midPt (s, b) := fun _ => rfl
  have v : ∀ {a b c a' b' c' : ℝ}, a = a' → b = b' → c = c' → ![a, b, c] = ![a', b', c'] := by rintro _ _ _ _ _ _ rfl rfl rfl; rfl
  fin_cases j
  · exact e.trans (v (by simp [X]) (by simp [Y, h1]) (by simp [Z, W]))
  · exact e.trans (v (by simp [X]) (by simp [Y, h1]) (by simp [Z, W]))
  · exact e.trans (v (by simp [X]) (by simp [Y, h1]) (by simp [Z, W]))
  · exact e.trans (v (by simp [X]) (by simp [Y, h2]; ring) (by simp [Z, W]))
  · exact e.trans (v (by simp [X]) (by simp [Y, h2]; ring) (by simp [Z, W]))
  · exact e.trans (v (by simp [X]) (by simp [Y, h2]; ring) (by simp [Z, W]))
  · exact (e' false).trans (v (by simp [X]) (by simp [Y]) (by simp [Z, W]))
  · exact (e' true).trans (v (by simp [X]) (by simp [Y]) (by simp [Z, W]))

lemma loc_injective (s : Fin m) : Function.Injective (D.loc s) := by
  have h1 : D.lo s ≠ D.hi s := fun e => (D.hgh s).ne (congrArg Fin.val e)
  have h2 : ∀ i j : Fin 3, col s i = col s j → i = j := fun i j e => by
    have := congrArg Fin.val e; simp only [col] at this; exact Fin.ext (by omega)
  have a1 : col s 0 ≠ col s 1 := fun e => absurd (h2 _ _ e) (by decide)
  have a2 : col s 0 ≠ col s 2 := fun e => absurd (h2 _ _ e) (by decide)
  have a3 : col s 1 ≠ col s 2 := fun e => absurd (h2 _ _ e) (by decide)
  intro i j h
  fin_cases i <;> fin_cases j <;>
    first
    | rfl
    | (exfalso; simp [loc, h1, h1.symm, a1, a2, a3, a1.symm, a2.symm, a3.symm] at h)

lemma bandTri_injective (s : Fin m) (i : Fin 6) : Function.Injective (D.bandTri s i) := by
  intro a b h
  have h1 : bt i a = bt i b := D.loc_injective s h
  clear h
  revert i a b; decide

variable {D}

/-- The coefficients of a weight on a band triangle. -/
lemma exists_coef {s : Fin m} {i : Fin 6} {t : V n m → ℝ} (ht : IsBaryOn (Finset.univ.image (D.bandTri s i)) t) :
    ∃ c : Fin 8 → ℝ, (∀ j, 0 ≤ c j) ∧ ∑ j, c j = 1 ∧ (∀ j, (∀ k, bt i k ≠ j) → c j = 0) ∧ (∀ j, c j = t (D.loc s j)) ∧
      realize D.pos t = ![(s.val : ℝ) + ∑ j, c j * X j, -((D.g s : ℝ) + 1) - ((D.h s : ℝ) - D.g s) * ∑ j, c j * Y j,
        D.z s * ∑ j, c j * W j + D.sg s * ∑ j, c j * Z j] := by
  have h0 : ∀ v, v ∉ Finset.univ.image (D.loc s) → t v = 0 := fun v hv => ht.2.2 v fun h => by
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 h
    exact hv (Finset.mem_image_of_mem _ (Finset.mem_univ _))
  have h1 : ∑ j, t (D.loc s j) = 1 := by
    rw [← ht.2.1, ← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (D.loc s))) fun v _ hv => h0 v hv,
      Finset.sum_image fun a _ b _ e => D.loc_injective s e]
  refine ⟨fun j => t (D.loc s j), fun j => ht.1 _, h1, fun j hj => ht.2.2 _ fun h => ?_, fun _ => rfl, ?_⟩
  · obtain ⟨k, -, e⟩ := Finset.mem_image.1 h
    exact hj k (D.loc_injective s e)
  · have e : realize D.pos t = ∑ j, t (D.loc s j) • D.pos (D.loc s j) := by
      unfold realize
      rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.image (D.loc s))) fun v _ hv => by rw [h0 v hv, zero_smul],
        Finset.sum_image fun a _ b _ e => D.loc_injective s e]
    rw [e]
    ext r
    rw [Finset.sum_apply]
    have e0 : ∀ C : ℝ, C = ∑ j, t (D.loc s j) * C := fun C => by rw [← Finset.sum_mul, h1, one_mul]
    fin_cases r <;> simp only [pos_loc, Pi.smul_apply, smul_eq_mul, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    · conv_rhs => rw [e0 (s.val : ℝ), ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    · conv_rhs => rw [e0 (-((D.g s : ℝ) + 1)), Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    · rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring

/-- The zero coefficients of each triangle. -/
lemma coef_zero {c : Fin 8 → ℝ} {i : Fin 6} (h : ∀ j, (∀ k, bt i k ≠ j) → c j = 0) :
    (i = 0 ∧ c 2 = 0 ∧ c 3 = 0 ∧ c 4 = 0 ∧ c 5 = 0 ∧ c 7 = 0) ∨ (i = 1 ∧ c 0 = 0 ∧ c 2 = 0 ∧ c 3 = 0 ∧ c 4 = 0 ∧ c 5 = 0) ∨
    (i = 2 ∧ c 0 = 0 ∧ c 3 = 0 ∧ c 4 = 0 ∧ c 5 = 0 ∧ c 6 = 0) ∨ (i = 3 ∧ c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 ∧ c 3 = 0 ∧ c 7 = 0) ∨
    (i = 4 ∧ c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 ∧ c 3 = 0 ∧ c 5 = 0) ∨ (i = 5 ∧ c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 ∧ c 5 = 0 ∧ c 6 = 0) := by
  fin_cases i
  · exact Or.inl ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩
  · exact Or.inr (Or.inl ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl
      ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl
      ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr
      ⟨rfl, h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)⟩))))

lemma sumX (c : Fin 8 → ℝ) : ∑ j, c j * X j = (c 1 + c 4 + c 6 + c 7) / 2 + c 2 + c 5 := by
  rw [Fin.sum_univ_eight]; simp [X]; ring

lemma sumY (c : Fin 8 → ℝ) : ∑ j, c j * Y j = c 3 + c 4 + c 5 + (c 6 + c 7) / 2 := by
  rw [Fin.sum_univ_eight]; simp [Y]; ring

lemma sumZ (c : Fin 8 → ℝ) : ∑ j, c j * Z j = c 6 - c 7 := by
  rw [Fin.sum_univ_eight]; simp [Z]; ring

lemma sumW (c : Fin 8 → ℝ) : ∑ j, c j * W j = c 6 + c 7 := by
  rw [Fin.sum_univ_eight]; simp [W]

/-- A point of a band is in the lower or in the upper half, and its distance to the rim is given by the middle. -/
lemma sumW_eq {c : Fin 8 → ℝ} {i : Fin 6} (h0 : ∀ j, 0 ≤ c j) (h1 : ∑ j, c j = 1) (hz : ∀ j, (∀ k, bt i k ≠ j) → c j = 0) :
    ∑ j, c j * W j = min (2 * ∑ j, c j * Y j) (2 - 2 * ∑ j, c j * Y j) := by
  rw [sumW, sumY]
  rw [Fin.sum_univ_eight] at h1
  have a0 := h0 0; have a1 := h0 1; have a2 := h0 2; have a3 := h0 3; have a4 := h0 4; have a5 := h0 5; have a6 := h0 6; have a7 := h0 7
  rcases coef_zero hz with ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ |
      ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩ | ⟨-, z1, z2, z3, z4, z5⟩
  iterate 3 rw [min_eq_left (by linarith)]; linarith
  all_goals rw [min_eq_right (by linarith)]; linarith

set_option maxHeartbeats 800000 in
/-- The linear algebra of `coef_unique`. -/
private lemma coef_aux {i i' : Fin 6} {a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 : ℝ}
    (p0 : 0 ≤ a0) (p1 : 0 ≤ a1) (p2 : 0 ≤ a2) (p3 : 0 ≤ a3) (p4 : 0 ≤ a4) (p5 : 0 ≤ a5) (p6 : 0 ≤ a6) (p7 : 0 ≤ a7)
    (q0 : 0 ≤ b0) (q1 : 0 ≤ b1) (q2 : 0 ≤ b2) (q3 : 0 ≤ b3) (q4 : 0 ≤ b4) (q5 : 0 ≤ b5) (q6 : 0 ≤ b6) (q7 : 0 ≤ b7)
    (h1 : a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 = 1) (h1' : b0 + b1 + b2 + b3 + b4 + b5 + b6 + b7 = 1)
    (hX : (a1 + a4 + a6 + a7) / 2 + a2 + a5 = (b1 + b4 + b6 + b7) / 2 + b2 + b5)
    (hY : a3 + a4 + a5 + (a6 + a7) / 2 = b3 + b4 + b5 + (b6 + b7) / 2) (hZ : a6 - a7 = b6 - b7)
    (hz : (i = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a4 = 0 ∧ a5 = 0 ∧ a7 = 0) ∨ (i = 1 ∧ a0 = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a4 = 0 ∧ a5 = 0) ∨
      (i = 2 ∧ a0 = 0 ∧ a3 = 0 ∧ a4 = 0 ∧ a5 = 0 ∧ a6 = 0) ∨ (i = 3 ∧ a0 = 0 ∧ a1 = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a7 = 0) ∨
      (i = 4 ∧ a0 = 0 ∧ a1 = 0 ∧ a2 = 0 ∧ a3 = 0 ∧ a5 = 0) ∨ (i = 5 ∧ a0 = 0 ∧ a1 = 0 ∧ a2 = 0 ∧ a5 = 0 ∧ a6 = 0))
    (hz' : (i' = 0 ∧ b2 = 0 ∧ b3 = 0 ∧ b4 = 0 ∧ b5 = 0 ∧ b7 = 0) ∨ (i' = 1 ∧ b0 = 0 ∧ b2 = 0 ∧ b3 = 0 ∧ b4 = 0 ∧ b5 = 0) ∨
      (i' = 2 ∧ b0 = 0 ∧ b3 = 0 ∧ b4 = 0 ∧ b5 = 0 ∧ b6 = 0) ∨ (i' = 3 ∧ b0 = 0 ∧ b1 = 0 ∧ b2 = 0 ∧ b3 = 0 ∧ b7 = 0) ∨
      (i' = 4 ∧ b0 = 0 ∧ b1 = 0 ∧ b2 = 0 ∧ b3 = 0 ∧ b5 = 0) ∨ (i' = 5 ∧ b0 = 0 ∧ b1 = 0 ∧ b2 = 0 ∧ b5 = 0 ∧ b6 = 0)) :
    a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3 ∧ a4 = b4 ∧ a5 = b5 ∧ a6 = b6 ∧ a7 = b7 := by
  rcases hz with ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ |
      ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ <;>
    rcases hz' with ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ |
      ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ | ⟨-, rfl, rfl, rfl, rfl, rfl⟩ <;>
    simp only [zero_add, add_zero, zero_sub, sub_zero] at h1 h1' hX hY hZ <;>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | rfl | linarith

/-- The band is embedded: the coordinates determine the coefficients. -/
lemma coef_unique {c c' : Fin 8 → ℝ} {i i' : Fin 6} (h0 : ∀ j, 0 ≤ c j) (h0' : ∀ j, 0 ≤ c' j) (h1 : ∑ j, c j = 1)
    (h1' : ∑ j, c' j = 1) (hz : ∀ j, (∀ k, bt i k ≠ j) → c j = 0) (hz' : ∀ j, (∀ k, bt i' k ≠ j) → c' j = 0)
    (hX : ∑ j, c j * X j = ∑ j, c' j * X j) (hY : ∑ j, c j * Y j = ∑ j, c' j * Y j)
    (hZ : ∑ j, c j * Z j = ∑ j, c' j * Z j) : c = c' := by
  rw [sumX, sumX] at hX
  rw [sumY, sumY] at hY
  rw [sumZ, sumZ] at hZ
  rw [Fin.sum_univ_eight] at h1 h1'
  obtain ⟨k0, k1, k2, k3, k4, k5, k6, k7⟩ := coef_aux (h0 0) (h0 1) (h0 2) (h0 3) (h0 4) (h0 5) (h0 6) (h0 7)
    (h0' 0) (h0' 1) (h0' 2) (h0' 3) (h0' 4) (h0' 5) (h0' 6) (h0' 7) h1 h1' hX hY hZ (coef_zero hz) (coef_zero hz')
  funext j
  fin_cases j <;> assumption

end Crossings

end QOU.MathlibExt.PL.Seifert
