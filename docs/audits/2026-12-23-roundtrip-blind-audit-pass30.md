# RT-3 round-trip blind audit, pass 30 (2026-12-23)

Bean qou-da6d. Sampler: `python3 scripts/roundtrip-blind-sample.py 60 --offset 870` (population now 910), first 20 labels not already in an RT-3 record. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | lem:nucleon-borromean-topology |
| P02 | prop:qbeta-z-recursion-to-ck-recursion-bridge |
| P03 | prop:even-twist-action-convexity |
| P04 | thm:divided-power-generating-functions |
| P05 | prop:gamma-gamma-endpoint-selection |
| P06 | prop:unit-modulus-eigenvalue |
| P07 | thm:parity-regime-selection |
| P08 | cor:knot-factor-shell-closed |
| P09 | prop:wigner-2-coefficient |
| P10 | prop:global-gluing |
| P11 | lem:feynman-markov-identification |
| P12 | prop:type-b-folded-crystal-combinatorics |
| P13 | thm:adiabatic-boundary-observational-uncertainty |
| P14 | prop:kenyon-angle-divided-powers |
| P15 | prop:photon-cartan-split |
| P16 | prop:jucys-murphy-central-elements-qou |
| P17 | prop:assembly-projector-exists |
| P18 | prop:nuclear-groebner-reduction |
| P19 | thm:ns-singularity-descartes |
| P20 | prop:btest-weinberg-unification-scale-free |

## Lean proof class

G 8 (P03, P04, P10, P11, P13, P16, P17, P18); A 2 (P01, P08); T 4 (P02, P07, P12, P20); W 6 (P05, P06, P09, P14, P15, P19). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P13 | Item 4: the squared Frobenius norm 2h⁴(q² + 1 + q⁻²) holds for the orthogonal seminormal matrices the Lean uses (off-diagonal entries β/[2] with β² = [3]); it is not similarity-invariant. With the corpus S^(2,1) matrices ⟨−q⁻¹, −1; 0, q⟩, ⟨q, 0; −1, −q⁻¹⟩ it is 2h⁴(q² + 3 + q⁻²) (sympy). The statement must name the basis. | verified |
| P14 | Item 3: "At t = 2 (λ = 1)": in L = R[λ]/(λ² − 2λ + 1) = R[λ]/(λ − 1)², λ need not be 1, so the classical divided-power ring appears only after passing to λ = 1. Item 4: "i tan θ" needs i, which L lacks. | verified |
| P19 | Item 1: "ξ has no nowhere-vanishing section" — ξ is a circle bundle, whose sections are nowhere zero by definition; the statement means ξ has no section (equivalently T𝒮 has no nowhere-vanishing vector field). | verified |
| P18 | The Gröbner–Shirshov basis belongs in the free algebra on the σᵢ, not in ℝ[B_A]; the product order of the nuclear braid word is unstated. | agent |
| P09 | The weights w_λ = dim_q(λ)²/[k]_q! are used without saying which trace they belong to; they do not sum to 1. | agent |
| P02 | The recursion applies for n ≥ 1, not n ≥ 0; the proof is one line. | agent |
| P05, P11 | Key steps asserted without the combinations or the Ocneanu formula. | agent |

## Owner decisions surfaced

One card: apply the three verified fixes.
