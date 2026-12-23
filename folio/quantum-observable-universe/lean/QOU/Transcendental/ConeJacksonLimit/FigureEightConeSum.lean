/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos
import QOU.Transcendental.ConeJacksonLimit
import QOU.Transcendental.ConeJacksonLimit.ContinuousBlochD
import QOU.Transcendental.MassTheory.Cl2PentagonFromBlochWigner
import QOU.Transcendental.MassTheory.KnotComplementPoincare.FigureEightVolumeProved

/-!
# The cone sums of the volume function tend to `Vol(4₁)/ħ²`

The statement of `rem:hbar-square-cone-jackson` about `F(x) = 2 D(ζ₆ x)`, with every fact about the
Bloch–Wigner function `D` proved. The volume is that of `ℍ³` modulo Riley's group.

Archimedean step: T3 tendsto_cone_volume
-/

open Finset Filter Topology QOU.MassTheory.ConeJacksonVolume QOU.Archimedean.FiveTermProof
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementVolume

namespace QOU.MassTheory.ConeJacksonLimit

/-- **The geometric volume on the cone.** With `F(x) = 2 D(e^{iπ/3} x)`: `F` is continuous, `F 0 = 0`,
`F 1` is the volume of `ℍ³` modulo Riley's group of `4₁`, and for `0 ≤ p < 1` the sums of
`Δ_p² F / (1 - p)²` over the squares `[0,N)²` tend to that volume divided by `(1 - p)²`. -/
theorem tendsto_cone_volume {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (F : ℝ → ℝ)
    (hF : ∀ x, F x = 2 * blochD (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I) * x)) :
    Continuous F ∧ F 0 = 0 ∧ F 1 = (quotientVolume rileyGroup₄₁).toReal ∧
    Tendsto (fun N : ℕ => (∑ a ∈ range N, ∑ b ∈ range N,
        jacksonDiff p (jacksonDiff p F) (p ^ (a + b))) / (1 - p) ^ 2) atTop
      (𝓝 ((quotientVolume rileyGroup₄₁).toReal / (1 - p) ^ 2)) := by
  have hc : Continuous F := by
    rw [funext hF]
    exact continuous_const.mul (continuous_blochD.comp (by fun_prop))
  have h0 : F 0 = 0 := by
    have h : blochD 0 = 0 := by exact_mod_cast blochD_ofReal 0
    rw [hF]; simp [h]
  have h1 : F 1 = QOU.Knot.FigureEightVolume.VOL_4_1 := by
    rw [hF, Complex.ofReal_one, mul_one, QOU.Archimedean.Cl2PentagonFromBlochWigner.blochD_exp]; rfl
  have hV : (quotientVolume rileyGroup₄₁).toReal = F 1 := by
    rw [QOU.Archimedean.KnotComplementPoincare.quotientVolume_figureEight_proved, h1]
    exact ENNReal.toReal_ofReal (mul_nonneg zero_le_two QOU.Knot.Cl_2_pi_div_three_pos.le)
  exact ⟨hc, h0, hV.symm, hV ▸ (tendsto_cone_limit hp0 hp1 F hc.continuousAt h0).2⟩

end QOU.MassTheory.ConeJacksonLimit
