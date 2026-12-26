# RT-3 round-trip blind audit, pass 46 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 80 --offset 0` (population 922) with audited labels skipped; packets 61–80, the last results not yet audited. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked; **set aside** means rechecked and not an error.

## Sample

| # | Label |
|---|---|
| P01 | prop:co-lp-dual-binding |
| P02 | prop:pawlowski-leitner-inner-product |
| P03 | prop:aether-horizontal-vertical-operator |
| P04 | prop:categorical-hodge-star-exists |
| P05 | prop:selection-rule-anchors-c1-c3 |
| P06 | prop:markov-trace-hecke-functional |
| P07 | prop:braiding-hecke-relation |
| P08 | prop:level-3a-two-row-isobaric-parabola |
| P09 | prop:binding-genfun-qdifference |
| P10 | prop:writhe-normalised-markov-invariance |
| P11 | prop:wenzl-bridge-jimbo-model |
| P12 | prop:reeb-operations-per-planck |
| P13 | prop:q-hecke-seminormal-character-closure |
| P14 | prop:q-logarithm-exists |
| P15 | prop:knot-operator-transition |
| P16 | prop:branching-qvalue-factorization |
| P17 | prop:meson-kaon-pion-hecke-seifert |
| P18 | prop:knot-eigenbasis-spanning |
| P19 | prop:fivetwo-stokes-unimodular |
| P20 | prop:colour-factor-nucleon-blind |

## Lean proof class

G 3 (P04, P07, P09); T 16; P02 was read as W, set aside below. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P09 | The scope remark says no nonzero solution of L_𝒦 obeys a scalar relation G(qx) = R(q,x)G(x). L_𝒦 = (q²x − 1)σ² − (q − 1)σ − (q − 1) is the recurrence [m+2]_q b_(m+2) = b_(m+1) + b_m in the sequence variable x = q^m, not an operator on the generating function. With b₀ = b₁ = 1 and [m] = (q^m − 1)/(q − 1), G = Σ b_m x^m satisfies G(qx) = (1 + (q−1)x + (q−1)x²)G(x) exactly (sympy, through x¹⁰), a scalar relation of depth 2. The irreducibility argument concerns the sequence operator; the remark's conclusion about G does not follow. | verified |
| P02 | Read as false (dual numbers: pl ε ε = 0, ε ≠ 0). The source has `[NoZeroDivisors R]` in its `variable` line, cut from the packet. | set aside |
| P14 | The stated cubic coefficient is right for the symmetric q-integer (q^n − q^(−n))/(q − q^(−1)), which the Lean `qInt` uses and the paper calls the Jackson integer; it is wrong for 1 + q + … + q^(n−1). Naming only. | set aside |
| P03 | Part 3 needs π_H ∘ d ≠ 0, not stated. | agent |
| P05 | "average over all partitions of 4" divides by 4; there are five partitions. | agent |
| P08 | The second-difference claim omits |d| = 1; the M_clr(Z ± 1) curvature formula is asserted without expansion. | agent |
| P15 | "≡ 1 mod h" is not equivalent to "→ 1 as q → 1" ((q+1)/2 is a counterexample). | agent |
| P04 | "exists" is satisfied by the zero morphism; no metric is assumed. | agent |
| P01, P13, P16, P19 | Objects used but not defined in the statement. | agent |
| P01, P05, P08, P09, P12, P15, P17 | Model narrative inside the statement block. | agent |

## Coverage

This pass completes the 80 results the sampler found not yet audited (population 922). A fresh sampler run on main after passes 43–46 merge will confirm whether any result is left.

## Owner decisions surfaced

One more verified fix (P09 scope remark), for the next card.
