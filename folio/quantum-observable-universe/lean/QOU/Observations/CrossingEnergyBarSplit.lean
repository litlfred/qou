/-
# The crossing energy's bar-split: writhe is bar-even, crossing number bar-odd

Beans `qou-fi93` and `qou-hjs8`; probe
`computations/barparity/crossing_energy_bar_split_probe.py`.

`qou-fi93` establishes that every counting object the framework defines is
*exactly* bar-even — `[n]_q`, `d_q(λ)`, the Plancherel measure, `Σ y_λ` — and
concludes, as a scope-(b) exclusion, that the colour-curve asymmetry cannot
reach a number density.  Its constructive consequence is that a counting
measure **not** built from q-integers would be needed.

This file formalises two facts that bear on that, both about *shape* rather
than about physics:

1. The crossing energy `E = n₊·q − n₋·q⁻¹` (`def:crossing-energy`, a SUM of
   degree-`±1` terms) splits under the bar involution into a bar-even part
   carrying the **writhe** `n₊ − n₋` and a bar-odd part carrying the
   **crossing number** `n₊ + n₋`.  Two topological counting integers, on
   opposite bar-parities.

2. A ratio of two bar-odd quantities is bar-even.  That is *why* `[n]_q =
   (qⁿ − q⁻ⁿ)/(q − q⁻¹)` has no bar-odd content: numerator and denominator
   are each bar-odd and the signs cancel.  The framework's bar-odd content is
   **divided out**, not absent — and the crossing energy is the object that
   keeps the factor `q − q⁻¹` undivided.

Nothing here derives a baryon asymmetry, an `η`, or any number density, and
nothing here selects `qⁿ − q⁻ⁿ` as the right object.  It proves the mechanism
by which division destroys bar-odd content, which is what makes `qou-fi93`'s
observation a mechanism rather than a coincidence.

Generic over a `Field`; no anchor, no `ℝ`, per §7c.  The evaluation at `q₀`
lives in the probe.

-- Ref: [leitner2026] `def:crossing-energy`,
--      `prop:antiparticle-crossing-reversal`, beans `qou-fi93` / `qou-hjs8`
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

namespace QOU.Observations.CrossingEnergyBarSplit

section CommRingUnits

variable {R : Type*} [CommRing R]

/-- `[CommRing R]` crossing energy for an invertible deformation parameter `q : Rˣ`. -/
def crossingEnergyR (np nm : R) (q : Rˣ) : R := np * (q : R) - nm * ((q⁻¹ : Rˣ) : R)

/-- Bar-conjugated `[CommRing R]` crossing energy (`q ↦ q⁻¹`). -/
def crossingEnergyBarR (np nm : R) (q : Rˣ) : R := np * ((q⁻¹ : Rˣ) : R) - nm * (q : R)

theorem crossingEnergyBarR_eq (np nm : R) (q : Rˣ) :
    crossingEnergyBarR np nm q = crossingEnergyR np nm q⁻¹ := by
  unfold crossingEnergyBarR crossingEnergyR
  rw [inv_inv]

/-- **`[CommRing R]` bar-even part carries the writhe `np - nm`.** -/
theorem bar_even_eq_writhe_ring (np nm : R) (q : Rˣ) :
    crossingEnergyR np nm q + crossingEnergyBarR np nm q =
      (np - nm) * ((q : R) + ((q⁻¹ : Rˣ) : R)) := by
  unfold crossingEnergyR crossingEnergyBarR
  ring

/-- **`[CommRing R]` bar-odd part carries the crossing number `np + nm`.** -/
theorem bar_odd_eq_crossing_number_ring (np nm : R) (q : Rˣ) :
    crossingEnergyR np nm q - crossingEnergyBarR np nm q =
      (np + nm) * ((q : R) - ((q⁻¹ : Rˣ) : R)) := by
  unfold crossingEnergyR crossingEnergyBarR
  ring

theorem mirror_swaps_ring (np nm : R) (q : Rˣ) :
    -crossingEnergyBarR np nm q = crossingEnergyR nm np q := by
  unfold crossingEnergyR crossingEnergyBarR
  ring

/-- **A ratio of two bar-ODD quantities is bar-EVEN** (cross-multiplied and unit-denominator forms
over `[CommRing R]`). `[n]_q`'s numerator and denominator are each bar-odd, so the bar acts on the
ratio as `(-f) * (-g)⁻¹ = f * g⁻¹` and the bar-odd content cancels. -/
theorem bar_odd_ratio_is_bar_even {f fb : R} {g gb : Rˣ}
    (hf : fb = -f) (hg : gb = -g) :
    fb * (↑gb⁻¹ : R) = f * (↑g⁻¹ : R) := by
  subst hf hg
  have hneg : (↑((-g)⁻¹ : Rˣ) : R) = -(↑g⁻¹ : R) := by
    symm
    apply Units.eq_inv_of_mul_eq_one_left
    calc (↑(-g : Rˣ) : R) * -(↑g⁻¹ : R) = (-(g : R)) * -(↑g⁻¹ : R) := rfl
      _ = (g : R) * (↑g⁻¹ : R) := by ring
      _ = 1 := g.mul_inv
  change -f * (↑((-g)⁻¹ : Rˣ) : R) = f * (↑g⁻¹ : R)
  rw [hneg]
  ring

/-- The q-integer's numerator and denominator, related over `[CommRing R]` by the unit-step
identity `qⁿ − q⁻ⁿ = [n]_q · (q − q⁻¹)` for any unit step `h : Rˣ` (`h = q − q⁻¹`). -/
theorem undivided_eq (num : R) (h : Rˣ) :
    (num * (↑h⁻¹ : R)) * (h : R) = num := by
  rw [mul_assoc, h.inv_mul, mul_one]

end CommRingUnits

end QOU.Observations.CrossingEnergyBarSplit
