import QOU.Transcendental.BraidKnotOctonion.BorromeanColouredJonesRoot
import BraidKnotOctonion.BorromeanColouredJonesBraid

/-!
# The volume conjecture for the braid `(σ₁σ₂⁻¹)³`

`J_N` is the normalised `N`-coloured Jones polynomial of the braid `(σ₁σ₂⁻¹)³`, defined by the enhanced `R`-matrix of quantum
`sl₂` in dimension `N`, at `q = e^{2πi/N}` (`r = e^{πi/2N}`). `colouredJones_borromean` identifies it with the value computed from
cables, and that value is a positive sum with growth rate `8 Cl₂(π/2)`. That this braid closes to the Borromean rings
[rolfsen], and that `8 Cl₂(π/2)` is the hyperbolic volume of their complement [thurston1978], are cited, not proved here.

Archimedean step: T3 `volume_conjecture_borromeanBraid`

-- Ref: [kashaev1997], [murakami-murakami2001], [garoufalidis-le-2011]
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Mass.QuantumSl2.FigureEightClosure QOU.HeckeTemperleyLieb.TLRect MathlibExt.KashaevJones

/-- **The volume conjecture for the Borromean rings, for the braid `(σ₁σ₂⁻¹)³`.** `(2π/N) log |J_N(e^{2πi/N})| → 8 Cl₂(π/2)`, the
hyperbolic volume of the complement (cited). -/
theorem volume_conjecture_borromeanBraid :
    Filter.Tendsto (fun N : ℕ => (2 * π / ((N + 1 : ℕ) : ℝ))
        * Real.log ‖colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, borromeanBraid⟩‖)
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have key : ∀ N : ℕ, ‖colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, borromeanBraid⟩‖ = |borromeanKashaev (N + 1)| := fun N => by
    rw [colouredJones_borromean, borJones_quarterRoot N.succ_pos rfl, Complex.norm_real, Real.norm_eq_abs]
  simp only [key, Real.log_abs]
  exact volume_conjecture_figureEight_borromean.2.2.1.comp (Filter.tendsto_add_atTop_nat 1)

end QOU.Knot.FigureEightVolume
