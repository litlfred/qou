# RT-3 round-trip blind audit, pass 45 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 80 --offset 0` (population 922) with audited labels skipped; packets 41–60. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:projector-share-port-bound |
| P02 | lem:quasi-spin-seniority-energy |
| P03 | prop:hoefsmit-V21-cos-symmetrization |
| P04 | prop:three-parameters-wedderburn |
| P05 | thm:groebner-shirshov-energy |
| P06 | prop:surreal-rate-calculus |
| P07 | thm:two-stage-weinberg-chiral-threshold-rg |
| P08 | lem:piece-a-specht-character-trace |
| P09 | prop:mobius-energy |
| P10 | prop:demazure-fiber-markov-trace |
| P11 | prop:joint-galois-braid-discharged |
| P12 | prop:knot-indexed-convolution-grid |
| P13 | prop:symbolic-character-table |
| P14 | prop:wigner-spin-isospin-singlet |
| P15 | prop:fibre-functor-atlas |
| P16 | thm:hecke-level-one-klr |
| P17 | lem:topological-mass-cat-descended |
| P18 | thm:cottingham-charge-sq-and-jucys-murphy-hyperfine |
| P19 | prop:fiber-adjoint-orbit-observability |
| P20 | prop:pair-graph-regime-trichotomy |

## Lean proof class

G 2 (P02, P16); A 3 (P06, P09, P15); T 15 (P18 borderline). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P03 | The displayed "Hoefsmit seminormal matrices" are not a representation of H₃(q): with ρ(σ₁) = [[d₁, b], [b, d₂]], ρ(σ₀)ρ(σ₁)ρ(σ₀) − ρ(σ₁)ρ(σ₀)ρ(σ₁) has (1,1) entry (q⁴+1)/(q³+q) ≠ 0 (sympy, using b² = d₁d₂ + 1). With the diagonal swapped, [[d₂, b], [b, d₁]], the braid relation holds exactly. Items 1–2 (trace, determinant, quadratic) hold either way. b need not exist in R (b² = 3/4 at q = 1 over ℚ). | verified |
| P20 | The cases defining r(A) overlap at A = 2: C(2,3) = 0 gives regime I, and C(2,2) = 1 > 3·2 − 6 = 0 gives regime III. Item 1 says r(2) = I, so regime III needs C(A,3) > 0. | verified |
| P11 | The hypotheses make the braid action trivial, so the commutation is vacuous for the conjecture it names; Lean reduces to "conjugation fixes central elements". | agent |
| P07 | B₃^LR in item 3 is not defined; the identity holds iff B₃^LR = 40N_g − 330. | agent |
| P09, P10 | Tautological Lean (P09 is the assumed limit `hlim`); y_λ undefined in P10. | agent |
| P18 | ΔE_EM undefined; the item 3 eigenvectors depend on an unstated basis. | agent |
| P13 | The table leaves out the self-conjugate shape [2,2]. | agent |
| P12 | An inverse letter in `braidWordImage` is the inverse generator only when q·qi = 1, not assumed. | agent |
| P04–P07, P18 | Model narrative inside the statement block. | agent |

## Owner decisions surfaced

Two more verified fixes (P03 matrix diagonal, P20 regime overlap), for the next card.
