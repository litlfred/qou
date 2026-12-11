import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance
import QOU.Core.FiveTwoCollisionAlgebra

/-!
# `collision_eq_arccos`

One link of `QOU.Transcendental.Nuclear.FiveTwoCollisionExact`:
The 5₂ saddle-pair collision, in exact form (bean qou-sdx2, milestone qou-sdx0).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 collision_eq_arccos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real

/-- `√(8√2 − 11)`, the one radical beyond `√2` in the collision. -/
noncomputable def collRadical : ℝ := Real.sqrt (8 * Real.sqrt 2 - 11)

/-- The real root `t*` of the unit cubic at the collision. -/
noncomputable def collT : ℝ := (1 + collRadical) / 2

/-- **`cos φ₀`, exactly**: `(3 − (5 + 4√2)·√(8√2 − 11)) / 4`. -/
noncomputable def collCos : ℝ := 3 / 4 - (5 + 4 * Real.sqrt 2) * collRadical / 4

/-- **`φ₀ = arccos c*`**: the unique collision on the open arc, in closed form. Any zero of `pairDisc`
has `cos φ = c*` (the location, from the exact algebra of `QOU.Core.FiveTwoCollisionAlgebra`), hence
`φ = arccos c*`. -/
theorem collision_eq_arccos {φ : ℝ} (hφ : φ ∈ Set.Ioo 0 π) (hz : pairDisc φ = 0) :
    φ = Real.arccos collCos := by
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  have h11 : (11 : ℝ) ≤ 8 * Real.sqrt 2 := eleven_le_eight_sqrt_two_of hs0 hs
  have hr : collRadical ^ 2 = 8 * Real.sqrt 2 - 11 := Real.sq_sqrt (by linarith)
  have hr0 : 0 ≤ collRadical := Real.sqrt_nonneg _
  have hT : 2 * collT = 1 + collRadical := by unfold collT; ring
  have hC : 4 * collCos = 3 - (5 + 4 * Real.sqrt 2) * collRadical := by unfold collCos; ring
  have hq : collQuartic (realRootPath φ) = 0 := by
    have : pairDisc φ * realRootPath φ ^ 2 * (realRootPath φ - 1) ^ 2
        = collQuartic (realRootPath φ) :=
      pairDisc_mul_eq_collQuartic (unitCubic_realRootPath φ)
    rw [hz] at this
    linarith [this]
  have hW := W_nonneg_of_disc_nonneg (Real.cos_le_one φ) (realRootPath_pos φ)
    (realRootPath_lt_one φ) (unitCubic_realRootPath φ) (by
      have : pairDisc φ = (realRootPath φ - 2 * Real.cos φ) ^ 2
          - 4 * (realRootPath φ ^ 2 - 2 * Real.cos φ * realRootPath φ
            + 2 * Real.cos φ + 1) := rfl
      rw [← this, hz])
  have hh : (1 / 2 : ℝ) ≤ realRootPath φ := by nlinarith [hW, realRootPath_pos φ]
  have hq0 : collQuartic collT = 0 := by
    have := collQuarticG_of hs hr hT
    unfold collQuartic collQuarticG at *; exact this
  have ht : realRootPath φ = collT :=
    strictMonoOn_collQuartic.injOn hh (by show (1 / 2 : ℝ) ≤ collT; linarith [one_le_two_mul_collT hT hr0]) (by rw [hq, hq0])
  have hc := unitCubic_realRootPath φ
  unfold unitCubic at hc
  rw [ht] at hc
  have hrel : 2 * collCos * collT * (collT - 1) = collT ^ 3 + collT - 1 := by
    exact collCos_relation hs hr hT hC
  have hw : collT ^ 2 - collT = 2 * Real.sqrt 2 - 3 := by exact collT_w hr hT
  have key : (Real.cos φ - collCos) * (2 * (2 * Real.sqrt 2 - 3)) = 0 := by
    rw [← hw]; linear_combination (-1 : ℝ) * hc - hrel
  have hcos : Real.cos φ = collCos := by
    rcases mul_eq_zero.mp key with h | h
    · linarith
    · exact absurd (by linarith : 2 * Real.sqrt 2 - 3 = 0) (two_s_sub_three_ne_zero hs0 hs)
  rw [← hcos, Real.arccos_cos hφ.1.le hφ.2.le]

end QOU.QBeta.FiveTwoDeformedSaddle
