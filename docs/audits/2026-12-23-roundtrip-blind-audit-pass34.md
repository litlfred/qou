# RT-3 round-trip blind audit, pass 34 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 1–20 of a fresh run after pass 33. P03 repeats a pass 32 label (the skip pattern missed its capital letter; now fixed), so this pass adds 19 labels. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:confinement-phase-boundaries-semialgebraic |
| P02 | prop:bring-orbifold-reflection-quotients |
| P03 | cor:jet-prolongation-C (repeat of pass 32; not counted) |
| P04 | prop:tensor-operator-triangle-selection |
| P05 | prop:mass-element-nf |
| P06 | prop:quantum-dilog-convergence |
| P07 | prop:polynomial-bar-involution |
| P08 | prop:shell-structure-eigenvalues |
| P09 | thm:wedderburn-mass-formula |
| P10 | prop:crossing-energy-gap |
| P11 | prop:chirality-writhe-ribbon-derivation |
| P12 | prop:three-halves-structural-factor |
| P13 | prop:observation-energy |
| P14 | prop:t-beta-markov-frobenius-collapse-general |
| P15 | prop:discrete-energy-circulation |
| P16 | thm:spectral-duality-and-cleared-clark-saddles |
| P17 | prop:q-integer-square-bounds |
| P18 | prop:vacuum-loop-extension |
| P19 | prop:tau-assignment-tower-square |
| P20 | prop:collision-fusion-bond-gaps |

## Lean proof class

G 2 (P05, P06); A 1 (P13, assumed Lipschitz and energy fields); T 16; W 1 (P17, reader B). No sorry, axiom or native_decide.

The P17 W is an extraction artifact: the packet dropped the section variables `(hq : q * q' = 1) (h1 : 1 < q)` that `include hq h1` adds (`QIntSquareBounds`, lines 60–62). With them the statement is right. Verified.

## Findings

| # | Finding | Status |
|---|---|---|
| P19 | The proof's "Every Coxeter system" paragraph lists the cell as 1, s_i, s_j, s_i s_j, s_j s_i, s_i s_j s_i, while the base rung orders it so that right multiplication by σ₀ = s_i pairs (0,1), (2,3), (4,5). In the listed order right multiplication by s_i pairs (0,1), (2,4), (3,5) (s_j·s_i = s_j s_i, s_i s_j·s_i = s_i s_j s_i). The pairing (0,1), (2,3), (4,5) is left multiplication by s_i. Either list 1, s_i, s_j, s_j s_i, s_i s_j, s_i s_j s_i, or say left. | verified |
| P08 | "Each power corresponds to one R-I move … without altering the link type": Tⁿ is the matrix of σⁿ, and raising the power adds a crossing, which changes the two-strand closure T(2, n) (unknot, Hopf, trefoil, …). A Reidemeister-I curl contributes a framing scalar, not a factor σ. | verified |
| P12 | The muon line says ξ₂ = (3+h²)/(2+h²) "closes m_μ/m_e via Vol(4₁)/ħ_q² to 0.034 %", while the same line calls Vol(4₁)/ħ_q² the Cal_q calibration, which equals m_μ/m_e at q₀ by construction. At q₀, ξ₂ ≈ 1.489, so the product is 48.9 % off. The 0.034 % belongs to the superseded census reading and should move to fsh-guts. "Canonical for T(2,5)" also clashes with "the current muon word is T(2,4)". | verified |
| P05 | The a₃, a₅ table entries do not match the stated S_k fractions; the degree-cycling paragraph contradicts the table at n ≡ 0 mod 3. | agent |
| P14 | The twisted Gram form is degenerate at z = q³/(q²+1) and positive only below it, not for all z (remark). | agent |
| P11 | "amphichiral implies w = 0" is false as a general knot statement. | agent |
| P01 | With only the PSD constraints shown, T = 1 is strictly feasible everywhere, so Ω(P) = 𝒢 trivially. | agent |
| P10 | `h.gap_positive` is not a field of `HasYangMillsMassGap`; names promise more than the elementary statement. | agent |

## Owner decisions surfaced

Folded into the open card: three more verified fixes (P08, P12, P19).
