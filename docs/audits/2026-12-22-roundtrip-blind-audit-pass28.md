# RT-3 round-trip blind audit, pass 28 (2026-12-22)

Bean qou-da6d. Sampler: `python3 scripts/roundtrip-blind-sample.py 60 --offset 770`, first 20 labels not already in an RT-3 record. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:confined-knot-binding |
| P02 | prop:fcc-missing-bond-quadrupole-stiffness |
| P03 | prop:isospin-singlet-binds-more |
| P04 | prop:markov-trace-ratio-exact |
| P05 | prop:feynman-categorical-trace |
| P06 | lem:topological-mass-transient-localisation |
| P07 | prop:dirac-square-varying-parameter |
| P08 | thm:isobaric-perturbation-wigner-and-atomic-rearrangement |
| P09 | thm:markov-trace-ring-level |
| P10 | prop:shadow-price-continuity |
| P11 | prop:transseries-instanton-beyond-all-orders |
| P12 | thm:explicit-central-idempotent-cross-checks |
| P13 | lem:qou-exists-axiom-4 |
| P14 | prop:fivetwo-dt-spectrum-split |
| P15 | prop:torus-knot-genus-four-unique |
| P16 | prop:confinement-operator-selection |
| P17 | prop:spin-not-from-so3-frame |
| P18 | prop:tau-leptonic-universality |
| P19 | prop:tetrahedron-edge-q-weyl-bridge |
| P20 | thm:centre-cocentre-descent |

## Lean proof class

G 7 (P02, P09, P11, P12, P16, P17, P20); A 1 (P18); T 3 (P03, P06, P14); W 9 (P01, P04, P05, P07, P08, P10, P13, P15, P19). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P14 | Commentary: "the amphichiral collapse — all four readings equal, as they are for 4₁" is false. For 4₁, dt⁺ = dt⁻ = 3, so the sum is 6 and the difference 0; the two members coincide and the odd part vanishes, but the four readings are not equal. | verified |
| P19 | Item 3 works over R = ℤ[[q]], which does not contain q⁻¹, so the dilation F(x) ↦ F(q⁻¹x) is not defined on R[[x]]. Use ℤ((q)), or restrict the operator to the blocks B_Δ,N. | verified |
| P12 | Item 3 (bar invariance) needs an automorphism of the coefficients sending q to q⁻¹, which a general field K with a fixed generic q does not have (K = ℝ, q = 2). State it over K(q), or as a map H_n(K,q) → H_n(K,q⁻¹). The remark that the bar involution "is the symmetry of non-abelian Stokes path reversal" is unsupported. | verified |
| P09 | Proof: the 2×2 Jimbo block "with diagonal entries 0 and q − q⁻¹" does not say which ordered pair of colours carries q − q⁻¹; item 4 holds only for one placement. | verified (statement of the gap); placement dependence agent |
| P07 | Proof opens "All five items", but the proposition has six. | verified |
| P08 | Citations: the seniority pairing energy cites Gallagher–Moszkowski (1958), which is about odd–odd coupling rules; Racah is not cited. Thomas–Fermi–Scott cites Bohr–Wheeler (1939), a fission paper; Scott (1952) is not cited. Item 2 is titled "Wigner supermultiplet invariance" although the text says C_kink is not the SU(4) Casimir. | verified |
| P04 | "Exact up to a global scalar that cancels in every ratio": the factor (−q^(−3/2))^(−w) depends on each braid's writhe and C(n,q) on its strand count, so it is not global unless writhes and strand counts agree. | verified |
| P03 | Proof: "every factor on the right is a sum of even powers of q", but the denominator q(q²+1) has the odd factor q. The result holds for every real q ≠ 0, not only q > 0. | agent |
| P16 | Crossing-minimality selects 𝓑₃ only up to cyclic rotation and inversion: four six-crossing words have all three properties. | agent |
| P02 | Leg C could not reproduce the "3/16" anisotropy from item 1 (it finds spreads 1/8 and 3/32); leg D reproduced 3/16 with its own reading. Needs the normalisation stated. | agent |
| P01, P05, P06, P10 | Undefined symbols or definitions presented as consequences; P06 has unproved support and disjointness steps. | agent |

## Owner decisions surfaced

One card: apply the seven verified fixes above in one PR.
