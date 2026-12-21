import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinReflect

/-!
# QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns — where `2 sin(jπ/N)` crosses `1`

Bean `qou-tnz7` (tiny-Transcendental swarm, Kashaev asymptotics family).

The level-`N` figure-eight Kashaev sum is `∑_{k<N} ∏_{j=1}^{k} y_j` with
`y_j = 2 − 2cos(2πj/N) = (2 sin(jπ/N))²`. Everything about the shape of its terms
(monotone runs, the down–up–down argmax at `⌊5N/6⌋`, the sandwich
`g_{k*} ≤ ⟨4₁⟩_N ≤ N g_{k*}`) is the algebra of `QOU.Core.KashaevLevelProduct`, valid
for any non-negative factors with the right signs of `y_j − 1`. This file supplies those
signs for the real embedding `ζ_N = e^{2πi/N}`, and nothing else.

Algebraically, the signs are the choice of the real embedding of `ℚ(ζ_N)⁺`: they say
which root of the minimal polynomial of `ζ_N + ζ_N⁻¹` is `c`
(compare `QOU.Core.TarskiSignKashaev`, where the same choice is a sign prefix).

Archimedean step: T2 kashaevFactor_signs (monotonicity of `sin` on `[0, π/2]` and
`sin(π/6) = 1/2`: the real embedding of `ℚ(ζ_N)⁺`).

No empirical value enters this file.
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The level-`N` Kashaev factor `y_j = 2 − 2cos(2πj/N)`; `kashaevProd N k` is
`QOU.Core.KashaevLevelProduct.levelProd (kashaevFactor N) k` by definition. -/
noncomputable def kashaevFactor (N : ℕ) (j : ℕ) : ℝ := 2 - 2 * Real.cos (2 * π * j / N)

/-- **The signs of the Kashaev factors.** `y_j ≥ 0` always; for `j ≤ N`,
`y_j ≤ 1` when `6j ≤ N` or `5N ≤ 6j`, and `y_j ≥ 1` when `N ≤ 6j ≤ 5N`. -/
theorem kashaevFactor_signs {N : ℕ} (hN : N ≠ 0) (j : ℕ) :
    0 ≤ kashaevFactor N j ∧ (j ≤ N →
      ((6 * j ≤ N) → kashaevFactor N j ≤ 1) ∧
      ((N ≤ 6 * j) → (6 * j ≤ 5 * N) → 1 ≤ kashaevFactor N j) ∧
      ((5 * N ≤ 6 * j) → kashaevFactor N j ≤ 1)) := by
  have hpi := Real.pi_pos
  have hy : kashaevFactor N j = (2 * Real.sin ((j : ℝ) * π / N)) ^ 2 :=
    kashaev_factor_eq_sin_sq N j
  refine ⟨by rw [hy]; positivity, fun hjN => ?_⟩
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hjR : (0 : ℝ) ≤ (j : ℝ) := Nat.cast_nonneg j
  have hjNR : (j : ℝ) ≤ N := by exact_mod_cast hjN
  set θ := (j : ℝ) * π / N with hθdef
  have hθ0 : 0 ≤ θ := by positivity
  have hθπ : θ ≤ π := by rw [hθdef, div_le_iff₀ hNR]; nlinarith
  have hs0 : 0 ≤ Real.sin θ := Real.sin_nonneg_of_nonneg_of_le_pi hθ0 hθπ
  -- `sin ≤ 1/2` on `[0, π/6]`
  have small : ∀ x : ℝ, 0 ≤ x → x ≤ π / 6 → Real.sin x ≤ 1 / 2 := fun x h0 h => by
    have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
      (x := x) (y := π / 6) (by linarith) (by linarith) h
    rwa [Real.sin_pi_div_six] at hm
  refine ⟨fun h => ?_, fun h1 h2 => ?_, fun h => ?_⟩
  · have hR : 6 * (j : ℝ) ≤ N := by exact_mod_cast h
    have hθ : θ ≤ π / 6 := by rw [hθdef, div_le_iff₀ hNR]; nlinarith
    have hs := small θ hθ0 hθ
    rw [hy]; nlinarith
  · have hR1 : (N : ℝ) ≤ 6 * (j : ℝ) := by exact_mod_cast h1
    have hR2 : 6 * (j : ℝ) ≤ 5 * N := by exact_mod_cast h2
    have hθ1 : π / 6 ≤ θ := by rw [hθdef, le_div_iff₀ hNR]; nlinarith
    have hθ2 : θ ≤ 5 * π / 6 := by rw [hθdef, div_le_iff₀ hNR]; nlinarith
    have hs : 1 / 2 ≤ Real.sin θ := by
      rcases le_total θ (π / 2) with h | h
      · have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
          (x := π / 6) (y := θ) (by linarith) (by linarith) (by linarith)
        rwa [Real.sin_pi_div_six] at hm
      · rw [← Real.sin_pi_sub]
        have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
          (x := π / 6) (y := π - θ) (by linarith) (by linarith) (by linarith)
        rwa [Real.sin_pi_div_six] at hm
    rw [hy]; nlinarith
  · have hR : 5 * (N : ℝ) ≤ 6 * (j : ℝ) := by exact_mod_cast h
    have hθ : 5 * π / 6 ≤ θ := by rw [hθdef, le_div_iff₀ hNR]; nlinarith
    have hs : Real.sin θ ≤ 1 / 2 := by
      rw [← Real.sin_pi_sub]; exact small _ (by linarith) (by linarith)
    rw [hy]; nlinarith

end QOU.Knot.FigureEightVolume
