# RT-3 round-trip blind audit, pass 27 (2026-12-22)

Bean qou-da6d. Sampler: `python3 scripts/roundtrip-blind-sample.py 60 --offset 720`, first 20 labels not already in an RT-3 record. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). Every finding marked **verified** was rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | thm:hoefsmit-ew-cell-content |
| P02 | thm:gluing-equations-do-not-detect-hyperbolicity |
| P03 | prop:twisted-cocycle-lift |
| P04 | lem:bar-involution-parity-decomposition |
| P05 | prop:macdonald-hook-telescope |
| P06 | lem:su2-emergence-volume-determinant |
| P07 | prop:c-equals-bar-iff-all-1dim |
| P08 | prop:explicit-alpha-k-h3 |
| P09 | prop:antiparticle-crossing-reversal |
| P10 | prop:habiro-residue-sum-equivalence |
| P11 | prop:habiro-pochhammer-bridge |
| P12 | prop:a2-from-three-strands |
| P13 | thm:birthday-axioms-do-not-pin-the-birthday |
| P14 | prop:cottingham-np-split |
| P15 | prop:cabibbo-flavor-breaking-and-exchange-moment |
| P16 | prop:bar-involution-plancherel |
| P17 | prop:lambda-scale-aether-form |
| P18 | prop:lepton-mass-rule-loop-form |
| P19 | prop:hadron-unique |
| P20 | prop:categorical-mass-markov |

## Lean proof class

G 7 (P05, P06, P07, P10, P13, P16, P20); A 1 (P08); T 4 (P04, P11, P18, P19); W 8 (P01, P02, P03, P09, P12, P14, P15, P17). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P09 | Proof, item 3: with E = n₊q − n₋q⁻¹, the antisymmetric weight q − q⁻¹ is multiplied by ½(n₊ + n₋), not by n₊ + n₋. | verified |
| P12 | Proof: (½,⅓), (−½,⅓), (0,−⅔) has sides 1, √5/2, √5/2 in plain (I₃, Y) coordinates; it is equilateral only with Y scaled by √3/2. Statement item 3: the 2π/3 angle is π − π/m₁₂ with m₁₂ = 3, not the Coxeter number h (they coincide for A₂). | verified |
| P10 | The factor (u⁴+1)² has its roots at q = u² = ±i, not at q = −1. The value −0.749652466379 is the cyclotomic principal part evaluated at u₀ (witness `markov-pipeline-cross-validation`, `u_plane_pp_cyclotomic_roots_u0_term6`). The same slip is in docs/audits/2026-11-28-uabo-markov-cross-validation-convention-d.md. | verified |
| P02 | "only then does the triangulation describe a hyperbolic structure": a geometric solution of the edge equations gives a possibly incomplete structure (complete when the cusp equations also hold), and a hyperbolic manifold can have triangulations with no geometric solution, so "only then" and "positivity is what detects hyperbolicity" overstate. | verified |
| P13 | Keeps construction history ("An earlier form of this claim asserted…"), against the 2026-12-07 ruling. | verified |
| P17 | "p(4) = 5 … half-symmetric count yields exactly 5/2" conflates p(4)/2 with Σf^λ/4 = 10/4 (H₄ dimensions 1+3+2+3+1); "structurally derives the leading volume-density term" is not shown. | verified |
| P06 | The header calls the lemma conditional on the rank-naturality conjecture, but the lemma as stated is unconditional (det g = 1 from (det g − 1)c = 0 with c not a zero divisor); the condition belongs to its application. | verified |
| P11 | "inherits transcendental dependence on Vol(4₁)": Vol(4₁) is not known to be transcendental or even irrational. The printed ratio 136.071/24.227 = 5.6165 is shown as 5.616 (rounding of the inputs; not rechecked). | verified (first), agent (second) |
| P04, P11, P18, P19 | Lean class T: the statement restates a hypothesis or a definition, or holds in any ring. | agent |
| P05, P08, P15, P20 | Unstated conventions (Hecke quadratic relation, bilinear form, normalisation of the Markov trace under stabilisation). | agent |

## Owner decisions surfaced

One card: apply the eight verified fixes above in one PR.
