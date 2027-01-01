# Results: two restatements of adelic least action (issue #21641, bean qou-0fgy)

Preregistration: `PREREGISTRATION-restatements.md`, committed before the producer first ran (local commit
1d4ff19927; after the rebase onto main it is 9abe556333, with the file unchanged). Producer: `adelic_restatements_probe.py`. Witness: `adelic-restatements.witness.json`. All
arithmetic is exact.

## Verdicts

| claim | S1 gluon | S2 bonds (4 configurations) | S3 H₄, fresh |
|---|---|---|---|
| R1, mirrored words at q = 0 | holds | holds in all 4 (σ₅² unique) | holds |
| R2 at ∞ | holds | holds | holds |
| R2 at q² + 1 | holds (ties with σᵢ², σᵢ³) | holds (unique in `ep`, ties with σ₅³ in `pe`) | holds (9-way tie: σᵢ, σᵢ², σᵢ³) |
| tr(T_{w̄})(q) = tr(T_w)(q⁻¹), word by word | 84/84 | 22/22 | 399/399 |

## R1 is the ∞ statement, by an identity already proved in the corpus

The last row of the table is no coincidence. The corpus already proves the reason:
`QOU.PreTranscription.T2N32MarkovMirror.markov_param_mirror` shows z(q) − h = z(q⁻¹) for
z(q² + 1) = q³, and `mirror_isHecke` shows that σ⁻¹ = σ − h satisfies the Hecke relation at q⁻¹.
Together these give 𝔪(β̄)(q) = 𝔪(β)(q⁻¹) on one Markov trace (that file's own docstring). Under
q ↦ q⁻¹ the valuation at 0 becomes the valuation at ∞. So

  a₀(w̄) = a_∞(w) for every word w.

The probe confirms this on all 505 words. R1 therefore holds exactly when the original principle holds
at ∞. It is not new evidence, and the preregistration said in advance that this is what the identity
would mean. Read the other way, the identity also explains the first run's failure. The conjecture at
0 for a positive set F is the conjecture at ∞ for the all-inverse set F̄. That set lies outside the
positive scope in which the ∞ statement is made. So the places ∞ and 0 are one place seen from both
ends: a positive word is selected by its degree, its mirror by its order at 0.

## R2: holds on the fresh set, but q² + 1 barely discriminates

On S3, the only set no earlier run had seen, the selected words minimise the action at ∞ and at q² + 1.
At q² + 1 the minimum is shared with σᵢ² and σᵢ³ (9 words of 399): for these alphabets the action there
is 1 for most non-empty words, so the place separates very little. The cone test cannot be applied at
q² + 1 (its residue field is ℚ(i)), so R2 there is a numerical agreement, as stated in the
preregistration.

## Wording fix (done)

`adelic-least-action.md` now reads "lie in u·C for one positive cone C … and one unit u; that is, they
lie in one positive cone up to a common unit". This is the fix the first run flagged.

## What is left for the owner

The statement of `conj:adelic-least-action` is unchanged apart from the unit wording. Two honest
restatements fit these data:

1. **Bar-paired.** Read ∞ and 0 as one place under q ↦ q⁻¹, with mirrored feasible sets at 0. This holds,
   but it adds nothing beyond ∞.
2. **∞ plus the finite cyclotomic places**, dropping q = 0. This holds on every set tested. The only finite
   place carrying information is q² + 1, and there it ties often.

Changing the conjecture's text is a content change and waits on the owner.
