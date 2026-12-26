# RT-3 round-trip blind audit, pass 33 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 41–60 of that run, the 20 labels after pass 32. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | lem:degree-one-braid-trivial-volume |
| P02 | prop:spin-labels |
| P03 | prop:q-beta-c-k-leading-bias-correction-identity |
| P04 | thm:hecke-radical-is-tl-kernel |
| P05 | prop:cauchy-log-uniqueness |
| P06 | prop:borromean-octahedral-tiling |
| P07 | cor:transcription-closed-readout |
| P08 | prop:markov-gram-star-positive |
| P09 | prop:stern-brocot-lawvere-cuts |
| P10 | prop:habiro-precision-ladder-equivalence |
| P11 | thm:folded-walk-jet-cutoff-and-interval-pruner |
| P12 | prop:meson-qcg-fusion-identity |
| P13 | prop:quantum-characteristic-classes-unique |
| P14 | prop:bring-discrete-sunset |
| P15 | prop:type-b-higgs-pole-split |
| P16 | thm:generation-completeness |
| P17 | cor:descartes-knot-eigenbasis |
| P18 | prop:adelic-reeb-restricted-product |
| P19 | prop:wenzl-qmn-synergy |
| P20 | prop:brane-boundary |

## Lean proof class

G 2 (P01, P05); A 0; T 18 (the rest: assembly of named lemmas, or definitional). No sorry, axiom or native_decide. Reader B notes that P15, P17 and P20 carry Prop fields in context structures that no theorem uses.

## Findings

| # | Finding | Status |
|---|---|---|
| P06 | Proof step 3 lists six face pairings (A, B, C, A⁻¹CA, CBC⁻¹, CBC⁻¹B⁻¹). The two octahedra have 16 faces; one, (∞, 0, i), is shared, so 14 faces need 7 pairings. One is missing from the list, so the hypotheses of Poincaré's theorem are not all given. | verified (count) |
| P06 | Item 1 ("β fixes (A, B, C)") depends on the Artin-action convention and the order of the crossings; the statement gives neither. It holds for σⱼ: (xⱼ, xⱼ₊₁) ↦ (xⱼxⱼ₊₁xⱼ⁻¹, xⱼ) with σ₀ applied first, not under the other two combinations. | agent (exact check) |
| P09 | "the brackets b_N/d_N increase, the brackets a_N/c_N decrease": right-multiplying by R = ⟨1 1; 0 1⟩ keeps the first column, so a_N/c_N is unchanged; right-multiplying by L keeps b_N/d_N. The monotonicity is weak at every step: say non-decreasing / non-increasing. | verified |
| P16 | "every knot K with Seifert genus g(K) ≤ 4, the knots embeddable in Bring's surface": Seifert genus bounds a spanning surface, not a surface the knot lies on. Every torus knot T(p, q) lies on a torus (so on a genus-4 surface) while g = (p−1)(q−1)/2 is unbounded. The identification is false; the statement already says the genus bound plays no role, so the parenthetical should go. | verified |
| P15 | Item 3's partial trace tr_(n,↑) = h⁴ holds in two of four R-matrix/strand conventions; in the other two it is h⁴(q⁶ + q² − 1)/q⁴. Item 4 puts the muon mass and a counterterm inside the statement. | agent |
| P11 | In a strictly ordered ring (q−1)^(N+1) = 0 forces q = 1, so the jet-truncation conjunct covers only that case. | agent |
| P13 | Proves a cocycle-change formula, not the uniqueness of the class the label promises. | agent |
| P03, P18 | Definitional statements. | agent |

## Owner decisions surfaced

Folded into the open pass 31–32 card: three more verified fixes (P06 pairing list, P09, P16).
