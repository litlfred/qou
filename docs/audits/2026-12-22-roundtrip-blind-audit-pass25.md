# Round-trip blind audit, pass 25 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 24](2026-12-22-roundtrip-blind-audit-pass24.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Fixes in §4 are owner
decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 620`, minus the labels audited
in passes 1 to 24: the first **20** fresh packets. Population 881.
Cumulative: 505 of 881 audited.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 11 | P01, P06, P07, P08, P09, P12, P13, P15, P17, P18, P19 |
| A | 2 | P04, P10 |
| T | 2 | P03, P14 |
| W | 5 | P02, P05, P11, P16, P20 |

## 3. Findings

"verified" = checked by hand in this session; "agent" = one blind leg's report.

| # | Label | B | Finding |
|---|---|---|---|
| P01 | prop:linear-chain-bond-count | G | Count C(A+1, 3) checks (agent); which n-body sub-link carries the weight is ambiguous (agent). |
| P02 | thm:equatorial-polar-kinetic-and-simplicial-hodge | W | Two conjuncts rearrange hypotheses hInc and hlock (agent); the calculus name is not standard (agent). |
| P03 | prop:symmetric-point-channel-collapse | T | An elementary unit identity (agent). |
| P04 | prop:emergence-to-quantum-flat | A | SU_q(2) is a Hopf algebra, not a group, so INN(G_q) is undefined (agent); all objects opaque (agent). |
| P05 | prop:mass-energy | W | Algebra checks (agent); "classical Galilean divergence" needs the rest energy subtracted (agent). |
| P06 | prop:spectral-sequence-h3-explicit | G | [2]_Q[3]_Q means (1+Q)(1+Q+Q²), not the balanced quantum integers used elsewhere (agent). |
| P07 | lem:chebyshev-degree-genus | G | The degree–genus equality is a numerical match (agent). |
| P08 | prop:t-beta-markov-frobenius-collapse | G | The Jones–Markov trace is not unique given only tr(1) = 1; z must be named (agent). |
| P09 | thm:hurwitz-dart-walk-and-chevalley-weil-a5 | G | **Wrong displayed step (verified):** "24 − 24(φ + 1 − φ²) = 0" equals 24, since φ + 1 − φ² = 0; the intended step is 24 − 24(φ² − φ) = 0. The result is right. Cost minimisers need not be unique (agent). |
| P10 | thm:flavor-mass-splitting-bound | A | The bound's scale M_N is a measured input (agent); structure fields carry the bound (agent). |
| P11 | prop:simplicial-jm4-topological-regime-boundary | W | C₄⁽²⁾(15) = 0 as well as C₄⁽²⁾(16) (agent). |
| P12 | prop:cyclotomic-cl3-orbit-sum-general | G | "At most ⌊(N − 1)/2⌋ − 1" is −1 at N = 2 (agent). |
| P13 | prop:confinement-sdp | G | The π_λ and 2×2 constraints are automatic for PSD Φ (agent, legs A, D); central idempotents of H_n are indexed by λ ⊢ n (agent). |
| P14 | prop:lusztig-vs-hermitian-bar | T | **Terminology (verified):** the Kazhdan–Lusztig bar map is a ring involution (automorphism), not an anti-involution. The parameter claim is "q is real" restated (agent). |
| P15 | prop:nuclear-spin-parity | G | "Follows topologically" overstates: the parity is addition of angular momentum (agent). |
| P16 | prop:categorical-proton-unique | W | Conjunct 2 restates the braid hypothesis; normal-form coordinates depend on the quadratic normalisation (agent). |
| P17 | prop:zeta8-witness-level2-su2 | G | Conjunct 2 restates primitivity (agent). |
| P18 | prop:cellular-depth-filtration | G | The a-function labels may be swapped between (n) and (1ⁿ) (agent). |
| P19 | prop:ew-trace-ladder-order | G | "At both roots" should be "for both signs of h" (agent). |
| P20 | prop:closed-diagram-observer-independence | W | The naturality conjunct is the defining field (agent). |

## 4. Owner decisions surfaced

1. **P09**: correct the displayed step to 24 − 24(φ² − φ) = 0.
2. **P14**: "anti-involution" → "ring involution".
3. **P03, P04, P14, P16, P17, P20**: tautological or field-carried; candidates
   for the same hand check and marking.
