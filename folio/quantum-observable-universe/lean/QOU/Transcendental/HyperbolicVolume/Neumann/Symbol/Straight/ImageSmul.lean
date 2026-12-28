import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Equivariant

/-!
# The image of a straight triangle under the group

Archimedean step: T3 straightPt_smul_mem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **Every point of the straight triangle on the image vertices** is the image of a point of the straight triangle on the vertices. -/
theorem straightPt_smul_mem (g : SL2) {v v' : Fin 3 → Fin 3 → ℝ} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (h : ∀ i, hermAct (ent g) (hermVec (v i)) = w i • hermVec (v' i)) (hr : ∀ q ∈ corner ℝ 2, 0 < rad v q) :
    ∀ r ∈ corner ℝ 2, 0 < rad v' r ∧ ∃ q ∈ corner ℝ 2, straightPt v' r = toSL2C g • straightPt v q := fun r hrr => by
  obtain ⟨hD, hs⟩ := smul_straightPt g hw h
  have h0 := hrr.1 0
  have h1 := hrr.1 1
  have h2 := hrr.2
  rw [Fin.sum_univ_two] at h2
  have w0 := hw 0; have w1 := hw 1; have w2 := hw 2
  -- the inverse change of the parameters
  let D := (1 - r 0 - r 1) / w 0 + r 0 / w 1 + r 1 / w 2
  have a0 : 0 ≤ (1 - r 0 - r 1) / w 0 := div_nonneg (by linarith) w0.le
  have a1 : 0 ≤ r 0 / w 1 := div_nonneg h0 w1.le
  have a2 : 0 ≤ r 1 / w 2 := div_nonneg h1 w2.le
  have hDp : 0 < D := by
    rcases (add_nonneg (add_nonneg a0 a1) a2).lt_or_eq with h | h
    · exact h
    · have b0 : (1 - r 0 - r 1) / w 0 = 0 := by linarith
      have b1 : r 0 / w 1 = 0 := by linarith
      have b2 : r 1 / w 2 = 0 := by linarith
      rw [div_eq_zero_iff, or_iff_left w0.ne'] at b0
      rw [div_eq_zero_iff, or_iff_left w1.ne'] at b1
      rw [div_eq_zero_iff, or_iff_left w2.ne'] at b2
      linarith
  let q : Fin 2 → ℝ := ![r 0 / w 1 / D, r 1 / w 2 / D]
  have hq : q ∈ corner ℝ 2 := by
    refine ⟨fun j => ?_, ?_⟩
    · fin_cases j
      exacts [div_nonneg a1 hDp.le, div_nonneg a2 hDp.le]
    · rw [Fin.sum_univ_two]
      show r 0 / w 1 / D + r 1 / w 2 / D ≤ 1
      rw [← add_div, div_le_one hDp]
      show _ ≤ (1 - r 0 - r 1) / w 0 + r 0 / w 1 + r 1 / w 2
      linarith
  have hd : projDen w q = 1 / D := by
    show w 0 * (1 - r 0 / w 1 / D - r 1 / w 2 / D) + w 1 * (r 0 / w 1 / D) + w 2 * (r 1 / w 2 / D) = 1 / D
    have e : w 0 * (1 - r 0 / w 1 / D - r 1 / w 2 / D) = (1 - r 0 - r 1) / D := by
      have : w 0 * (D - r 0 / w 1 - r 1 / w 2) = 1 - r 0 - r 1 := by
        rw [show D - r 0 / w 1 - r 1 / w 2 = (1 - r 0 - r 1) / w 0 by show (1 - r 0 - r 1) / w 0 + r 0 / w 1 + r 1 / w 2 - r 0 / w 1 - r 1 / w 2 = _; ring]
        exact mul_div_cancel₀ _ w0.ne'
      rw [← this]; field_simp
    rw [e]; field_simp; ring
  have hp : proj w q = r := by
    funext j
    fin_cases j
    · show w 1 * (r 0 / w 1 / D) / projDen w q = r 0
      rw [hd]; field_simp
    · show w 2 * (r 1 / w 2 / D) / projDen w q = r 1
      rw [hd]; field_simp
  have e := hs q (hD q hq) (hr q hq)
  rw [hp] at e
  have hpos : 0 < (toSL2C g • straightPt v q) 2 := by
    have hm : straightPt v q ∈ upperHalfSpace := Real.sqrt_pos.2 (hr q hq)
    obtain ⟨y, hy⟩ := exists_coordPt hm
    have hk : toSL2C g • coordPt y = coordPt (smulH g y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g y)
    rw [← hy, hk]
    exact coordPt_mem _
  rw [e] at hpos
  exact ⟨Real.sqrt_pos.1 hpos, q, hq, e.symm⟩

end QOU.HyperbolicVolume.Neumann
