import QOU.Transcendental.FccMadelung.FillingCardBracket

/-!
# The size of a ball filling is `(2π/3)N^{3/2} + o(N)`

From the bracket and the ball count: the two radii differ by at most `1/√N`, so the two counts
differ by `O(√N)`.

Archimedean step: T3 filling_count
-/

open Real Finset MeasureTheory
open QOU.Nuclear.FccBallCoulombLimit QOU.Radial

namespace QOU.FccMadelung

set_option maxHeartbeats 16000000 in
/-- **A ball filling with squared radius `N` has `(2π/3)N^{3/2} + o(N)` sites.** -/
theorem filling_count (ε : ℝ) (hε : 0 < ε) : ∃ N₀ : ℝ, ∀ P : Finset Site, (∀ x ∈ P, IsFcc x) →
    ∀ N : ℤ, (∀ x ∈ P, normSq x ≤ N) → (∀ x, IsFcc x → normSq x < N → x ∈ P) → N₀ ≤ N →
    |(P.card : ℝ) - 2 * π / 3 * √(N : ℝ) ^ 3| ≤ ε * √(N : ℝ) ^ 2 := by
  obtain ⟨R₀, hR₀⟩ := count_little_o (ε / 2) (by linarith)
  refine ⟨(max R₀ (16 / ε + 1)) ^ 2 + 1, fun P hF N hle hlt hN => ?_⟩
  have hm1 : 16 / ε + 1 ≤ max R₀ (16 / ε + 1) := le_max_right _ _
  have hm0 : 0 < max R₀ (16 / ε + 1) := lt_of_lt_of_le (by positivity) hm1
  have hN1 : (1 : ℝ) ≤ N := by nlinarith
  have hN1' : (1 : ℤ) ≤ N := by exact_mod_cast hN1
  obtain ⟨hlo, hhi⟩ := filling_card_bracket P hF N hN1' hle hlt
  set R := √(N : ℝ) with hRdef
  set R' := √((N : ℝ) - 1) with hR'def
  have hR'0 : 0 ≤ R' := Real.sqrt_nonneg _
  have hRsq : R ^ 2 = N := Real.sq_sqrt (by linarith)
  have hR'sq : R' ^ 2 = N - 1 := Real.sq_sqrt (by linarith)
  have hR'm : max R₀ (16 / ε + 1) ≤ R' := Real.le_sqrt_of_sq_le (by linarith)
  have hRR' : R' ≤ R := Real.sqrt_le_sqrt (by linarith)
  have hR0 : R₀ ≤ R' := (le_max_left _ _).trans hR'm
  have hRbig : 16 / ε ≤ R := by linarith
  have hRpos : 0 < R := by linarith
  have hu := hR₀ R (by linarith)
  have hl := hR₀ R' hR0
  rw [abs_le] at hu hl
  -- the cube gap
  have hgap : R ^ 3 - R' ^ 3 ≤ 2 * R := by
    nlinarith [mul_nonneg (sub_nonneg.2 hRR') (mul_nonneg hR'0 hRpos.le), mul_nonneg hR'0 hRpos.le]
  have hεR : 8 * R ≤ ε / 2 * R ^ 2 := by
    have : 16 ≤ ε * R := by rw [div_le_iff₀ hε] at hRbig; linarith
    nlinarith
  have hpi4 := Real.pi_le_four
  have hpi2 := Real.two_le_pi
  have hD : |(P.card : ℝ) - 2 * π / 3 * R ^ 3| ≤ ε * R ^ 2 := by
    rw [abs_le]; constructor
    · have h1 : 2 * π / 3 * (R ^ 3 - R' ^ 3) ≤ 2 * π / 3 * (2 * R) :=
        mul_le_mul_of_nonneg_left hgap (by positivity)
      have h2 : 2 * π / 3 * (2 * R) ≤ 8 * R := by
        have : 2 * π / 3 * (2 * R) = (4 / 3 * R) * π := by ring
        rw [this]; nlinarith
      have h3 : ε / 2 * R' ^ 2 ≤ ε / 2 * R ^ 2 :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hR'0 hRR' 2) (by positivity)
      linarith
    · linarith
  exact hD

end QOU.FccMadelung
