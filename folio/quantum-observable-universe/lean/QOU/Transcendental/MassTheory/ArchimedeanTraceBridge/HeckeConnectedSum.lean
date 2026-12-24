import BraidKnotOctonion.HeckeColimitMarkovTrace
import BraidKnotOctonion.HomflyConnectedSum
import QOU.Transcendental.MassTheory.ArchimedeanTraceBridge

/-!
# The free energy of a closed braid is additive under connected sum

`freeEnergy_connectedSum` takes a product of two amplitudes and returns a sum of free energies. The
product law itself is `QOU.Knot.HomflyConnectedSum.homflyTot_csum`: on every braided tower, the
writhe-normalised Markov trace of two braids split along one shared strand is the product of the two
values. This file joins the two, so no multiplicativity is assumed.

`Real.log` is `log |x|`, so the statement needs the two amplitudes to be nonzero and not that they
are positive. At `q = 2` the Hopf link has the negative value `-23/2`.

The Iwahori–Hecke tower at generic `q` is an instance (the `example` below). That the split braid
closes to the connected sum of links is cited (Birman 1974, Ch. 2) and not proved here.

Archimedean step: T3 `freeEnergy_homflyTot_csum`
-/

namespace QOU.Mass.ArchimedeanTraceBridge

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.JonesNormalisation
open QOU.Knot.HomflyMarkovClass QOU.Knot.HomflyConnectedSum
open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimitMarkovTrace

variable {A : Type*} [Ring A] [Algebra ℝ A] (T : MarkovTrace ℝ A) [BraidedTower T]

/-- **The free energy is additive under connected sum**, for the writhe-normalised Markov trace of
any braided tower. -/
theorem freeEnergy_homflyTot_csum (c d : ℝˣ) {m k : ℕ} (β : BraidGroupN m) (β' : BraidGroupN k)
    (h : homflyTot T c d ⟨m, β⟩ ≠ 0) (h' : homflyTot T c d ⟨k, β'⟩ ≠ 0) :
    freeEnergy (homflyTot T c d ⟨m + k, csum β β'⟩) =
      freeEnergy (homflyTot T c d ⟨m, β⟩) + freeEnergy (homflyTot T c d ⟨k, β'⟩) := by
  rw [homflyTot_csum, freeEnergy, Real.log_mul h h', freeEnergy, freeEnergy]

/-- The Iwahori–Hecke tower at generic `q` satisfies the hypotheses. -/
example (q : ℝ) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1) :
    BraidedTower (heckeColimitMarkovTrace q hq0 hq2 hq21 hgen) :=
  braidedTower_heckeColimit q hq0 hq2 hq21 hgen

end QOU.Mass.ArchimedeanTraceBridge
