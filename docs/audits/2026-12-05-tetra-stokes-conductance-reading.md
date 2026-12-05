# Do inserted operators act like a conductance in the Stokes walk? (2026-12-05)

Issue 12112, PR 12113. Preregistration committed before the run: `computations/probes/tetra_stokes_conductance/PREREGISTRATION.md`. Exact rationals (gmpy2.mpq), proton-pin rational q, no float64. Nothing wired.
Reading tested (declared): G(O|W) = tr_M(W O)/tr_M(W) at z_D, with three structural laws (L1 additivity, L2 series multiplicativity, L3 context independence). No physical capacitance or target value was used.
Literature: the Hecke/skein relation and the Markov property are standard; the electrical reading of Tait-edge weights at q = i is in the earlier spectral-duality audit (PR 11988/12022) and is not extended here.

## Results (n=9, three Borromean cells; contexts Wc no bonds, Wp open path, Wk closed cycle)
| quantity | value |
|---|---|
| L1: G(s3) - G(s3^-1) = q - 1/q, all three contexts | holds exactly |
| G(s3 \| Wc) (lone edge letter) | 0.612688037146 = z_D exactly |
| G(c \| Wp) (cycle-closing letter) | 0.608533540614 = 0.99322 z_D |
| G(D2a \| Wc, Wp, Wk), full twist inside node 1 | 1.440435034 in all three (constant) |
| G(D2b \| Wc, Wp, Wk), twist on strands 3-5 across an interface | 1.437969358, 1.793448832, 1.777686499 |
| L2: G(D2a D2c \| Wk) versus G(D2a)G(D2c), disjoint nodes 1 and 3 | equal exactly (rel deviation 0) |

## Against the preregistered predictions
* P1 held (L1 exact, but it is just the Hecke relation).
* P2 was mis-specified as written. It said G(s3|Wp) = z_D, but Wp already contains s3, so that value (1.8412) is s3 squared in context and is not an edge share. The intended check G(s3|Wc) = z_D holds exactly. The closing-letter value 0.99322 z_D matches the earlier probe.
* P3 FAILED: the twist inside a node is context independent (constant 1.440435034). Only the interface-straddling twist D2b depends on context (1.7934 on the open path, 1.7777 once the cycle closes, a 0.9% drop, the same sign and rough size as the 0.7% closing-edge deficit).
* P4 FAILED: L2 holds exactly for operators on disjoint nodes.

## Reading
Intra-node operators behave like a fixed, series-composing factor (exactly the conductance picture: context independent, multiplicative). Operators that straddle a node interface are context dependent and respond to the cycle closing by a deficit of about 1%. The two cycle effects (closing letter 0.7%, interface twist 0.9%) are the same small closing effect seen two ways. This is a structural analogy at scope (a): it shows which operators behave as fixed conductances and which see the cycle, and it yields no capacitance value, no sub-Planck gap and no connection to the 0.98 / 0.90 / 0.61 shares. To be cross-read against the capacitor thread when its audit lands.
