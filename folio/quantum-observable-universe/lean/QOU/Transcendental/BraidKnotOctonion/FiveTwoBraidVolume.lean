import BraidKnotOctonion.FiveTwoBraid
import QOU.Transcendental.BraidKnotOctonion.FigureEightBraidVolume
import QOU.Transcendental.MassTheory.FiveTwoVolume.VolumeConjecture

/-!
# The volume conjecture for the closed braid `σ₁³σ₂σ₁⁻¹σ₂`

The closure is the knot `5₂` (cited, [rolfsen]). Its coloured Jones polynomials at `q` are those of the diagram of `5₂` at `q⁻¹`
(`colouredJones_fiveTwo`). At a root of unity `q⁻¹` is the complex conjugate of `q`, so the absolute values agree.

Archimedean step: T3 `volume_conjecture_fiveTwoBraid`
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

open Complex Filter Topology QOU.Mass.QuantumSl2.FigureEightClosure QOU.BraidKnot.AJFiveTwo QOU.Knot.FiveTwoVolume

/-- **The volume conjecture for the closed braid of `5₂`**: `|J_N(e^{2πi/N})|` is asymptotic to `C N^{3/2} e^{N Vol(S³ ∖ 5₂)/2π}` for some `C > 0`, and
`(2π/N) log |J_N(e^{2πi/N})| → Vol(S³ ∖ 5₂)`. -/
theorem volume_conjecture_fiveTwoBraid :
    (∃ C : ℝ, 0 < C ∧ Tendsto (fun N : ℕ => ‖MathlibExt.KashaevJones.colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, fiveTwoBraid⟩‖
      / (((N + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ) * Real.exp ((N + 1 : ℕ) * (VOL_5_2 / (2 * Real.pi))))) atTop (𝓝 C)) ∧
    Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ))
      * Real.log ‖MathlibExt.KashaevJones.colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, fiveTwoBraid⟩‖) atTop (𝓝 VOL_5_2) := by
  have key : ∀ N : ℕ, ‖MathlibExt.KashaevJones.colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, fiveTwoBraid⟩‖
      = ‖coloredJones52 (cexp (2 * Real.pi * I / (N + 1 : ℕ))) (N + 1)‖ := fun N => by
    have h4 : (((quarterRoot (N + 1))⁻¹ : ℂˣ) : ℂ) ^ 4 = (starRingEnd ℂ) (cexp (2 * Real.pi * I / (N + 1 : ℕ))) := by
      rw [Units.val_inv_eq_inv_val, quarterRoot, Units.val_mk0, ← exp_neg, ← exp_nat_mul, ← exp_conj]
      congr 1
      have : ((N : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero N
      simp only [map_div₀, map_mul, conj_I, conj_ofReal, map_natCast, map_ofNat]
      push_cast; field_simp; ring
    rw [colouredJones_fiveTwo, h4, ← map_coloredJones52 _ (exp_ne_zero _).isUnit, norm_conj]
  obtain ⟨C, hC, hg⟩ := QOU.Mass.FiveTwoVolume.fiveTwo_growth
  simp only [key]
  exact ⟨⟨C, hC, hg.comp (tendsto_add_atTop_nat 1)⟩, QOU.Mass.FiveTwoVolume.volume_conjecture_fiveTwo.comp (tendsto_add_atTop_nat 1)⟩

end QOU.Knot.FigureEightVolume
