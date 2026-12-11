import QOU.BringsSurface.BringFosterSunsetOperator

/-!
# Heat trace and spectral zeta of the Bring map graph

Continues `QOU.BringsSurface.BringFosterSunsetOperator`. The typed spectrum of the graph
Laplacian `Δ` of the Bring map graph `Γ` (`graph_spectrum`) is
`spec Δ = {0¹, 2¹¹, 4⁵, 5⁴, 6⁵, 7⁴}`. So the heat trace is
`Tr e^{−tΔ} = 1 + 11e^{−2t} + 5e^{−4t} + 4e^{−5t} + 5e^{−6t} + 4e^{−7t}`, and its Mellin
transform at `s = 1` is the spectral zeta value
`ζ_Δ(1) = Σ_{λ ≠ 0} m_λ / λ = Tr G`.

Since each row of `G` sums to zero, `Σ_{x<y} R(x,y) = |V| · Tr G`. This file records that the
Kirchhoff index proved edge by edge in `kirchhoff_index` equals `|V| · ζ_Δ(1)` computed from
the spectrum alone. Everything is rational arithmetic. No empirical value enters.
-/

namespace QOU.Brings.HeatTrace

open QOU.Brings.FosterSunset

/-- `ζ_Δ(1)`, from the multiplicities of the nonzero eigenvalues `2, 4, 5, 6, 7`. -/
def zetaOne : ℚ := 11 / 2 + 5 / 4 + 4 / 5 + 5 / 6 + 4 / 7

theorem zetaOne_eq : zetaOne = 3761 / 420 := by
  unfold zetaOne; norm_num

/-- **Kirchhoff index from the heat trace.** The Kirchhoff index computed from the Green
function equals `|V| · ζ_Δ(1)` with `|V| = 30`. -/
theorem kirchhoff_eq_card_mul_zetaOne :
    (kirchhoffInt : ℚ) / (2 * 50400) = 30 * zetaOne := by
  rw [kirchhoff_index, zetaOne_eq]; norm_num

end QOU.Brings.HeatTrace
