import QOU.Core.WordPolygon
import QOU.Transcendental.PillowSolid.BridgeSpace
import QOU.Transcendental.PillowSolid.CornerCoord
import QOU.Transcendental.PillowSolid.CornerValues

/-!
# The strands of a word at the start

* `Word.strand_start`: near the centre of space the four strands go along the first edges of the polygon `Word.edges`, multiplied by `1/2`.

Archimedean step: T3 `Word.strand_start`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open Set QOU.Core.SimplexGluing QOU.Core.PolygonMoves

/-- **The first edges of the strands.** -/
theorem strand_start {n : ℕ} (w : Word n) (i : Fin (n + 1)) (j : Fin 4) {k : ℕ} (hk : k < 4) {u : ℝ} (u0 : 0 ≤ u) (u1 : u ≤ 1)
    (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)) (ht : ((n : ℝ) + 1) * x.1.2 = i.val + (k + u) / 4)
    (hx : x.1.1 = slideStrand (w.letter i) (4 * i.val + 1) ((k + u) / 4) j) (hs : i.val = 0 ∧ k = 0) :
    ∃ X : Fin 3 → ℝ, bridgeSpace (4 * n + 3) (w.letter (Fin.last n)) x = (X : OnePoint (Fin 3 → ℝ)) ∧
      (2 : ℝ) • X = pt ℝ (w.vertex i j k) + u • (pt ℝ (w.vertex i j (k + 1)) - pt ℝ (w.vertex i j k)) := by
  have i0 : (0 : ℝ) ≤ i.val := Nat.cast_nonneg _
  have iN : (i.val : ℝ) ≤ n := Nat.cast_le.2 (Nat.lt_succ_iff.1 i.isLt)
  have hτ : (4 * (n : ℝ) + 3 + 1) * x.1.2 = 4 * i.val + k + u := by linear_combination 4 * ht
  have hσ : (4 * (n : ℝ) + 3 + 1) * (1 - x.1.2) = 4 * n + 4 - (4 * i.val + k + u) := by linear_combination -4 * ht
  obtain ⟨c, d, hc, hd, hcd, h1, m1, m2⟩ := slide_values i0 u0 u1 hk
  have hz := pillowCoord_slideStrand (w.letter i) hc hd hcd h1 j
  rw [← hx] at hz
  obtain ⟨hi, rfl⟩ := hs
  have hb : w.letter i = false := by rw [show i = 0 from Fin.ext hi]; exact w.first
  rw [hi, Nat.cast_zero, mul_zero] at hτ
  rw [hb, if_neg Bool.false_ne_true] at hz
  have τ1 : (4 * (n : ℝ) + 3 + 1) * x.1.2 = u := by rw [hτ]; push_cast; ring
  have c1 : c = 1 ∧ d = 1 := by
    have e1 : 4 * ((((0 : ℕ) : ℝ) + u) / 4) - 1 = u - 1 := by push_cast; ring
    have e2 : 4 * ((((0 : ℕ) : ℝ) + u) / 4) - 2 = u - 2 := by push_cast; ring
    rw [← hc, ← hd, hi]
    unfold slideP slideR slideU slideV
    rw [e1, e2, min_eq_right (by linarith), max_eq_left (by linarith), min_eq_right (by linarith), max_eq_left (by linarith)]
    norm_num
  refine ⟨_, by unfold bridgeSpace; rw [τ1, if_pos (by linarith [Nat.cast_nonneg (α := ℝ) n]), max_eq_right (by linarith)], ?_⟩
  unfold solidMap
  rw [hz, c1.1, c1.2]
  funext m
  fin_cases j <;> fin_cases m <;> simp [vertex, hb, hi, flipPt, endVertex, crossVertex, cornerCoord, pt] <;> ring

end QOU.Core.OctahedralGluing.Word
