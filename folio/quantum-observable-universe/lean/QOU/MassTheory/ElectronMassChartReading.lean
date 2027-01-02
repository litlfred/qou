import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The energy reading `q ∂_q log Z`: the two ring identities

Two identities behind `QOU.Transcendental.MassTheory.ElectronMassChartWeight`, written with
inverse witnesses in place of division, so they hold over every commutative ring:

* `energyReading_mul` (Leibniz): the energy reading `q·f'/f` is additive on products,
  `q(f'g + fg')/(fg) = q f'/f + q g'/g`, for `f`, `g` with inverses `fi`, `gi`.
* `np_cell_energy_reading`: if `ε_n = q⁻²·ε_p`, the two readings differ by exactly `−2`. With
  `q·qi = 1` and `e·ei = 1`, the reading of `qi²·e` with derivative `−2qi³e + qi²e'` is
  `q(−2qi³e + qi²e')·(q²·ei)`, since `(qi²e)⁻¹ = q²·ei`.

Over a field take `fi = f⁻¹`, `gi = g⁻¹`, `qi = q⁻¹`, `ei = e⁻¹`; the old field statements
follow by rewriting `x / y = x * y⁻¹`. The derivative itself (`hasDerivAt_inv_sq_mul`) stays in
the transcendental module.

Moved out of `QOU/Transcendental/MassTheory/ElectronMassChartWeight.lean` (strangler ratchet
`transcendental-per-theorem`), where they were stated over `ℝ` with `field_simp`; the names and
namespace are unchanged.
-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight

variable {R : Type*} [CommRing R]

/-- **Leibniz: the energy reading is additive on products.** -/
theorem energyReading_mul (q f g f' g' fi gi : R) (hf : f * fi = 1) (hg : g * gi = 1) :
    q * (f' * g + f * g') * (fi * gi) = q * f' * fi + q * g' * gi := by
  linear_combination (q * f' * fi) * hg + (q * g' * gi) * hf

/-- **n–p cell in the mass chart.** If `ε_n = q⁻²·ε_p` near `q`, the energy readings differ by
exactly `−2`, whatever `ε_p` is. -/
theorem np_cell_energy_reading (q qi e e' ei : R) (hq : q * qi = 1) (he : e * ei = 1) :
    q * (-(2 * qi ^ 3) * e + qi ^ 2 * e') * (q ^ 2 * ei) - q * e' * ei = -2 := by
  linear_combination (-2 * (q * qi) ^ 2 - 2 * (q * qi) - 2) * (e * ei) * hq - 2 * he
    + (q * e' * ei) * ((q * qi) + 1) * hq
