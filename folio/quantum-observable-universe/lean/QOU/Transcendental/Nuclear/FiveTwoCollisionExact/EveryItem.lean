import QOU.Transcendental.Nuclear.FiveTwoCollisionExact.PairDiscArccosCollCos
import QOU.Nuclear.FiveTwoRealRoot

/-!
# The 5₂ saddle-pair collision: every item in one theorem

The proposition on the collision states: the cubic `p_c` with `c ≤ 1` has exactly one root in
`(0,1)`, every other real root is negative, the other two roots solve `Y² + βY + γ = 0` with
`t γ = 1`, and the discriminant of that quadratic vanishes at exactly one angle of `(0,π)`, which is
`arccos c*`. The pieces are `realRoot`, `real_root_neg_of_ne`, `collision_eq_arccos` and
`pairDisc_arccos_collCos`.

Archimedean step: T2 collision_every_item
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real

/-- **Every item of the proposition on the collision of the pair of `5₂` saddles.** -/
theorem collision_every_item :
    (∀ c : ℝ, c ≤ 1 → unitCubic c 0 = -1 ∧ unitCubic c 1 = 1 ∧
      ∃ t ∈ Set.Ioo (0 : ℝ) 1, unitCubic c t = 0 ∧
        (∀ r ∈ Set.Ioo (0 : ℝ) 1, unitCubic c r = 0 → r = t) ∧
        (∀ r, unitCubic c r = 0 → r ≠ t → r < 0) ∧
        (∀ Y : ℂ, (Y ^ 3 - 2 * c * Y ^ 2 + (2 * c + 1) * Y - 1 =
          (Y - t) * (Y ^ 2 + (t - 2 * c) * Y + (t ^ 2 - 2 * c * t + 2 * c + 1)))) ∧
        t * (t ^ 2 - 2 * c * t + 2 * c + 1) = 1) ∧
    (∀ φ : ℝ, realRootPath φ ∈ Set.Ioo (0 : ℝ) 1 ∧ unitCubic (cos φ) (realRootPath φ) = 0 ∧
      pairDisc φ = (realRootPath φ - 2 * cos φ) ^ 2 -
        4 * (realRootPath φ ^ 2 - 2 * cos φ * realRootPath φ + 2 * cos φ + 1)) ∧
    collCos = (3 - (5 + 4 * √2) * √(8 * √2 - 11)) / 4 ∧
    arccos collCos ∈ Set.Ioo 0 π ∧
    ∀ φ ∈ Set.Ioo 0 π, pairDisc φ = 0 ↔ φ = arccos collCos := by
  refine ⟨fun c hc => ⟨by unfold unitCubic; ring, by unfold unitCubic; ring, realRoot c,
      realRoot_mem_Ioo c, unitCubic_realRoot c, fun r hr h => eq_realRoot hc hr.1 h,
      fun r h hne => real_root_neg_of_ne hc (realRoot_pos c) (realRoot_lt_one c)
        (unitCubic_realRoot c) h hne, fun Y => ?_, ?_⟩,
    fun φ => ⟨⟨realRootPath_pos φ, realRootPath_lt_one φ⟩, unitCubic_realRootPath φ, rfl⟩,
    ?_, ?_, fun φ hφ => ⟨collision_eq_arccos hφ, fun h => h ▸ pairDisc_arccos_collCos⟩⟩
  · have h := unitCubic_realRoot c
    unfold unitCubic at h
    have h' : (realRoot c : ℂ) ^ 3 - 2 * c * (realRoot c : ℂ) ^ 2 +
        (2 * c + 1) * (realRoot c : ℂ) - 1 = 0 := by exact_mod_cast h
    linear_combination h'
  · have h := unitCubic_realRoot c
    unfold unitCubic at h
    linear_combination h
  · unfold collCos collRadical; ring
  · obtain ⟨φ, hφ, hz⟩ := exists_collision
    rwa [← collision_eq_arccos hφ hz]

end QOU.QBeta.FiveTwoDeformedSaddle
