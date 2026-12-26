# RT-3 round-trip blind audit, pass 35 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 21–40 of the run after pass 33. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:categorical-lagrangian-exists |
| P02 | lem:brings-euler-characteristic |
| P03 | prop:meridian-holonomy-boost |
| P04 | prop:categorical-dq-squared-curvature |
| P05 | prop:meson-em-sinh-closed-form |
| P06 | prop:weak-vertex-left-projector |
| P07 | prop:complexified-cartan-modular-double-hitchin |
| P08 | prop:figure-eight-reeb-rotation |
| P09 | prop:mtower-nucleon-colour-recurrence-and-jtp |
| P10 | prop:y-lambda-closed-form-wenzl-bridge |
| P11 | prop:descent-condition |
| P12 | prop:x5-bring-weight-identification |
| P13 | prop:wigner-coefficient-from-channel-split |
| P14 | prop:discrete-vortex-spectrum |
| P15 | lem:yekutieli-leading-coefficient |
| P16 | prop:r-matrix-braiding-structure |
| P17 | thm:gqou-multiindex-transfer-and-quantum-pressure-unification |
| P18 | prop:crystal-isospin-degeneracy |
| P19 | thm:ideal-tetrahedron-law-of-sines |
| P20 | thm:categorical-polyjets-and-q-perturbations |

## Lean proof class

G 4 (P05, P10, P11, P12); A 2 (P13, P15: the Stokes expansion is a class field); T 14. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P13 | "Since N_even = A²/4 + O(A)": λ is a spin–isospin shape, so it has at most 4 rows, and c(λ) ≥ A²/8 − O(A) (balanced rows of A/4 give 4·(A/4)²/2 = A²/8). Then 4N_even = A(A−1) − 2c(λ) gives N_even ≤ 3A²/16 + O(A) for every admissible ψ. The leading isospin term from item 3 is then −(2/3)zΔ·T(T+1)/A, so κ_W = (2/3)zΔ, and at z = 12, κ_W = (32/3)(w_pn − w_like), not 8(w_pn − w_like). Items 1–4 themselves are right. | verified |
| P20 | Remainder transfer: S is defined as D_M q^(dM), but the clearing sentence shows that a degree-d integer polynomial in the truncations is cleared by D_M^d q^(dM). S should be D_M^d q^(dM). | verified |
| P03 | "only at a root of unity (\|q\| = 1) is it a compact U(1) spin": \|q\| = 1 is the unit circle, which contains non-roots of unity (q = e^i). Say "on the unit circle". | verified |
| P05 | The proof announces four equal expressions and derives three. | agent |
| P17 | The 35 → 35 injectivity is asserted "by evaluation" with nothing shown. | agent |
| P11 | If the g_ij take values in O^×, every κ_n is 0, so items 1 and 3 say nothing. | agent |
| P07 | The modular swap works only if q = q̃. | agent |
| P10 | Real r inside Schur polynomials that need integer r. | agent |
| P13 | `thm` restates `hContact` times 4 (reader A). | agent |

## Owner decisions surfaced

Folded into the open card: three more verified fixes (P03, P13, P20).
