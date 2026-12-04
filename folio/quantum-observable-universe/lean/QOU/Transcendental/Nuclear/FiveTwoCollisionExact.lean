import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance

/-!
# The 5₂ saddle-pair collision, in exact form (bean qou-sdx2, milestone qou-sdx0)

`FiveTwoEnvelopeInstance` proves that the complex pair of 5₂ saddles collides
exactly once on the arc `φ ∈ (0, π)` (`exists_collision`, `pairDisc_eq_zero_unique`),
and until now named the place only by a grid value of `cos φ₀`. Here is the exact
form.

The quartic `E t = t⁴ − 2t³ + 7t² − 6t + 1` that `pairDisc` reduces to is a
quadratic in `w = t² − t`: `E = w² + 6w + 1`. So on the collision `w = 2√2 − 3`,
i.e. `t(1 − t) = (√2 − 1)²`, and the branch `t ≥ 1/2` is

    t* = (1 + √(8√2 − 11)) / 2.

The unit cubic `t³ − 2ct² + (2c+1)t − 1 = 0` is linear in `c`, which gives

    cos φ₀ = c* = (3 − (5 + 4√2)·√(8√2 − 11)) / 4,

a root of `16c⁴ − 48c³ + 28c² + 12c − 31` (dihedral Galois group, field
`ℚ(√2, √(8√2 − 11))`). Hence `φ₀ = arccos c*`. Nothing numeric is used.
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real

/-- `√(8√2 − 11)`, the one radical beyond `√2` in the collision. -/
noncomputable def collRadical : ℝ := Real.sqrt (8 * Real.sqrt 2 - 11)

/-- The real root `t*` of the unit cubic at the collision. -/
noncomputable def collT : ℝ := (1 + collRadical) / 2

/-- **`cos φ₀`, exactly**: `(3 − (5 + 4√2)·√(8√2 − 11)) / 4`. -/
noncomputable def collCos : ℝ := 3 / 4 - (5 + 4 * Real.sqrt 2) * collRadical / 4

theorem sqrt_two_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)

theorem eleven_le_eight_sqrt_two : (11 : ℝ) ≤ 8 * Real.sqrt 2 := by
  have h := Real.sqrt_nonneg 2
  nlinarith [sqrt_two_sq]

theorem collRadical_sq : collRadical ^ 2 = 8 * Real.sqrt 2 - 11 :=
  Real.sq_sqrt (by linarith [eleven_le_eight_sqrt_two])

theorem collRadical_nonneg : 0 ≤ collRadical := Real.sqrt_nonneg _

theorem half_le_collT : (1 / 2 : ℝ) ≤ collT := by
  unfold collT; linarith [collRadical_nonneg]

/-- `t*` is a root of the collision quartic. -/
theorem collQuartic_collT : collQuartic collT = 0 := by
  unfold collQuartic collT
  linear_combination 4 * sqrt_two_sq
    + (collRadical ^ 2 / 16 + Real.sqrt 2 / 2 + 11 / 16) * collRadical_sq

/-- `t*(t* − 1) = 2√2 − 3`. -/
theorem collT_w : collT ^ 2 - collT = 2 * Real.sqrt 2 - 3 := by
  unfold collT; linear_combination (1 / 4 : ℝ) * collRadical_sq

/-- The cubic, solved for `c` at `t*`: `2c*·t*(t* − 1) = t*³ + t* − 1`. -/
theorem collCos_relation :
    2 * collCos * collT * (collT - 1) = collT ^ 3 + collT - 1 := by
  unfold collCos collT
  linear_combination (-4 * collRadical) * sqrt_two_sq
    + (-(collRadical * Real.sqrt 2) / 2 - 3 * collRadical / 4) * collRadical_sq

theorem collT_w_ne_zero : 2 * Real.sqrt 2 - 3 ≠ 0 := by
  have h := Real.sqrt_nonneg 2
  nlinarith [sqrt_two_sq]

/-- **The collision, located exactly.** Any zero of `pairDisc` has `cos φ = c*`. -/
theorem cos_eq_collCos_of_pairDisc_eq_zero {φ : ℝ}
    (hz : pairDisc φ = 0) : Real.cos φ = collCos := by
  have hq : collQuartic (realRootPath φ) = 0 := by
    have := pairDisc_mul_eq_collQuartic φ
    rw [hz] at this
    linarith [this]
  have hW := W_nonneg_of_disc_nonneg (Real.cos_le_one φ) (realRootPath_pos φ)
    (realRootPath_lt_one φ) (unitCubic_realRootPath φ) (by
      have : pairDisc φ = (realRootPath φ - 2 * Real.cos φ) ^ 2
          - 4 * (realRootPath φ ^ 2 - 2 * Real.cos φ * realRootPath φ
            + 2 * Real.cos φ + 1) := rfl
      rw [← this, hz])
  have hh : (1 / 2 : ℝ) ≤ realRootPath φ := by nlinarith [hW, realRootPath_pos φ]
  have ht : realRootPath φ = collT :=
    strictMonoOn_collQuartic.injOn hh half_le_collT (by rw [hq, collQuartic_collT])
  have hc := unitCubic_realRootPath φ
  unfold unitCubic at hc
  rw [ht] at hc
  have hrel := collCos_relation
  have hw := collT_w
  have key : (Real.cos φ - collCos) * (2 * (2 * Real.sqrt 2 - 3)) = 0 := by
    rw [← hw]; linear_combination (-1 : ℝ) * hc - hrel
  rcases mul_eq_zero.mp key with h | h
  · linarith
  · exact absurd (by linarith : 2 * Real.sqrt 2 - 3 = 0) collT_w_ne_zero

/-- **`φ₀ = arccos c*`**: the unique collision on the open arc, in closed form. -/
theorem collision_eq_arccos {φ : ℝ} (hφ : φ ∈ Set.Ioo 0 π) (hz : pairDisc φ = 0) :
    φ = Real.arccos collCos := by
  rw [← cos_eq_collCos_of_pairDisc_eq_zero hz,
    Real.arccos_cos hφ.1.le hφ.2.le]

/-- The collision exists and sits at `arccos c*`. -/
theorem pairDisc_arccos_collCos : pairDisc (Real.arccos collCos) = 0 := by
  obtain ⟨c, hc, hcz⟩ := exists_collision
  rwa [← collision_eq_arccos hc hcz]

end QOU.QBeta.FiveTwoDeformedSaddle
