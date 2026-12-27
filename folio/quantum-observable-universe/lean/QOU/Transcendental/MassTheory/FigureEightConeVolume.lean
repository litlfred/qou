import QOU.Transcendental.MassTheory.FigureEightConeVolume.ConeVolumeIntegral
import QOU.Transcendental.MassTheory.FigureEightConeVolume.OnCurve
import QOU.Transcendental.MassTheory.FigureEightConeVolume.CriticalGap
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2Neg
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.VOL41EqVolFigure8

/-!
# The volume of the figure-eight knot as a period of its A-polynomial

The curve `A41 L M = 0` contains the path `γ(θ) = (−e^{ℓ(θ)}, e^{iθ/2})`, `0 ≤ θ ≤ 2π/3`, from the
complete structure `(−1, 1)` to `(−1, e^{iπ/3})` (`A41_cone_path`). On it `log |M| = 0`, so the
regulator form `log |L| d arg M − log |M| d arg L` is `ℓ(θ) dθ/2`.

`volume_eq_period` integrates it. Twice the integral of the regulator form along `γ` is `Vol(4₁)`,
and the difference of the two critical values of the potential `V = Li₂(x⁻¹) − Li₂(x)`, which is
the expected position of the first Borel singularity of the series of `4₁`, is `2i` times the same
period. That the Borel transform is singular at that position, and nowhere nearer, is not proved
here.

The integral formula is in the literature: Murakami, arXiv math/0308002, Theorem 1.2 and
Remark 1.4 (with the cone-manifold volume credited there to Mednykh and Vesnin).

Archimedean step: T3 `volume_eq_period`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real ClausenFunctionMathlibFiller QOU.Knot.FigureEightVolume

/-- `Vol(4₁) = ∫₀^{2π/3} log |L| dθ` along the cone path on the A-polynomial curve. The values
`v₁`, `v₂` of the potential at its critical points `x = e^{∓ iπ/3}` exist, and they differ by `2i`
times this integral. -/
theorem volume_eq_period :
    ∫ θ in (0 : ℝ)..(2 * π / 3), coneLength θ = VOL_4_1 ∧
      ∃ v₁ v₂ : ℂ, IsPotential ((-(π / 3) : ℝ) * Complex.I) v₁ ∧
        IsPotential ((π / 3 : ℝ) * Complex.I) v₂ ∧
        v₁ - v₂ = 2 * Complex.I * ((∫ θ in (0 : ℝ)..(2 * π / 3), coneLength θ : ℝ) : ℂ) := by
  have hV : ∫ θ in (0 : ℝ)..(2 * π / 3), coneLength θ = VOL_4_1 := by
    rw [integral_coneLength le_rfl (by positivity)]
    have ha : coneAngle 0 = π / 3 := by
      unfold coneAngle
      rw [cos_zero, show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num, ← cos_pi_div_three,
        arccos_cos (by positivity) (by linarith [pi_pos])]
    unfold coneVolume VOL_4_1
    rw [ha, add_zero, sub_zero]; ring
  refine ⟨hV, _, _, (potential_on_circle _ _).mpr rfl, (potential_on_circle _ _).mpr rfl, ?_⟩
  rw [hV, BlochWignerLobachevsky.Cl_2_neg]
  unfold VOL_4_1
  push_cast; ring

end QOU.Mass.FigureEightConeVolume
