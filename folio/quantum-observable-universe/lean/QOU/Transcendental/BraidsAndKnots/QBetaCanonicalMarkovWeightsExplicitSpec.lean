import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal
import QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsDerived

/-!
# `prop:qbeta-canonical-markov-weights-explicit-instance`, as a theorem

The block's `lean.ref` named the definition `CanonicalMarkovWeightsH3.explicitInstance`.
This file states what the block claims about it:

* `canonicalMarkovWeightsH3_explicitInstance_spec` — the explicit instance has weights
  `y_(3) = z`, `y_(2,1) = 1/2 − z`, `y_(1,1,1) = z` with `z(q) = √q / (1 + q)`, satisfies
  the normalisation `y_(3) + 2 y_(2,1) + y_(1,1,1) = 1` for every `q > 0`, and
  `z(q) = 1 / (q^{1/2} + q^{-1/2})`; so `CanonicalMarkovWeightsH3` is inhabited.
* `canonical_weights_normalisation_generic` — the normalisation of the canonical
  Jones–Wenzl weights `(q⁴+1)/(q²+1)²`, `q²/(q²+1)²`, `0` is the identity
  `(q⁴ + 1) + 2 q² = (q² + 1)²`, over any commutative ring.
* `canonicalMarkovWeightsH3_canonical_spec` — the canonical inhabitant: its three weights
  are the `n = 3` Markov weights solved from `tr_M(1) = 1`, `tr_M(σ₁) = z_D` and the
  Markov relation, at `z_D = q³/(q² + 1)` (`canonicalInstance_eq_markovWeights`,
  `QBetaCanonicalMarkovWeightsDerived`), with `y_(1³) = 0`.

Scope.  `CanonicalMarkovWeightsH3` has one field, the normalisation, so being
inhabited is a weak property: `explicitInstanceOfZ` inhabits it for **every**
`z`.  The derivation of the canonical weights from the Markov axioms is
`HeckeTemperleyLieb.HeckeMarkov3` (`markovWeight0/1/2`), restated below.  The `√q` makes the first theorem
archimedean (`Real.sqrt`, §7c); the second is generic.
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

/-- **Normalisation of the canonical weights, over any commutative ring.**
`y_(3) + 2 y_(2,1) + y_(1³) = 1` for `y_(3) = (q⁴+1)/(q²+1)²`,
`y_(2,1) = q²/(q²+1)²`, `y_(1³) = 0` is, after clearing `(q²+1)²`, the identity
`(q⁴ + 1) + 2 q² + 0 = (q² + 1)²`. -/
theorem canonical_weights_normalisation_generic {R : Type*} [CommRing R] (q : R) :
    (q ^ 4 + 1) + 2 * q ^ 2 + 0 = (q ^ 2 + 1) ^ 2 := by ring

open QOU.SchurWeyl in
/-- **The canonical inhabitant is the derived `n = 3` Markov weights at `z_D`.** -/
theorem canonicalMarkovWeightsH3_canonical_spec (q : ℝ) :
    (CanonicalMarkovWeightsH3.canonicalInstance.y3 q = (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ∧
      CanonicalMarkovWeightsH3.canonicalInstance.y21 q = q ^ 2 / (q ^ 2 + 1) ^ 2 ∧
      CanonicalMarkovWeightsH3.canonicalInstance.y111 q = 0) ∧
    (CanonicalMarkovWeightsH3.y3 q = markovWeight0 q (markovZD q)
      ∧ CanonicalMarkovWeightsH3.y21 q = markovWeight2 q (markovZD q)
      ∧ CanonicalMarkovWeightsH3.y111 q = markovWeight1 q (markovZD q)) :=
  ⟨⟨rfl, rfl, rfl⟩, canonicalInstance_eq_markovWeights q⟩

end QOU.BraidKnot
