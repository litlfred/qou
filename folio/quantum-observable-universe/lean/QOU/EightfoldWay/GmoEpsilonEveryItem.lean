import QOU.EightfoldWay.GmoEpsilonFromRungLaw

/-!
# The sign of the second difference of the meson masses: every item in one theorem

`gmo_epsilon_every_item` states together the six items of the page. `qCheb q qi n` is the ladder
`[n]_q`: `[0] = 0`, `[1] = 1`, `[n + 2] = (q + q⁻¹) [n + 1] - [n]`.
-/

namespace QOU.EightfoldWay.GmoEpsilonFromRungLaw

open QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator

/-- **The sign of the second difference of the meson masses.** -/
theorem gmo_epsilon_every_item :
    (∀ {R : Type*} [CommRing R],
      (∀ f0 f1 f2 : R, 2 * (3 * f1 + 3 * f1) - 3 * (f0 + 2 * f2) - 3 * f0 =
        -6 * (f2 - 2 * f1 + f0)) ∧
      (∀ ε t ts : R, ε * ts ^ 2 - 2 * (ε * t * ts) + ε * t ^ 2 = ε * (t - ts) ^ 2) ∧
      ∀ q qi : R, (qCheb q qi 0 = 0 ∧ qCheb q qi 1 = 1 ∧
          ∀ n, qCheb q qi (n + 2) = (q + qi) * qCheb q qi (n + 1) - qCheb q qi n) ∧
        (∀ n, qCheb qi q n = qCheb q qi n) ∧
        (q * qi = 1 → ∀ n, (q - qi) * qCheb q qi n = q ^ n - qi ^ n)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q qi κ : R), 1 < q →
      q * qi = 1 →
      (∀ a r : ℕ, κ * qCheb q qi (2 * a + r) - 2 * (κ * qCheb q qi (a + r)) + κ * qCheb q qi r =
        κ * ((q ^ a + qi ^ a - 2) * qCheb q qi (a + r))) ∧
      (∀ a : ℕ, 1 ≤ a → 0 < q ^ a + qi ^ a - 2) ∧
      (κ ≠ 0 → ∀ a r : ℕ, 1 ≤ a →
        0 < (κ * qCheb q qi (2 * a + r) - 2 * (κ * qCheb q qi (a + r)) + κ * qCheb q qi r) *
          (κ * qCheb q qi (a + r) - κ * qCheb q qi r)) ∧
      (q ^ 1 + qi ^ 1 - 2 = q + qi - 2 ∧ q ^ 2 + qi ^ 2 - 2 = (q - qi) ^ 2 ∧
        q + qi - 2 ≠ (q - qi) ^ 2) ∧
      ∀ a : ℕ, κ * qCheb q qi (a + 0) - κ * qCheb q qi 0 = κ * qCheb q qi a ∧
        κ * qCheb q qi (2 * a + 0) - 2 * (κ * qCheb q qi (a + 0)) + κ * qCheb q qi 0 =
          (q ^ a + qi ^ a - 2) * (κ * qCheb q qi a)) := by
  refine ⟨⟨fun f0 f1 f2 => by ring, spurion_second_difference, fun q qi =>
      ⟨⟨rfl, rfl, fun _ => rfl⟩, qCheb_swap q qi, qCheb_closed q qi⟩⟩, fun q qi κ hq1 hq => ?_⟩
  have h := rung_second_diff q qi hq1 hq
  refine ⟨fun a r => by rw [← h a r]; ring, curvature_pos q qi hq1 hq,
    fun hκ a r ha => epsilon_sign_of_rung_law q qi κ hq1 hq hκ a r ha,
    ratio_depends_on_step q qi hq1 hq, fun a => ⟨?_, ?_⟩⟩
  · rw [add_zero, show qCheb q qi 0 = 0 from rfl, mul_zero, sub_zero]
  · have := h a 0
    rw [add_zero, add_zero] at this ⊢
    linear_combination κ * this

end QOU.EightfoldWay.GmoEpsilonFromRungLaw
