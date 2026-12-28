import QOU.Core.WordPolygon
import QOU.Transcendental.PillowSolid.BridgeSpace
import QOU.Transcendental.PillowSolid.CornerCoord
import QOU.Transcendental.PillowSolid.CornerValues

/-!
# The strands of a word in the middle

* `Word.strand_middle`: between the start and the end the four strands go along the edges of the polygon `Word.edges`, multiplied by `1/2`.

Archimedean step: T3 `Word.strand_middle`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open Set QOU.Core.SimplexGluing QOU.Core.PolygonMoves

/-- **The strands between the start and the end.** -/
theorem strand_middle {n : ℕ} (w : Word n) (i : Fin (n + 1)) (j : Fin 4) {k : ℕ} (hk : k < 4) {u : ℝ} (u0 : 0 ≤ u) (u1 : u ≤ 1)
    (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)) (ht : ((n : ℝ) + 1) * x.1.2 = i.val + (k + u) / 4)
    (hx : x.1.1 = slideStrand (w.letter i) (4 * i.val + 1) ((k + u) / 4) j)
    (hs : ¬(i.val = 0 ∧ k = 0)) (he : ¬(i.val = n ∧ k = 3 ∧ 0 < u)) :
    ∃ X : Fin 3 → ℝ, bridgeSpace (4 * n + 3) (w.letter (Fin.last n)) x = (X : OnePoint (Fin 3 → ℝ)) ∧
      (2 : ℝ) • X = pt ℝ (w.vertex i j k) + u • (pt ℝ (w.vertex i j (k + 1)) - pt ℝ (w.vertex i j k)) := by
  have i0 : (0 : ℝ) ≤ i.val := Nat.cast_nonneg _
  have iN : (i.val : ℝ) ≤ n := Nat.cast_le.2 (Nat.lt_succ_iff.1 i.isLt)
  have hτ : (4 * (n : ℝ) + 3 + 1) * x.1.2 = 4 * i.val + k + u := by linear_combination 4 * ht
  have hσ : (4 * (n : ℝ) + 3 + 1) * (1 - x.1.2) = 4 * n + 4 - (4 * i.val + k + u) := by linear_combination -4 * ht
  obtain ⟨c, d, hc, hd, hcd, h1, m1, m2⟩ := slide_values i0 u0 u1 hk
  have hz := pillowCoord_slideStrand (w.letter i) hc hd hcd h1 j
  rw [← hx] at hz
  have t1 : 1 ≤ 4 * (i.val : ℝ) + k + u := by
    have : 1 ≤ 4 * i.val + k := by omega
    have : ((1 : ℕ) : ℝ) ≤ ((4 * i.val + k : ℕ) : ℝ) := Nat.cast_le.2 this
    push_cast at this; linarith
  have t2 : 4 * (i.val : ℝ) + k + u ≤ 4 * n + 3 := by
    by_cases hu : 0 < u
    · have : 4 * i.val + k + 1 ≤ 4 * n + 3 := by
        have := i.isLt
        have he' : ¬(i.val = n ∧ k = 3) := fun h => he ⟨h.1, h.2, hu⟩
        omega
      have : ((4 * i.val + k + 1 : ℕ) : ℝ) ≤ ((4 * n + 3 : ℕ) : ℝ) := Nat.cast_le.2 this
      push_cast at this; linarith
    · have : 4 * i.val + k ≤ 4 * n + 3 := by have := i.isLt; omega
      have : ((4 * i.val + k : ℕ) : ℝ) ≤ ((4 * n + 3 : ℕ) : ℝ) := Nat.cast_le.2 this
      push_cast at this; linarith
  refine ⟨_, by unfold bridgeSpace; rw [hτ, if_pos t2, max_eq_left (by linarith)], ?_⟩
  have v0 : endVertex n i.val j k = crossVertex i.val j k := by
    unfold endVertex; rw [if_neg hs, if_neg (by omega)]
  have v1 : u • (pt ℝ (w.vertex i j (k + 1)) - pt ℝ (w.vertex i j k)) =
      u • (pt ℝ (flipPt (w.letter i) (crossVertex i.val j (k + 1))) - pt ℝ (flipPt (w.letter i) (crossVertex i.val j k))) := by
    rcases u0.eq_or_lt with h | h
    · rw [← h, zero_smul, zero_smul]
    · unfold vertex
      rw [v0]
      unfold endVertex
      rw [if_neg (by omega), if_neg fun h' => he ⟨h'.1, by omega, h⟩]
  rw [v1, vertex, v0]
  set τ : ℝ := 4 * (i.val : ℝ) + k + u with τdef
  have m3 : τ * (1 - d) = τ - τ * d := by ring
  unfold solidMap
  rw [hz]
  interval_cases k
  · change τ * c = 4 * (i.val : ℝ) + u at m1
    change τ * d = 4 * (i.val : ℝ) + u at m2
    cases w.letter i <;> funext m <;> fin_cases j <;> fin_cases m <;>
      simp [cornerCoord, flipPt, crossVertex, pt, m1, m2, m3, τdef] <;> ring
  · change τ * c = (4 * (i.val : ℝ) + 1) * (1 - u) at m1
    change τ * d = (4 * (i.val : ℝ) + 1) * (1 - u) + u * (2 * i.val + 1) at m2
    cases w.letter i <;> funext m <;> fin_cases j <;> fin_cases m <;>
      simp [cornerCoord, flipPt, crossVertex, pt, m1, m2, m3, τdef] <;> ring
  · change τ * c = -(u * (4 * (i.val : ℝ) + 3)) at m1
    change τ * d = (1 - u) * (2 * (i.val : ℝ) + 1) + u * (4 * i.val + 3) at m2
    cases w.letter i <;> funext m <;> fin_cases j <;> fin_cases m <;>
      simp [cornerCoord, flipPt, crossVertex, pt, m1, m2, m3, τdef] <;> ring
  · change τ * c = -(4 * (i.val : ℝ) + 3 + u) at m1
    change τ * d = 4 * (i.val : ℝ) + 3 + u at m2
    cases w.letter i <;> funext m <;> fin_cases j <;> fin_cases m <;>
      simp [cornerCoord, flipPt, crossVertex, pt, m1, m2, m3, τdef] <;> ring

end QOU.Core.OctahedralGluing.Word
