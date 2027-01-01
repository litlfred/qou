import QOU.MassTheory.FigureEightRingMass
import QOU.Transcendental.BraidKnotOctonion.FigureEightBraidVolume

/-!
# One trace, two readings: the ring mass and the volume of the figure-eight knot

For the braid `(σ₁σ₂⁻¹)²`, whose closure is the figure-eight knot (cited, [rolfsen]), the coloured trace
`colouredJones N r` gives

* at `N = 2`, for every unit `r` of a commutative ring and `q = r²`, the ring mass
  `q⁴ - q² + 1 - q⁻² + q⁻⁴` (`figureEight_two_colours`, `figureEight_mass`);
* at `N → ∞`, with `s = e^{2πi/N}`, a growth rate `2 Cl₂(π/3)`, the hyperbolic volume of the complement (cited,
  [thurston1978]).

`figureEight_mass_and_volume` states both. The two readings use different values of `q`: the mass is a function of
`q`, while the volume reads the values at roots of unity that approach `1`. Neither determines the other here, and
the theorem does not assign a mass to the volume. No measured value enters.

-- Ref: [murakami-murakami2001] [habiro2002] [kashaev1997]
-/

set_option autoImplicit false

namespace QOU.MassTheory.ColouredTraceRingMass

open MathlibExt.KashaevJones QOU.Mass.QuantumSl2.FigureEightClosure QOU.IwahoriHecke.JonesNormalisation
open QOU.Knot.FigureEightVolume Real
open QOU.Torsion.ColouredTraceTwoColours (toMass)

/-- **The coloured trace of the figure-eight braid gives the ring mass at two colours and the volume at many.** -/
theorem figureEight_mass_and_volume :
    (∀ (R : Type) [CommRing R] (r : Rˣ) (q qi wi u : R) (w : Fin 2 → R) (hqi : q * qi = 1)
        (_ : q = ((r ^ 2 : Rˣ) : R)) (hw : (1 + q ^ 2) * wi = 1) (_ : w 0 = 1) (_ : w 1 = q ^ 2)
        (_ : (q + qi) * u = 1),
        u * jonesFn q qi wi hqi w hw (toMass 2 figureEightBraid) = colouredJones 2 r ⟨2, figureEightBraid⟩) ∧
      Filter.Tendsto (fun N : ℕ => (2 * π / ((N + 1 : ℕ) : ℝ))
          * Real.log ‖colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, figureEightBraid⟩‖)
        Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) :=
  ⟨fun R _ r q qi wi u w hqi hq hw h0 h1 hu => by
      rw [figureEight_mass r hqi hq hw h0 h1 hu, figureEight_two_colours r hqi hq],
    volume_conjecture_figureEightBraid⟩

end QOU.MassTheory.ColouredTraceRingMass
