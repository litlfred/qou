import Mathlib.Tactic.LinearCombination

/-!
# QOU.MassTheory.KLBarMarkovRingFirst — the bar image of the Markov parameter, ring-first

Ring-first companion of `TwistedFrobeniusHopf/frobenius_antipode_unifies.lean`
(`markovZ_inv_crossing_eq_bar`, stated there over a field), for content block
`prop:kl-bar-hecke-anti-involution`.

Write `q⁻¹` as a unit partner `qi` (`q * qi = 1`) and the Markov parameter `z = q³/(q² + 1)`
as the solution of `(q² + 1) z = q³`. Then `w := z − (q − qi)`, the Markov trace of `σᵢ⁻¹ = σᵢ − h`,
satisfies

* `markov_inv_crossing_bar` — `(qi² + 1) w = qi³`: `w` is `z` with `q` replaced by `q⁻¹`;
* `markov_inv_crossing_q4` — `(q² + 1)(q⁴ w − z) = 0`: `w = q⁻⁴ z` wherever `q² + 1` cancels.

It also restates, over any commutative ring, the two quadratic-relation facts of that file:
`(σ⁻¹)² − hσ⁻¹ − 1 = −2hσ⁻¹` (so no `R`-linear map sends `σ ↦ σ⁻¹` unless `2h = 0`) and
`(σ⁻¹)² + hσ⁻¹ − 1 = 0` (the relation with `h ↦ −h`, which the bar map respects).
`kl_bar_hecke_anti_involution` bundles the four. No division is used.

-- Ref: [kazhdan-lusztig1979] https://doi.org/10.1007/BF01390031
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/kl-bar-hecke-anti-involution.md
-/

namespace QOU.MassTheory.KLBarMarkovRingFirst

variable {R : Type*} [CommRing R]

/-- `(q² + 1)·(z − (q − qi)) = qi`. -/
theorem markov_inv_crossing_aux (q qi z : R) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) * (z - (q - qi)) = qi := by
  linear_combination hz + q * hq

/-- **`tr(σᵢ⁻¹) = z(q⁻¹)`**, ring-first: `(qi² + 1)(z − (q − qi)) = qi³`. -/
theorem markov_inv_crossing_bar (q qi z : R) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (qi ^ 2 + 1) * (z - (q - qi)) = qi ^ 3 := by
  have h := markov_inv_crossing_aux q qi z hq hz
  linear_combination qi ^ 2 * h - (1 + q * qi) * (z - (q - qi)) * hq

/-- **`tr(σᵢ⁻¹) = q⁻⁴ z(q)`**, ring-first: `(q² + 1)(q⁴(z − (q − qi)) − z) = 0`. -/
theorem markov_inv_crossing_q4 (q qi z : R) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) * (q ^ 4 * (z - (q - qi)) - z) = 0 := by
  have h := markov_inv_crossing_aux q qi z hq hz
  linear_combination q ^ 4 * h - hz + q ^ 3 * hq

/-- The untwisted quadratic relation fails at `σ⁻¹` by `−2hσ⁻¹`. -/
theorem hecke_inv_untwisted (σ σi h : R) (hinv : σ * σi = 1) (hquad : σ ^ 2 - h * σ - 1 = 0) :
    σi ^ 2 - h * σi - 1 = -(2 * h) * σi := by
  linear_combination -σi ^ 2 * hquad + (σ * σi + 1 - h * σi) * hinv

/-- The bar-twisted quadratic relation (`h ↦ −h`) holds at `σ⁻¹`. -/
theorem hecke_inv_bar (σ σi h : R) (hinv : σ * σi = 1) (hquad : σ ^ 2 - h * σ - 1 = 0) :
    σi ^ 2 - (-h) * σi - 1 = 0 := by
  linear_combination -σi ^ 2 * hquad + (σ * σi + 1 - h * σi) * hinv

/-- **The bar anti-involution, ring-first.** For `σ` with `σ² = hσ + 1` and inverse `σi`, and the
Markov parameter `(q² + 1) z = q³` with `h = q − qi`: the untwisted relation fails at `σi` by
`−2hσi`, the bar-twisted relation holds, and the trace `z − h` of `σi` is `z` at `q⁻¹` and
`q⁻⁴ z` up to the factor `q² + 1`. -/
theorem kl_bar_hecke_anti_involution (σ σi q qi z : R) (hinv : σ * σi = 1)
    (hquad : σ ^ 2 - (q - qi) * σ - 1 = 0) (hq : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    σi ^ 2 - (q - qi) * σi - 1 = -(2 * (q - qi)) * σi ∧
      σi ^ 2 - (-(q - qi)) * σi - 1 = 0 ∧
      (qi ^ 2 + 1) * (z - (q - qi)) = qi ^ 3 ∧
      (q ^ 2 + 1) * (q ^ 4 * (z - (q - qi)) - z) = 0 :=
  ⟨hecke_inv_untwisted σ σi _ hinv hquad, hecke_inv_bar σ σi _ hinv hquad,
    markov_inv_crossing_bar q qi z hq hz, markov_inv_crossing_q4 q qi z hq hz⟩

end QOU.MassTheory.KLBarMarkovRingFirst
