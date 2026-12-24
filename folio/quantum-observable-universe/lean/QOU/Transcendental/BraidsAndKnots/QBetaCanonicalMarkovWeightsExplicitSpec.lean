import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal
import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff7
import QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsDerived

/-!
# `prop:qbeta-canonical-markov-weights-explicit-instance`, as a theorem

The block's `lean.ref` named the definition `CanonicalMarkovWeightsH3.explicitInstance`.
This file states what the block claims about it:

* `canonicalMarkovWeightsH3_explicitInstance_spec` — the explicit instance has weights
  `y_(3) = z`, `y_(2,1) = 1/2 − z`, `y_(1,1,1) = z` with `z(q) = √q / (1 + q)`, satisfies
  the normalisation `y_(3) + 2 y_(2,1) + y_(1,1,1) = 1` for every `q > 0`, and
  `z(q) = 1 / (q^{1/2} + q^{-1/2})`; so `CanonicalMarkovWeightsH3` is inhabited.

The two algebraic companions of this statement live outside the boundary, in
`QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsDerived` (imported here, same names):
`canonical_weights_normalisation_generic` (the normalisation `(q⁴ + 1) + 2 q² = (q² + 1)²` of
the canonical Jones–Wenzl weights, over any commutative ring) and
`canonicalMarkovWeightsH3_canonical_spec` (the canonical inhabitant is the `n = 3` Markov
weights at `z_D = q³/(q² + 1)`, with `y_(1³) = 0`).

Scope.  `CanonicalMarkovWeightsH3` has one field, the normalisation, so being
inhabited is a weak property: `explicitInstanceOfZ` inhabits it for **every**
`z`.  The derivation of the canonical weights from the Markov axioms is
`HeckeTemperleyLieb.HeckeMarkov3` (`markovWeight0/1/2`); its restatement for the canonical instance is
`canonicalMarkovWeightsH3_canonical_spec`.  The `√q` makes the theorem here archimedean (`Real.sqrt`, §7c); it is the only declaration in this module.
-/

namespace QOU.BraidKnot

/-- **The explicit `√q`-bearing instance of `CanonicalMarkovWeightsH3`.** -/
theorem canonicalMarkovWeightsH3_explicitInstance_spec :
    (∀ q : ℝ, CanonicalMarkovWeightsH3.explicitInstance.y3 q = Real.sqrt q / (1 + q) ∧
      CanonicalMarkovWeightsH3.explicitInstance.y21 q = 1 / 2 - Real.sqrt q / (1 + q) ∧
      CanonicalMarkovWeightsH3.explicitInstance.y111 q = Real.sqrt q / (1 + q)) ∧
    (∀ q : ℝ, 0 < q →
      CanonicalMarkovWeightsH3.explicitInstance.y3 q
        + 2 * CanonicalMarkovWeightsH3.explicitInstance.y21 q
        + CanonicalMarkovWeightsH3.explicitInstance.y111 q = 1) ∧
    (∀ q : ℝ, 0 < q →
      Real.sqrt q / (1 + q) = 1 / (Real.sqrt q + 1 / Real.sqrt q)) ∧
    Nonempty CanonicalMarkovWeightsH3 :=
  ⟨fun _ => ⟨rfl, rfl, rfl⟩,
    CanonicalMarkovWeightsH3.explicitInstance.sum_dim_normalised,
    markov_parameter_symmetric_form, is_inhabited⟩

end QOU.BraidKnot
