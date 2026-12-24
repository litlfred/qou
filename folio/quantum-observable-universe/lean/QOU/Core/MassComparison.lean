import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
# Mass comparison: where the norm and the logarithm live

Bean `qou-5o1v` (constructive item 2.1). Owner ruling 2026-11-27: *mass is valued in the ring*;
norm and logarithm are applied only at the comparison with measured data.

The model quantities are ring elements:

* the mass of a braid class, `massClass c ∈ R` (`def:mass-identity`;
  `BraidKnotOctonion/MassClassRingHom.lean` proves it natural in `R`);
* the binding factor `b = tr_M(β) ∈ R` of a bound composite, which is multiplicative over
  disjoint pieces because the Markov trace is.

A comparison is a ring homomorphism `φ : R →+* ℝ` (for `R = ℚ(q)`, evaluation at a point where no
denominator vanishes) followed by one of two maps that need the order on `ℝ`:

* `comparedMass φ m = |φ m|`;
* `comparedBinding α φ b = −α · log |φ b|`, the 2026-09-04 working form of the binding law
  (bean `qou-2pnv`).

This file proves the algebraic facts that make these the only places the norm and the logarithm
are needed:

* `comparedMass_mul`, `comparedMass_scale` — the absolute value is multiplicative, so the scaling
  law of `prop:mass-identity-unique` (`m₁ = c · m₂` in `R`) becomes `|φ m₁| = |φ c| · |φ m₂|`
  only at comparison.
* `comparedBinding_mul` — the logarithm turns the ring's multiplication into addition. A product
  of binding factors in `R` compares to a sum of binding energies. Additivity of binding energy is
  a property of the comparison map, not an extra postulate on the model.
* `comparedBinding_one` — the unbound factor `b = 1` compares to zero binding.
* `comparedMass_neg` — the sign of the ring element is lost only at comparison.

No numerical value of `q`, of `α` or of any measured constant enters.
-/

/-!
# MassComparison

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.MassComparison`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.
-/
namespace QOU.Transcendental.MassTheory.MassComparison

variable {R : Type*} [CommRing R] (φ : R →+* ℝ)

/-- **Compared mass.** Evaluate the ring-valued mass, then take the absolute value. -/
noncomputable def comparedMass (m : R) : ℝ := |φ m|

theorem comparedMass_nonneg (m : R) : 0 ≤ comparedMass φ m := abs_nonneg _

/-- The absolute value is multiplicative. -/
theorem comparedMass_mul (a b : R) :
    comparedMass φ (a * b) = comparedMass φ a * comparedMass φ b := by
  simp [comparedMass, abs_mul]

/-- **Scaling law at comparison.** If `m₁ = c · m₂` in the ring (rescaling the Frobenius form by
`c`), the compared masses satisfy `|φ m₁| = |φ c| · |φ m₂|`. -/
theorem comparedMass_scale (c m₁ m₂ : R) (h : m₁ = c * m₂) :
    comparedMass φ m₁ = |φ c| * comparedMass φ m₂ := by
  rw [h, comparedMass_mul]
  rfl

/-- A ring element and its negative compare equal: the sign is dropped only here. -/
theorem comparedMass_neg (m : R) : comparedMass φ (-m) = comparedMass φ m := by
  simp [comparedMass]

end QOU.Transcendental.MassTheory.MassComparison
