# Results: least action at the finite places of Q(q) (issue #21641, bean qou-0fgy)

Preregistration: `PREREGISTRATION.md` (commit 310c99cf10, made before the producer first ran).
Producer: `adelic_least_action_probe.py`. Witness: `adelic-least-action.witness.json`.
All arithmetic is exact (Python integers and `Fraction`); q stays symbolic.

## Verdicts

| claim | verdict |
|---|---|
| C0, calibration at ∞ | holds (reproduces `least_action_agreement` G1/B1) |
| A1, gluon at every non-cancelling place | holds, but only at ∞ and Φ₁, and at Φ₁ every one of the 84 words ties |
| A2, bond at every non-cancelling place | **fails**: at q = 0, in the two `atom2 = ep` configurations |

## Place by place

| place | gluon (84 words) | bond, `atom2 = pe` (6 words) | bond, `atom2 = ep` (5 words) |
|---|---|---|---|
| ∞ | holds | holds | holds |
| 0 | cancelling | cancelling | **fails**: σ₅² has a₀ = 0, while σ₄σ₅σ₄, σ₅σ₄σ₅, σ₅²σ₆, σ₆σ₅² have a₀ = −3 |
| Φ₁ (q = 1) | holds; all 84 tie at a = 0 | holds; all tie | holds; all tie |
| Φ₂ (q = −1) | cancelling | cancelling | cancelling |
| Φ₄ = q² + 1 (pole of z) | cone undetermined; selected words are in the argmin (a = 1) | cone undetermined; σ₅² is the unique argmin | cone undetermined; σ₅² is the unique argmin |
| Φ₈ | cone undetermined; selected words are not in the argmin (a = 0 against min −2) | cone undetermined; σ₅² ties at the min with 4 of the other 5 | cone undetermined; all 5 tie |
| Φ₃, Φ₅–Φ₇, Φ₉–Φ₁₂ | cone undetermined; every word has a = 0 | same | same |

## What this says

1. **The conjecture as stated is false at q = 0.** In the `ep` configurations the initial coefficients
   at q = 0 all have one sign, so q = 0 is non-cancelling by the preregistered criterion. The selected
   bond σ₅² is not the minimiser there: the four three-crossing bonds vanish to order 3 at q = 0 and σ₅²
   does not vanish. This is a scope-(a) negative for this feasible set. It does not show that no
   per-place statement can hold.
2. **The places away from ∞ carry almost no information here.** At Φ₁ and at every Φ_n with n ≠ 4, 8,
   all traces in these sets are units, so every word has action 0 and nothing is selected.
3. **The only finite place that discriminates on the bond side agrees with the rule.** At Φ₄ = q² + 1,
   the pole of z, σ₅² is the unique minimiser in all four configurations, as it is at ∞. Because the
   residues there lie in Q(i), the preregistered criterion cannot call Φ₄ non-cancelling. So this is an
   agreement, not a confirmation.
4. **Φ₈ goes the other way on the gluon side**, and it too is cone undetermined.

## Observed, not tested (no hypothesis was registered for it)

- Two places that cancel on every set are q = 0 for the gluon and q = −1 everywhere. The cone condition
  is what excludes them.
- The bar involution q ↦ q⁻¹ swaps ∞ and 0 and sends σ to σ⁻¹. On positive words, a minimiser at ∞ is a
  word of small degree. At 0 the action rewards long words whose traces vanish to high order. Whether
  the natural statement at 0 uses the mirror words is a question for the owner, not a result.
- Descriptive scan (positive words in σ₁, σ₂ of length 0–6): a_∞ equals the crossing count exactly. a₀
  is not monotone in the crossing count. a_{Φ₄} is 0 at length 0 and lies in {1, 2} for length ≥ 1.
  a_{Φ₈} lies in [−2, 0] for length ≥ 2. Every other Φ_n gives 0 throughout.

## Wording issue in `conj:adelic-least-action`

The `.md` asks that the initial coefficients "lie in one positive cone". A cone closed under
multiplication cannot contain a negative rational, since (−1)² = 1 and 1 + (−1) = 0. The places where
every coefficient is negative should count. The probe read "one positive cone" as "one positive cone up
to a common unit", as the preregistration says. The block's wording needs that phrase. That change
waits on the owner, together with the q = 0 counterexample.
