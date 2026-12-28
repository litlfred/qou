import QOU.Transcendental.QCalculus.FiveTwoConnection.ResidueConnection
import QOU.Transcendental.MathlibExt.PowerStateIntegral
import QOU.Transcendental.QCalculus.FiveTwoConnection.MirrorConj

/-!
# The Stokes matrix `S⁺` of `5₂` as a connection matrix

-- Ref: [garoufalidis-gu-marino2023peacock].

`S⁺(q)` is the matrix of integer power series of `QCalculus.FiveTwoStokesDeterminant`. The theorem says that it
connects two integrals: the state integral of `5₂` at `b` for the three values `ζ = −b⁻¹, 0, b⁻¹`, and the state
integral of the mirror image at `i/b` for `ζ = i/b, 0, −i/b`. The relation is exact, to all orders in `e^{−2πi/b²}`.

*Why.* By `Complex.Faddeev.powLine_eq` and `Complex.Faddeev.coef2_resFun_eq` each integral is a bilinear expression in
series in `q = e^{2πib²}` and in `q̃ = e^{−2πi/b²}`. The step from `b` to `i/b` exchanges `q` and `q̃`, so both integrals
contain the same three series in `q`. Their coefficients in `q̃` are the rows `m = −1, 0, 1` of one solution matrix of a
`q`-difference equation of order three, for the mirror image with the sign of the middle column changed. The matrix
`S⁺` turns the first set of rows into the second (`QCalculus.FiveTwoStokesQSeries.stokesPlus_connection`).

The chain: `EvalsQSum` … `EvalsRing` (values of formal power series), `ConnectionValue` (the matrix `S⁺` at `q̃`),
`PoleConstant` (the constants), `ResidueConnection` (the relation for the sums of residues). `MirrorConj` says why
`(A, D) = (1, 2)` belongs to the mirror image: for real `b` the two integrals are complex conjugates. `Line` is the
case where one vertical line serves for all values of `ζ`.

This is not a statement about Borel sums. The Borel transforms are in `QOU.Transcendental.QCalculus.FiveTwoResurgence`.

Archimedean step: T3 fiveTwo_connection
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open Complex.Faddeev ArrayThree
open QOU.QCalculus.GaroufalidisWheelerSlash (e)
open QCalculus.FiveTwoStokesQSeries (stokesPlus)

/-- **`S⁺` connects the state integral of `5₂` with that of its mirror image.**
`powLine 2 1 h b ζ = ∫ φ_b(w)³ e^{−2πi(w² − Qw)} e^{2πiζw} dw` over `Re w = h` belongs to `5₂`, and `powLine 1 2` to the
mirror image. Both extend to entire functions `J b`, `J' b` of `ζ`, for every `b` with `Re b, Im b > 0`. The values
`J' 0`, `J' 0 + J' (−i/b)` and `−J' (i/b)` at `i/b` are combinations of `J b (−b⁻¹)`, `J b 0` and `J b b⁻¹`. The
coefficients come from the three columns of `S⁺` at `q̃ = e^{−2πi/b²}`. For real `b` the two integrals are complex
conjugates, up to a factor of absolute value one. -/
theorem fiveTwo_connection : ∃ J J' : ℂ → ℂ → ℂ,
    (∀ b : ℂ, 0 < b.re → 0 < b.im → Differentiable ℂ (J b) ∧ Differentiable ℂ (J' b)) ∧
    (∀ (b ζ : ℂ) (h : ℝ), 0 < b.re → 0 < b.im → 0 < h → h < b.re → h < b⁻¹.re →
      (InStrip 2 1 h b ζ → powLine 2 1 h b ζ = J b ζ) ∧ (InStrip 1 2 h b ζ → powLine 1 2 h b ζ = J' b ζ)) ∧
    (∀ b : ℂ, 0 < b.re → 0 < b.im → ∃ s : Mat3 ℂ, HasValue (e (-1 / b ^ 2)) (stokesPlus ℤ) s ∧
      J' (I / b) 0 = e (-((b - b⁻¹) ^ 2 / 4)) *
        (-s.a20 * J b (-b⁻¹) + (s.a10 - 3 * s.a00) * J b 0 + s.a00 * J b b⁻¹) ∧
      J' (I / b) 0 + J' (I / b) (-(I / b)) = e (-((b - b⁻¹) ^ 2 / 4)) *
        (-s.a21 * J b (-b⁻¹) + (s.a11 - 3 * s.a01) * J b 0 + s.a01 * J b b⁻¹) ∧
      -J' (I / b) (I / b) = e (-((b - b⁻¹) ^ 2 / 4)) *
        (-s.a22 * J b (-b⁻¹) + (s.a12 - 3 * s.a02) * J b 0 + s.a02 * J b b⁻¹)) ∧
    ∀ (b h : ℝ) (ζ : ℂ), 0 < b → 0 < h → h < b + b⁻¹ → (starRingEnd ℂ) (powLine 2 1 h b ζ) =
      exp (-(Real.pi * I * ((b ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 2))) * powLine 1 2 h b (-(starRingEnd ℂ) ζ) := by
  refine ⟨fun b ζ => 2 * Real.pi * coef2 (resFun 2 1 b ζ), fun b ζ => 2 * Real.pi * coef2 (resFun 1 2 b ζ),
    fun b hb hi => ⟨fun ζ => ?_, fun ζ => ?_⟩, fun b ζ h hb hi h0 h1 h2 =>
      ⟨powLine_eq rfl two_ne_zero one_ne_zero hb hi h0 h1 h2, powLine_eq rfl one_ne_zero two_ne_zero hb hi h0 h1 h2⟩,
    fun b hb hi => ?_, fun b h ζ hb h0 h1 => ?_⟩
  · exact (analyticAt_const.fun_mul
      (coef2_resFun_analyticAt two_ne_zero one_ne_zero analyticAt_const analyticAt_id hb hi)).differentiableAt
  · exact (analyticAt_const.fun_mul
      (coef2_resFun_analyticAt one_ne_zero two_ne_zero analyticAt_const analyticAt_id hb hi)).differentiableAt
  · obtain ⟨s, H, E1, E2, E3⟩ := residue_connection hb hi
    exact ⟨s, H, by linear_combination 2 * Real.pi * E1, by linear_combination 2 * Real.pi * E2,
      by linear_combination 2 * Real.pi * E3⟩
  · rw [mirror_conj rfl hb h0 h1, FigureEightResurgence.nrm, ← exp_nat_mul]
    congr 2
    push_cast; ring

end QOU.QCalculus.FiveTwoConnection
