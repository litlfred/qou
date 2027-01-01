import BraidKnotOctonion.ColouredTraceTwoColours

/-!
# Two colours of the coloured trace give the ring mass

`colouredJones N r b` is the coloured trace of a braid `b` at dimension `N` (coloured Jones polynomial, `s = r⁴ = q²`,
value `1` on the unknot). `jonesFn` is the framing-corrected Markov trace of `def:mass-identity`, before it is
divided by one loop `[2] = q + q⁻¹` per component of the closed braid. The two are compared as traces of braid
representations in `BraidKnotOctonion/ColouredTraceTwoColours.lean`: `jonesFn b = [2] · colouredJones 2 r b`.

* `massClass_eq_colouredJones`: the same for the mass of a braid class.
* `mass_eq_colouredJones`: if the closure of `b` has `n + 1` components, its mass is the two-dimensional coloured
  trace divided by `[2]ⁿ`. For a knot the mass is the coloured trace at `N = 2`.

Everything holds over a commutative ring in which `q = r²` and `1 + q²` are units. No measured value enters.

-- Ref: [murakami-murakami2001] §2, Lemma 4.5 (the coloured trace)
-- Ref: [jones1987] the Markov trace
-/

set_option autoImplicit false

namespace QOU.MassTheory.ColouredTraceRingMass

open MathlibExt.KashaevJones QOU.MathlibExt.Braid QOU.IwahoriHecke.JonesNormalisation
open QOU.Torsion.ColouredTraceTwoColours

variable {R : Type*} [CommRing R]

/-- **The mass of a braid class is the coloured trace at two colours**, times `[2]`. -/
theorem massClass_eq_colouredJones (r : Rˣ) {q qi wi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (m : ℕ) (b : BraidGroup m) :
    QOU.Torsion.MassTraceMarkovClass.massClass q qi wi hqi w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf QOU.Torsion.MassTraceMarkovClass.artinTower ⟨m, toMass m b⟩) =
      (q + qi) * colouredJones 2 r ⟨m, b⟩ :=
  jonesFn_eq_colouredJones r hqi hq hw h0 h1 m b

/-- **The ring mass.** With one division by `[2]` for each of the `n + 1` components of the closed braid, the mass is
the coloured trace at two colours divided by `[2]ⁿ`; here `u = [2]⁻¹`. For a knot, `n = 0`, it is the coloured trace. -/
theorem mass_eq_colouredJones (r : Rˣ) {q qi wi u : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (hu : (q + qi) * u = 1)
    (m n : ℕ) (b : BraidGroup m) :
    u ^ (n + 1) * jonesFn q qi wi hqi w hw (toMass m b) = u ^ n * colouredJones 2 r ⟨m, b⟩ := by
  rw [jonesFn_eq_colouredJones r hqi hq hw h0 h1 m b]
  linear_combination (u ^ n * colouredJones 2 r ⟨m, b⟩) * hu

end QOU.MassTheory.ColouredTraceRingMass
