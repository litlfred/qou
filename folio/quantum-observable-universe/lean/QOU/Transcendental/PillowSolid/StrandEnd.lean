import QOU.Core.WordPolygon
import QOU.Transcendental.PillowSolid.BridgeSpace
import QOU.Transcendental.PillowSolid.CornerCoord
import QOU.Transcendental.PillowSolid.CornerValues

/-!
# The strands of a word at the end

* `Word.strand_end`: at the end the four strands go along the last edges of the polygon `Word.edges`, multiplied by `1/2`, to two points on an axis.

Archimedean step: T3 `Word.strand_end`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing.Word

open Set QOU.Core.SimplexGluing QOU.Core.PolygonMoves

/-- **The last edges of the strands.** -/
theorem strand_end {n : ℕ} (w : Word n) (i : Fin (n + 1)) (j : Fin 4) {k : ℕ} (hk : k < 4) {u : ℝ} (u0 : 0 ≤ u) (u1 : u ≤ 1)
    (x : Under fun _ : Pillowcase ℝ => (1 : ℝ)) (ht : ((n : ℝ) + 1) * x.1.2 = i.val + (k + u) / 4)
    (hx : x.1.1 = slideStrand (w.letter i) (4 * i.val + 1) ((k + u) / 4) j) (he : i.val = n ∧ k = 3 ∧ 0 < u) :
    ∃ X : Fin 3 → ℝ, bridgeSpace (4 * n + 3) (w.letter (Fin.last n)) x = (X : OnePoint (Fin 3 → ℝ)) ∧
      (2 : ℝ) • X = pt ℝ (w.vertex i j k) + u • (pt ℝ (w.vertex i j (k + 1)) - pt ℝ (w.vertex i j k)) := by
  have i0 : (0 : ℝ) ≤ i.val := Nat.cast_nonneg _
  have iN : (i.val : ℝ) ≤ n := Nat.cast_le.2 (Nat.lt_succ_iff.1 i.isLt)
  have hτ : (4 * (n : ℝ) + 3 + 1) * x.1.2 = 4 * i.val + k + u := by linear_combination 4 * ht
  have hσ : (4 * (n : ℝ) + 3 + 1) * (1 - x.1.2) = 4 * n + 4 - (4 * i.val + k + u) := by linear_combination -4 * ht
  obtain ⟨c, d, hc, hd, hcd, h1, m1, m2⟩ := slide_values i0 u0 u1 hk
  have hz := pillowCoord_slideStrand (w.letter i) hc hd hcd h1 j
  rw [← hx] at hz
  obtain ⟨hi, rfl, up⟩ := he
  have hl : w.letter (Fin.last n) = w.letter i := congrArg w.letter (Fin.ext hi.symm)
  have hi' : (i.val : ℝ) = n := congrArg _ hi
  have σ1 : (4 * (n : ℝ) + 3 + 1) * (1 - x.1.2) = 1 - u := by rw [hσ, hi']; push_cast; ring
  have τ1 : ¬(4 * (n : ℝ) + 3 + 1) * x.1.2 ≤ 4 * n + 3 := by rw [hτ, hi']; push_cast; linarith
  have L0 : 0 < 4 * (n : ℝ) + 3 := by positivity
  have c1 : c = -1 ∧ d = 1 := by
    have p : 0 < 4 * (i.val : ℝ) + ((3 : ℕ) : ℝ) + u := by push_cast; linarith
    constructor
    · refine mul_left_cancel₀ p.ne' (m1.trans ?_)
      change -(4 * (i.val : ℝ) + 3 + u) = _
      push_cast; ring
    · refine mul_left_cancel₀ p.ne' (m2.trans ?_)
      change 4 * (i.val : ℝ) + 3 + u = _
      push_cast; ring
  let a : ℝ := (1 - u) / (2 - (1 - u)) ^ 2
  let b : ℝ := 1 / (2 - (1 - u))
  have q0 : 0 < 2 - (1 - u) := by linarith
  have b0 : 0 < b := one_div_pos.2 q0
  have a0 : 0 ≤ a := div_nonneg (by linarith) (pow_pos q0 2).le
  have ab : a ≤ b := by
    change (1 - u) / (2 - (1 - u)) ^ 2 ≤ 1 / (2 - (1 - u))
    rw [div_le_div_iff₀ (pow_pos q0 2) q0]; nlinarith
  have fa : (4 * (n : ℝ) + 3) / b ^ 2 * a = (4 * n + 3) * (1 - u) := by simp only [a, b]; field_simp
  have fb : (4 * (n : ℝ) + 3) / b ^ 2 * b = (4 * n + 3) * (1 + u) := by simp only [b]; field_simp; ring
  -- the point before the inversion
  let Y : Fin 3 → ℝ := if w.letter i then ![b * ![1, -1, -1, 1] j, a * ![1, 1, -1, -1] j, 0] else ![a * ![1, 1, -1, -1] j, b * ![1, -1, -1, 1] j, 0]
  have hY : endMap (w.letter (Fin.last n)) (1 - u) x.1.1 = Y := by
    rw [hl]
    unfold endMap
    simp only [Y]
    rw [c1.1, c1.2] at hz
    cases hb : w.letter i
    · rw [hb, if_neg Bool.false_ne_true] at hz
      rw [if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]
      change solidMap a b _ = _
      unfold solidMap
      rw [hz]
      funext m
      fin_cases j <;> fin_cases m <;> simp [cornerCoord]
    · rw [hb, if_pos rfl] at hz
      rw [if_pos rfl, if_pos rfl]
      change swapSpace (solidMap a b _) = _
      unfold solidMap
      rw [pillowCoord_props.2.2.2.2.2.2.1, hz]
      funext m
      fin_cases j <;> fin_cases m <;> simp [cornerCoord, swapSpace]
  have hN : solidNorm Y = b := by
    unfold solidNorm
    simp only [Y]
    cases w.letter i <;> fin_cases j <;> simp [abs_of_pos b0, abs_of_nonneg a0, ab]
  refine ⟨((4 * n + 3) / solidNorm Y ^ 2) • Y, ?_, ?_⟩
  · unfold bridgeSpace
    rw [if_neg τ1, σ1, hY]
    unfold invPoint
    rw [if_neg (by rw [hN]; exact b0.ne')]
  · rw [hN]
    have g1 : ∀ s : ℝ, 2 * ((4 * (n : ℝ) + 3) / b ^ 2 * (b * s)) = 2 * ((4 * n + 3) * (1 + u)) * s := fun s => by rw [← fb]; ring
    have g2 : ∀ s : ℝ, 2 * ((4 * (n : ℝ) + 3) / b ^ 2 * (a * s)) = 2 * ((4 * n + 3) * (1 - u)) * s := fun s => by rw [← fa]; ring
    have n3 : ¬(i.val = 0 ∧ 3 = 0) := by omega
    have n4 : ¬(i.val = 0 ∧ 3 + 1 = 0) := by omega
    have n5 : ¬(i.val = n ∧ 3 = 4) := by omega
    have v3 : endVertex n i.val j 3 = crossVertex i.val j 3 := by unfold endVertex; rw [if_neg n3, if_neg n5]
    have v4 : endVertex n i.val j (3 + 1) = ((16 * n + 12) * (![1, -1, -1, 1] : Fin 4 → ℤ) j, 0, 0) := by unfold endVertex; rw [if_neg n4, if_pos ⟨hi, rfl⟩]
    unfold vertex
    rw [v3, v4]
    funext m
    simp only [Y]
    cases w.letter i
    · fin_cases m
      · change 2 * (_ * (a * _)) = _
        rw [g2]
        fin_cases j <;> simp [flipPt, crossVertex, pt, hi] <;> ring
      · change 2 * (_ * (b * _)) = _
        rw [g1]
        fin_cases j <;> simp [flipPt, crossVertex, pt, hi] <;> ring
      · fin_cases j <;> simp [flipPt, crossVertex, pt]
    · fin_cases m
      · change 2 * (_ * (b * _)) = _
        rw [g1]
        fin_cases j <;> simp [flipPt, crossVertex, pt, hi] <;> ring
      · change 2 * (_ * (a * _)) = _
        rw [g2]
        fin_cases j <;> simp [flipPt, crossVertex, pt, hi] <;> ring
      · fin_cases j <;> simp [flipPt, crossVertex, pt]

end QOU.Core.OctahedralGluing.Word
