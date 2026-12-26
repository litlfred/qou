# RT-3 blind round-trip audit, pass 52 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–51: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked. Findings only; restatements and kind changes are owner
decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on a tree with the
pass 48–51 records; first 20 not yet in any audit record. Fifth batch of the
blocks added after pass 47 (population 1,099).

## 2. Lean proof classes

G 19, A 0, T 1, W 0. No `sorry`, `axiom` or `native_decide`. Seven of the G
proofs (P03, P05, P06, P09, P10, P13, P19) only bundle named lemmas; they are
G as far as those lemmas are.
Screens: no photon element (P11's (σ₀σ₁⁻¹)³ is the Borromean braid); no
convention C; no measured value.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | thm:fusion-from-simple-fundamental-object | G | Commuting with c_q alone does not give a 2-dim commutant (needs the hexagon / three-strand naturality); non-degeneracy "q² − 1 not a zero divisor" vs the degenerate point q² = −1; End ≅ R × R needs 1 + q⁻² a unit; τ injective unstated | agent |
| P02 | prop:su2-level-four-local-modules | G | Narrative proof is Lean names + probe pointer; "k = 4 is the only level" universal, checked on a finite list | agent |
| P03 | prop:crystal-reduction-readings | G | Lean hypothesis is e ∉ {1, 2, 4}; narrative item 2 says "every e ≠ 1"; proof checks a node is addable, not good; possible off-by-one at j = N + 1 | verified (hypothesis), agent (rest) |
| P04 | prop:tate-curve-cusp | G | Checked by legs A, C, D | — |
| P05 | lem:coaction-defect-composition | G | Bundled; interpretation in statement | agent |
| P06 | prop:sweedler-hopf-algebra | G | Statement = antipode fields of `instHopfAlgebra`; narrative shows 1, G, X, GX span, not that they are a basis | agent |
| P07 | prop:fundamental-object-simple-observable-quotient | G | V₀ self-dual and snake identity unstated | agent |
| P08 | prop:quartet-weight-not-port-share | G | With b > 0 and 2w₄ = (4 + 2w)b the conclusion 4(1 − w)b < w₄ is equivalent to the hypothesis 2 < 5w; port budget 3, w ≤ 1, occupancy 1/4 are model inputs not stated as hypotheses; ends by linking a conjecture | verified (equivalence), agent (rest) |
| P09 | prop:q-dirac-weitzenbock | G | T_q, q̂, π_V, π_H, ℓ imported; flat case needs ℓ = 0 | agent |
| P10 | prop:demazure-standard-columns | G | "In any order" needs proof; m_C* shown an upper bound but not shown attained | agent |
| P11 | prop:milnor-triple-number | G | Truncated-series group undefined (works only where YX = 0); nine-pair, braid-relation and six-crossing checks omitted; b used twice | agent |
| P12 | prop:quartet-loop-half | G | Conditional on class `QuartetBondsCloseLoop`; reduces to (q − 1)⁴ ≥ 0; `h4` unused; q a unit not guaranteed by ordered ring; conjecture propagation to check | verified (shape), agent (rest) |
| P13 | prop:positive-braid-genus | G | Determinant skein relation, base case and normal-form step asserted; q used for two things | agent |
| P14 | prop:chen-signature-divided-powers | G | Defers to the Chen-signature proposition | agent |
| P15 | lem:markov-block-measure | T | `rw [D.pairing]` then dim · dim⁻¹ = 1: a rescaling of the structure field `pairing` | verified |
| P16 | prop:twisted-legendre-picard-fuchs | G | Gauss equation needs the boundary term to vanish (closed or twisted cycle), unstated; key expansion not shown | agent |
| P17 | prop:modular-level-weight | G | Calls ρ = q²/(1 + q²) "the Convention D density" (z_D = q³/(q² + 1)) without the defining relation; particle/hole weight ratio = q² assumed; t undefined; mostly interpretation | agent |
| P18 | thm:specht-module-recognition | G | n! a unit unstated; q only an R-linear surjection, not equivariant (rank bound only) | agent |
| P19 | prop:quantum-six-j-root-of-unity | G | [k] a unit for k ≤ r − 1 unstated; defers to the generic pentagon proof | agent |
| P20 | prop:hecke-simple-modules-restricted | G | Ideal H^{>λ} uses lexicographic order, Murphy uses dominance; non-symmetric q-integer; several steps asserted | agent |

## 4. Owner decisions (none taken here)

1. P08, P15: the Lean carries an algebraic restatement (P08 of its own
   hypothesis, P15 of a structure field); whether to restate or relabel.
2. P03: the e-range in the narrative (e ≠ 1) and in the Lean (e ∉ {1, 2, 4}).
3. P17: whether ρ = q²/(1 + q²) should be called a convention-D quantity.
4. P01: the hypothesis that makes the commutant two-dimensional.
