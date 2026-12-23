# RT-3 round-trip blind audit, pass 41 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 920) with audited labels skipped; packets 21–40 of the run after pass 39. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:golden-skew-dual-node |
| P02 | prop:jones-markov-weights-unique |
| P03 | prop:qbeta-counit-closed-form |
| P04 | prop:y-lambda-recipe-from-partition |
| P05 | prop:q-momentum-properties |
| P06 | prop:mirror-conjugation-unit-circle |
| P07 | prop:reeb-turing-completeness-classical |
| P08 | prop:phi-b-bar-parity-decomposition |
| P09 | prop:module-connection-twist |
| P10 | prop:algebraic-gns-embedding |
| P11 | prop:five-term-not-rank-one |
| P12 | prop:hecke-markov-transition |
| P13 | thm:aether-as-observer-colimit |
| P14 | thm:garoufalidis-zagier-torsion-denominators |
| P15 | prop:crystal-photon-collision-invariant |
| P16 | prop:sl2-period-conserved-quantity |
| P17 | prop:joint-galois-braid-figure-8-verified |
| P18 | prop:trm-hopf-sigma1-sq-closed-form |
| P19 | thm:muon-n5-connector-and-frechet |
| P20 | prop:podles-spinor-curvature-trace |

## Lean proof class

G 4 (P03, P06, P11, P20); A 0; T 16 (parts of P04 and P12 may rest on Markov-trace structure fields). No sorry, axiom or native_decide.

## Findings

No new verified error. Rechecked and set aside: the P20 reader's root q* ≈ 1.123 of P(q)/(q − 1) makes one entry equal r/4 there, but item 3 only claims P is a non-zero polynomial and item 2 (c(R^S) is not scalar for q ≠ 1) stays true; not an error.

| # | Finding | Status |
|---|---|---|
| P02 | Remark: "for n = 3, det A = −[2]_q[3]_q": A's rows (irreducibles) and columns (class representatives) are indexed by different sets, so the sign depends on both orderings; the reader gets + with (3), (2,1), (1³). Write ± or fix the orderings. | agent |
| P04 | Z_n = (1 + q²)ⁿ = [2]_Qⁿ holds with [2]_Q = 1 + Q, not with the symmetric [2]_q used elsewhere in the proof; say which. | agent |
| P01 | "s² + s − 1 ≠ 0 at q = φ²" holds for s = φ only; s = −φ is a root, and the proof does not fix the root. | agent |
| P13 | The product μ is asserted conditionally; well-definedness and associativity are not shown. Conjuncts 1–2 restate `CoalgIso` fields. | agent |
| P14 | The k = 9 check compares a hard-coded value with its own definition. | agent |
| P11 | The section variable ε does not appear in the statement unless `include`d. | agent |
| P12 | (iv): the reason given for the failure with a repeated generator is wrong (the value hz² + z is right); compare pass 37, P12. | agent |
| P03 | The counit identity needs the quark crossings to use the same generators in both nucleons; the statement must fix them. | agent |

## Owner decisions surfaced

None new from this pass.
