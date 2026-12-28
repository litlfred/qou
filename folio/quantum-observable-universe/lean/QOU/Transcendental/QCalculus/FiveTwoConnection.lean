import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.MathlibExt.PowerStateIntegral
import QOU.Transcendental.QCalculus.FiveTwoConnection.MirrorConj

/-!
# The first column of the Stokes matrix `S⁺` of `5₂` as a connection matrix

-- Ref: [garoufalidis-gu-marino2023peacock].

`S⁺(q)` is the matrix of integer power series of `QCalculus.FiveTwoStokesDeterminant`. The theorem says that its first
column connects two integrals: the state integral of `5₂` at `b` for the three values `ζ = −b⁻¹, 0, b⁻¹`, and the
state integral of the mirror image at `i/b` for `ζ = 0`. The relation is exact, to all orders in `e^{−2πi/b²}`.

*Why.* By `Complex.Faddeev.powLine_eq` and `Complex.Faddeev.coef2_resFun_eq` each integral is a bilinear expression in
series in `q = e^{2πib²}` and in `q̃ = e^{−2πi/b²}`. The step from `b` to `i/b` exchanges `q` and `q̃`, so both integrals
contain the same three series in `q`. Their coefficients in `q̃` are the rows `μ = 0, 1, 2` of one solution matrix of a
`q`-difference equation of order three, and the row `μ = 1` with one sign changed. The matrix `S⁺` solves for that
last row (`QCalculus.FiveTwoStokesQSeries.stokesPlus_column`).

The chain: `EvalsQSum` … `EvalsRing` (values of formal power series), `ColumnValue` (the column of `S⁺` at `q̃`),
`PoleConstant` (the constants), `ResidueConnection` (the relation for the sums of residues, for all `b` in the
quadrant). `MirrorConj` says why `(A, D) = (1, 2)` belongs to the mirror image: for real `b` the two integrals are
complex conjugates.

This is not a statement about Borel sums. The Borel transform of the series of `5₂` is not treated here.

Archimedean step: T3 fiveTwo_connection
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev
open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- **The first column of `S⁺` connects the state integral of `5₂` with that of its mirror image.**
`powLine 2 1 h b ζ = ∫ φ_b(w)³ e^{−2πi(w² − Qw)} e^{2πiζw} dw` over `Re w = h`. It extends to an entire function
`J b` of `ζ`, for every `b` with `Re b, Im b > 0`. The integral of the mirror image, `powLine 1 2`, at `i/b` and
`ζ = 0` is a combination of `J b (−b⁻¹)`, `J b 0` and `J b b⁻¹`. The coefficients are the power series
`−S⁺₃₁`, `S⁺₂₁ − 3S⁺₁₁`, `S⁺₁₁` at `q̃ = e^{−2πi/b²}`. -/
theorem fiveTwo_connection : ∃ J : ℂ → ℂ → ℂ,
    (∀ b : ℂ, 0 < b.re → 0 < b.im → Differentiable ℂ (J b)) ∧
    (∀ (b ζ : ℂ) (h : ℝ), 0 < b.re → 0 < b.im → 0 < h → h < b.re → h < b⁻¹.re → InStrip 2 1 h b ζ →
      powLine 2 1 h b ζ = J b ζ) ∧
    ∀ (b : ℂ) (h : ℝ), 0 < b.re → 0 < b.im → 0 < h → h < b.im → h < (I / b).re → ∃ s₁ s₂ s₃ : ℂ,
      HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a00 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₁ ∧
      HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a10 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₂ ∧
      HasSum (fun n => ((PowerSeries.coeff n (stokesPlus ℤ).a20 : ℤ) : ℂ) * e (-1 / b ^ 2) ^ n) s₃ ∧
      powLine 1 2 h (I / b) 0 = e (-((b - b⁻¹) ^ 2 / 4)) *
        (-s₃ * J b (-b⁻¹) + (s₂ - 3 * s₁) * J b 0 + s₁ * J b b⁻¹) := by
  refine ⟨fun b ζ => 2 * Real.pi * coef2 (resFun 2 1 b ζ), fun b hb hi ζ => ?_, fun b ζ h hb hi h0 h1 h2 hζ =>
    powLine_eq rfl two_ne_zero one_ne_zero hb hi h0 h1 h2 hζ, fun b h hb hi h0 h1 h2 => ?_⟩
  · exact (analyticAt_const.fun_mul
      (coef2_resFun_analyticAt two_ne_zero one_ne_zero analyticAt_const analyticAt_id hb hi)).differentiableAt
  · have b0 : b ≠ 0 := by rintro rfl; simp at hb
    have bb : 0 < normSq b := normSq_pos.2 b0
    have ci : 0 < (I / b).im := by
      rw [div_im]; simp only [I_re, I_im, zero_mul, zero_div, one_mul, sub_zero]; positivity
    have iv : (I / b)⁻¹.re = b.im := by rw [inv_div, div_re]; simp
    have Q' : (I / b + (I / b)⁻¹).re = (I / b).re + b.im := by rw [add_re, iv]
    obtain ⟨s₁, s₂, s₃, H1, H2, H3, E⟩ := residue_connection hb hi
    refine ⟨s₁, s₂, s₃, H1, H2, H3, ?_⟩
    rw [powLine_eq (A := 1) (D := 2) rfl one_ne_zero two_ne_zero (h0.trans h2) ci h0 h2 (by rwa [iv])
      ⟨by rw [Q', zero_re]; push_cast; linarith, by rw [Q', zero_re]; push_cast; linarith⟩, E]
    ring

end QOU.QCalculus.FiveTwoConnection
