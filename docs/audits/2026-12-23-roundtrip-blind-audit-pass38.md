# RT-3 round-trip blind audit, pass 38 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 21–40 of the run after pass 36. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:proton-borromean-assembly-pre-archimedean |
| P02 | prop:terminal-resolution |
| P03 | prop:chi-sym-alt-closed-form |
| P04 | prop:selection-rule-c2-prediction |
| P05 | prop:kirillov-ostrik-ade-bring |
| P06 | prop:full-twist-twists |
| P07 | prop:fivetwo-saddle-integral |
| P08 | prop:crossing-energy-decomposition |
| P09 | prop:u1-equivariant-reduction |
| P10 | prop:twisted-discrete-quantum-pressure |
| P11 | prop:descended-level-zero |
| P12 | prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb |
| P13 | prop:main-commutative-diagram |
| P14 | prop:t-from-trace-cyclicity |
| P15 | prop:hoefsmit-binding-amplitude |
| P16 | prop:calibration-lengths |
| P17 | thm:graded-hecke-energy-degree-bound |
| P18 | prop:categorical-laplace-exists |
| P19 | prop:electrical-collision-rewrite-bridge |
| P20 | prop:isovector-chiral-residue |

## Lean proof class

G 3 (P07, P15, P18); A 2 (P01, P20: class fields carry the content); T 15. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P04 | "The closed form is a finite Laurent rational over ℤ[q, q⁻¹]": (q+1)²/(3q) lies in ℤ[⅓][q, q⁻¹], not ℤ[q, q⁻¹]. Also T(2,2) and T(2,4) are called "three-strand closures"; they are closures of 2-strand braids (3-strand only after a stabilisation). | verified |
| P05 | "the analogous identities hold for E₆ and E₇" (after q⁸P_E₈(q + q⁻¹) = Φ₆₀): exactly, q⁶P_E₆(q + q⁻¹) = Φ₃Φ₆Φ₂₄ and q⁷P_E₇(q + q⁻¹) = Φ₄Φ₃₆ (sympy); only E₈ gives a single cyclotomic polynomial. State the two factorisations. | verified |
| P11 | The proof regularises each Habiro term and sums, without justifying the exchange of regularisation and the sum over k; the link case is only asserted. | agent |
| P13 | Under the anti-self-dual reading F_A⁺ = 0 the transport degenerates (q ≡ 1); a pointwise q is treated as one value; parallel transport along a non-flat connection is path-dependent. The statement's second hypothesis assumes the conclusion. | agent |
| P17 | The degree bound holds because level-one cyclotomic KLR blocks sit in degree 0 when q is not a root of unity; the statement does not say so (nil-Hecke NH₂ gives q + q⁻¹). | agent |
| P15 | b² = [3]/[2]² holds in the symmetric seminormal form; what is invariant is bc. | agent |
| P14 | True, but the reason is τ(T_w) = τ(T_(w⁻¹)), not trace cyclicity. | agent |
| P08 | "symmetric" and "antisymmetric" are swapped relative to the mirror σ. | agent |
| P02 | "over any field" fails in characteristic 3. | agent |
| P03 | The colour-blind corollary forces P = ∅, so it is vacuous. | agent |

## Owner decisions surfaced

Folded into the open card: two more verified fixes (P04, P05).
