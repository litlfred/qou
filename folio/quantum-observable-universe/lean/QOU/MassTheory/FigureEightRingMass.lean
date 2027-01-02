import QOU.MassTheory.ColouredTraceRingMass
import BraidKnotOctonion.FigureEightKashaev

/-!
# The ring mass of the figure-eight knot from its coloured trace

For the braid `(σ₁σ₂⁻¹)²`, whose closure is the figure-eight knot (cited, [rolfsen]), and `q = r²`:

* `figureEight_two_colours`: the coloured trace at `N = 2` is `q⁴ - q² + 1 - q⁻² + q⁻⁴`. This is the two-colour
  case of Habiro's formula (`colouredJones_figureEight`): `1 + {3}{1}`, with `{k} = qᵏ - q⁻ᵏ`.
* `figureEight_mass`: this is the ring mass of `def:mass-identity`.

Everything holds over a commutative ring in which `q = r²` and `1 + q²` are units. No measured value enters.

-- Ref: [habiro2002] the cyclotomic formula
-/

set_option autoImplicit false

namespace QOU.MassTheory.ColouredTraceRingMass

open MathlibExt.KashaevJones QOU.Mass.QuantumSl2.FigureEightClosure QOU.IwahoriHecke.JonesNormalisation
open QOU.Torsion.ColouredTraceTwoColours (toMass)

variable {R : Type*} [CommRing R]

/-- The coloured trace of the figure-eight braid at two colours. -/
theorem figureEight_two_colours (r : Rˣ) {q qi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R)) :
    colouredJones 2 r ⟨2, figureEightBraid⟩ = q ^ 4 - q ^ 2 + 1 - qi ^ 2 + qi ^ 4 := by
  have hq' : (((r ^ 2)⁻¹ : Rˣ) : R) = qi := by
    have : qi = ((r ^ 2)⁻¹ : Rˣ) * (q * qi) := by rw [← mul_assoc, hq, Units.inv_mul, one_mul]
    rw [this, hqi, mul_one]
  rw [colouredJones_figureEight 1 r]
  have e : ∀ n : ℕ, QCalculus.MasbaumHabiro.br (r ^ 2) n = q ^ n - qi ^ n := fun n => by
    rw [QCalculus.MasbaumHabiro.br, hq', ← hq]
  simp only [e, Finset.sum_range_succ, Finset.sum_range_zero, Finset.prod_range_succ, Finset.prod_range_zero]
  norm_num
  linear_combination (-(q ^ 2 + qi ^ 2)) * hqi

/-- **The ring mass of the figure-eight knot is its coloured trace at two colours.** Here `u = [2]⁻¹`. -/
theorem figureEight_mass (r : Rˣ) {q qi wi u : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (hu : (q + qi) * u = 1) :
    u * jonesFn q qi wi hqi w hw (toMass 2 figureEightBraid) = q ^ 4 - q ^ 2 + 1 - qi ^ 2 + qi ^ 4 := by
  have h := mass_eq_colouredJones r hqi hq hw h0 h1 hu 2 0 figureEightBraid
  rw [zero_add, pow_one, pow_zero, one_mul] at h
  rw [h, figureEight_two_colours r hqi hq]

end QOU.MassTheory.ColouredTraceRingMass
