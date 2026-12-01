import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `QOU.HyperellipticQuintic.zeta5_residue_monodromy` — Algebraic Quintic Locus & Quadratic Gauss Sum

Algebraic `[CommRing R]` core of the hyperelliptic quintic curve `y² = x⁵ - 1` and the exact
quadratic Gauss sum `G₅(ζ) = ∑_{k=0}^4 ζ^{k²} = 1 + 2ζ + 2ζ⁴` satisfying `G₅(ζ)² = 5` for every root
`ζ` of the fifth cyclotomic polynomial `1 + ζ + ζ² + ζ³ + ζ⁴ = 0` (`ζ⁵ = 1`).

The complex exponential / polar phase companion (`zeta5 : ℂ`, `Zeta5MonodromyContext`,
`gauss_sum_5_eval`, `zeta5_residue_monodromy_phase`) lives in
`QOU.Transcendental.BringsSurface.Zeta5ResidueMonodromyReal` (`epic qou-dk7p`).

-- Ref: [leitner2026] def:hyperelliptic-quintic; conj:h2s-angle-s3-braid-holonomy
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.HyperellipticQuintic

/-- The hyperelliptic quintic locus `X₅ : y² = x⁵ - 1` over any commutative ring `R`. -/
def HyperellipticQuintic {R : Type*} [CommRing R] (p : R × R) : Prop :=
  p.2 ^ 2 = p.1 ^ 5 - 1

/-- Quadratic Gauss sum `G₅(ζ) = ζ⁰ + ζ¹ + ζ⁴ + ζ⁹ + ζ¹⁶` over any commutative ring `R`. -/
def gauss_sum_5_alg {R : Type*} [CommRing R] (ζ : R) : R :=
  ζ ^ 0 + ζ ^ 1 + ζ ^ 4 + ζ ^ 9 + ζ ^ 16

/-- Modulo-5 exponent reductions `ζ⁹ = ζ⁴` and `ζ¹⁶ = ζ` from `ζ⁵ = 1`. -/
theorem zeta5_reductions_alg {R : Type*} [CommRing R] {ζ : R} (h5 : ζ ^ 5 = 1) :
    ζ ^ 9 = ζ ^ 4 ∧ ζ ^ 16 = ζ := by
  have h1 : ζ ^ 9 = ζ ^ 5 * ζ ^ 4 := by ring
  have h2 : ζ ^ 16 = (ζ ^ 5) ^ 3 * ζ := by ring
  rw [h1, h2, h5]
  exact ⟨by ring, by ring⟩

/-- Algebraic reduction `G₅(ζ) = 1 + 2ζ + 2ζ⁴` for any `ζ` with `ζ⁵ = 1`. -/
theorem gauss_sum_5_reduced_alg {R : Type*} [CommRing R] {ζ : R} (h5 : ζ ^ 5 = 1) :
    gauss_sum_5_alg ζ = 1 + 2 * ζ + 2 * ζ ^ 4 := by
  unfold gauss_sum_5_alg
  rw [(zeta5_reductions_alg h5).1, (zeta5_reductions_alg h5).2]
  ring

/-- **Exact Quadratic Gauss Sum Identity (`G₅(ζ)² = 5` over any `[CommRing R]`):**
Whenever `ζ⁵ = 1` and `1 + ζ + ζ² + ζ³ + ζ⁴ = 0`, the quadratic Gauss sum squares to `5` with
zero analytic or trigonometric hypotheses. -/
theorem gauss_sum_5_sq_eq_five {R : Type*} [CommRing R] {ζ : R}
    (h5 : ζ ^ 5 = 1) (hcyc : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    (gauss_sum_5_alg ζ) ^ 2 = 5 := by
  rw [gauss_sum_5_reduced_alg h5]
  linear_combination 4 * hcyc + (8 + 4 * ζ ^ 3) * h5

end QOU.HyperellipticQuintic
