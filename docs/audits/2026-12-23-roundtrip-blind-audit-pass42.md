# RT-3 round-trip blind audit, pass 42 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 920) with audited labels skipped; packets 41–60 of the run after pass 39. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:fcc-site-sum-ball-limit |
| P02 | prop:brings-is-qou |
| P03 | prop:qbeta-canonical-markov-weights-explicit-instance |
| P04 | prop:b1-torus-knot-rows-theorem |
| P05 | prop:nucleon-ordering-factorization |
| P06 | thm:pre-transcription-functor-boundary-spine |
| P07 | prop:fusion-rule-semisimple |
| P08 | thm:bar-involution-cosymmetry-folding |
| P09 | prop:generator-volume-decomposition |
| P10 | thm:color-tube-extensive-channel-and-spectral-pair-weight |
| P11 | prop:bring-trilog-imaginary-tate-rational |
| P12 | prop:q-codifferential-formula |
| P13 | prop:colour-singlet-invariants |
| P14 | prop:graded-markov-trace-from-gs-filtration |
| P15 | thm:optimal-normal-form-valley |
| P16 | thm:type-b-muon-equipartition-discharge |
| P17 | prop:delta-pre-archimedean |
| P18 | prop:self-dual-loop-sign |
| P19 | thm:composite-beta-shape-and-benchmark-upgrade |
| P20 | prop:atom-word-exists |

## Lean proof class

G 1 (P01); A 2 (P04, P10); T 17. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P19 | The proof's 4C₂ table: with its own formula 4C₂(λ) = 4Σλᵢ² + 4Σ(5 − 2i)λᵢ − (Σλ)², the parents and daughters at (27,33), (38,52), (55,82), (83,127) are 96/48, 308/252, 951/831, 2300/2100, not 84/36, 168/112, 495/375, 1140/940 (recomputed). The differences 48, 56, 120, 200 are right. Item 2 also writes the reduced Q^3D − Q_TM as Q_n − ΔE_Coul; it is (Q_n − Q_TM) − ΔE_Coul. | verified |
| P08 | Item 2: "d_fold = f + m = ⌈d/2⌉" with d = f + 2m holds only for f ≤ 1 (f = 2, m = 0: d_fold = 2, ⌈d/2⌉ = 1). In general d_fold = (d + f)/2. The "factor of eight" applies to the invariant block alone; the displayed 4(m³ + m³) counts both blocks. | verified |
| P15 | "the adjacency and chain-collapse ideals I₈ and I₉" of H_A(q): every σᵢ is a unit of H_A(q) (σ(σ − h) = 1), so a two-sided ideal containing a word is the whole algebra. I₈, I₉ must be ideals of the word monoid or rewriting rules, and the statement should say so. The reader also notes that the absorption rule as recalled absorbs single generators (empty prefix). | verified |
| P07 | The SO(3) vector representation meets the stated hypotheses, yet End(V⊗V) is 3-dimensional, not R×R; over a ring the "two copies agree" counting step also needs the cup–cap image to be the Temperley–Lieb generator. | agent |
| P05 | Independence of the ordering needs the multiset of crossing factors to be independent of π. | agent |
| P04 | The last conjunct restates `kashaev_growth` once vol = 0. | agent |
| P08, P10, P18 | Unused hypotheses (reader A). | agent |

## Owner decisions surfaced

Three more verified fixes (P08, P15, P19), for the next card.
