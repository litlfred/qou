# RT-3 round-trip blind audit, pass 44 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 80 --offset 0` (population 922) with audited labels skipped; packets 21–40. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:lp-dual-stability |
| P02 | prop:transfer-matrix-identities |
| P03 | thm:coupled-qou-beyond-sm-predictive-system |
| P04 | prop:vertex-operator-kron-tower |
| P05 | prop:q-heat-equation-exists |
| P06 | prop:cl2-pentagon-and-faddeev-partial |
| P07 | prop:rogers-dilogarithm-real-line |
| P08 | prop:spectral-chart-correspondence |
| P09 | prop:fivetwo-envelope-transport |
| P10 | thm:binding-closure-conditional |
| P11 | thm:huygens-abel-catalan-period-bridge |
| P12 | prop:pion-half-figure-eight |
| P13 | prop:brunnian-binding-channel |
| P14 | prop:jvw-tractable-orders |
| P15 | prop:transseries-sign-rule |
| P16 | prop:a-8-partition-function-identity |
| P17 | prop:categorical-action-exists |
| P18 | prop:categorical-q-ext-deriv-unique |
| P19 | prop:confinement-local-constancy |
| P20 | prop:meson-octet-decomposition |

## Lean proof class

G 5 (P04, P08, P12, P17, P19); A 1 (P10); T 14. No sorry, axiom or native_decide. P06 reduces to two evaluations at 0.

## Findings

| # | Finding | Status |
|---|---|---|
| P03 | The α-decay step says every summand of F(r_par) − F(r_dau) − F(r_he) is non-negative. With F = E_h(2c_num r⁷ − c_den r⁶ + 2c_ds r⁵) (from the stated F′), the r⁶ part is −c_den · 2r_dau³r_he³, negative when c_den > 0. The inequality needs a regrouping and the hypotheses r_par ≥ 1 and c_den ≤ 2c_num (as in the β part), which the α case does not state. | verified |
| P11 | "Newton's arcsine series at u = 1 … slow algebraic decay of order (2n+1)⁻²": the terms binom(2n,n)/(4ⁿ(2n+1)) decay as n^(−3/2)/(2√π) (sympy limit of term·n^(3/2) is 1/(2√π); term·n² → ∞). | verified |
| P03 | "Heavy-doublet threshold shift" has opposite sign conventions in its two uses; "decoupling (N_H: 1 → 2)" describes adding a doublet. | agent |
| P13 | n₊ + n₋ is a diagram quantity (a Reidemeister II move changes it by 2), called an invariant; the integer multiplier is bar-even, so "complementary in bar-parity" applies to the channel value, not the multiplier. | agent |
| P20 | With the pivotal weights q², 1, q⁻² (consistent with e∘c = [3]_q), uū − dd̄ and uū + dd̄ − 2ss̄ lie in ker e only at q = 1. | agent |
| P09 | "almost everywhere" in the opening is too weak; the steps use "everywhere but one point". | agent |
| P11 | Item 3 (arc length, π) is not well-posed over a general commutative ring. | agent |
| P03, P11, P13, P20 | Model narrative or measured values inside the statement block. | agent |

## Owner decisions surfaced

Two more verified fixes (P03 α-decay regrouping, P11 decay order), for the next card.
