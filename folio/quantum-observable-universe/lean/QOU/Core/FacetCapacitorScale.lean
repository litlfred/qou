import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.FacetCapacitorScale — the facet permittivity ε is not identifiable from energies

Scope-(b) no-go for bean qou-fcep (audit `docs/audits/2026-12-05-facet-capacitor-model.md`, Addendum 7;
preregistration `computations/probes/facet_capacitor/PREREGISTRATION_EPS_NOGO.md`).

Parallel-plate facet with permittivity `ε`, plate area `A`, gap `g` and charge squared `Q2`. Division-free, over a
commutative ring:
* stored energy `U`:            `2 ε A U = Q2 g`   (`U = Q²/(2C)`, `C = ε A / g`);
* fixed-charge facet force `F`: `2 ε A F = Q2`.

The rescaling `(ε, Q2) ↦ (s ε, s Q2)` preserves both relations with the same `U` and `F`. So two permittivities that differ
by a unit factor are compatible with the same energies and forces: no energy-valued identity fixes `ε`. It is fixed only
together with a named unit of charge, which is a premise (a Reading), not a derivation.

Nothing wired; no measured value; no `sorry`.
-/

namespace QOU.Core

variable {R : Type*} [CommRing R]

/-- Hypothesis carrier: the facet's stored energy and fixed-charge force in the parallel-plate model. -/
class FacetCapacitorEnergy (ε A g Q2 U F : R) : Prop where
  energy : 2 * ε * A * U = Q2 * g
  force : 2 * ε * A * F = Q2

/-- Rescaling the permittivity and the squared charge by the same factor keeps energy and force. -/
theorem FacetCapacitorEnergy.rescale {ε A g Q2 U F : R} (h : FacetCapacitorEnergy ε A g Q2 U F) (s : R) :
    FacetCapacitorEnergy (s * ε) A g (s * Q2) U F where
  energy := by linear_combination s * h.energy
  force := by linear_combination s * h.force

/-- Non-identifiability: if `ε' = s ε` for a unit `s`, then whatever energy and force `ε` is compatible with (at some
charge), `ε'` is compatible with the same energy and force (at the rescaled charge). -/
theorem FacetCapacitorEnergy.not_identifiable {ε ε' A g Q2 U F : R} (h : FacetCapacitorEnergy ε A g Q2 U F)
    (s : Rˣ) (hs : ε' = (s : R) * ε) : ∃ Q2' : R, FacetCapacitorEnergy ε' A g Q2' U F :=
  ⟨(s : R) * Q2, by subst hs; exact h.rescale (s : R)⟩

/-- The energy is a function of the ratio `Q2 / ε` only: two charges compatible with the same `ε` and `U` at a nonzero
`2 ε A` agree on `Q2 g`. (Statement without division: the product `Q2 g` is pinned by `ε A U`.) -/
theorem FacetCapacitorEnergy.energy_pins_ratio {ε A g Q2 Q2' U F F' : R}
    (h : FacetCapacitorEnergy ε A g Q2 U F) (h' : FacetCapacitorEnergy ε A g Q2' U F') : Q2 * g = Q2' * g := by
  rw [← h.energy, ← h'.energy]

end QOU.Core
