# RT-3 round-trip blind audit, pass 29 (2026-12-22)

Bean qou-da6d. Sampler: `python3 scripts/roundtrip-blind-sample.py 60 --offset 820`, first 20 labels not already in an RT-3 record. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | lem:piece-a-hook-content-identity |
| P02 | prop:wedderburn-trace-identity |
| P03 | prop:alpha-em-specht-exclusion-and-two-loop-monotone |
| P04 | prop:ground-state-ordering |
| P05 | prop:rj-canonical-inner-product |
| P06 | prop:markov-pair-z2 |
| P07 | prop:balanced-holonomy-exclusion |
| P08 | prop:delta-max-uniform-bound |
| P09 | prop:jet-tower-convergence |
| P10 | thm:aether-coend-growth-and-tl-trace |
| P11 | thm:homogeneous-lawvere-eudoxus-surreal-cuts |
| P12 | lem:jones-mobius-diagonal |
| P13 | prop:wz-eps-laplacian-vanishes |
| P14 | prop:bounded-width-trace-cost |
| P15 | prop:q-ilp-crystal-limit |
| P16 | prop:q-exponential-unique |
| P17 | prop:bond-factor-tree-vs-cycle |
| P18 | prop:isotope-word-equivalence |
| P19 | prop:color-elliptic |
| P20 | prop:frobenius-lepton-meson-bridge |

## Lean proof class

G 8 (P01, P04, P05, P09, P13, P15, P17, P20); A 5 (P06, P08, P10, P12, P16); T 1 (P18); W 6 (P02, P03, P07, P11, P14, P19). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P12 | "Then C(ϱ) is the Jones polynomial of K": a raw Markov trace tr_M(ρ(β_K)) depends on the braid, not only on its closure; it becomes J_K only after the writhe factor and the [2]^(n−1) normalisation (as in prop:markov-pair-z2). The conclusion, and the isotopy-invariance reading built on it, need that normalisation. | verified |
| P08 | β_D = σ₀ ∈ B₂ closes to the unknot, not the Hopf link; "the level-0 Markov trace of the Hopf link" should say unknot (the Hopf link is the closure of σ₀², trace hz + 1). | verified |
| P20 | Over an integral domain with [2]_q ≠ 0, V_(2,1) restricted to H₂ need not split: the idempotents (σ ± q^∓1)/[2]_q need [2]_q to be a unit. | verified |
| P10 | Proof, item 3: q(q−1)(1−q_i)m_p − (q−1)²m_p equals (q−1)m_p(1 − q q_i), not (q−1)m_p(q q_i − 1). The value is still 0 since q q_i = 1. | verified |
| P03 | The "formal q-derivative D_q" is the ordinary derivative d/dq of q[9]_q[10]_q (D_q(1) = 90), not Jackson's q-derivative; rename. | verified |
| P04 | Commentary: "near z = −q⁻¹ … (at q = 11/10, z = 0, for instance)": z = 0 is not near −q⁻¹ ≈ −0.909. "Interleaving refuted for A ≥ 4" rests on one counterexample in a finite sweep. | agent |
| P16 | The sketched route to rigidity (D_q lowers degree) would force every D_q-fixed element to vanish, contradicting the existence of the q-exponential; the hypotheses ("sharing D_q") are ambiguous. | agent |
| P06, P11, P19 | Indexing of σ₀ ∈ H₁ vs σ₁ ∈ B₂ (P06); the genetic-sum "contains" claim (P11); the colour fibre has three points only off the discriminant (P19). | agent |

## Owner decisions surfaced

Added to the open card with passes 27 and 28: apply the five verified fixes above.
