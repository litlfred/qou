# RT-3 round-trip blind audit, pass 36 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 41–60 of the run after pass 33. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:level-selection-not-linear |
| P02 | prop:confinement-level-all-braids |
| P03 | prop:categorical-q-ext-deriv-exists |
| P04 | prop:thurston-volume-additivity |
| P05 | prop:dt-spectrum-bar-eigenspace |
| P06 | prop:vertex-algebra-relations |
| P07 | prop:tl-braiding-quadratic |
| P08 | prop:bring-frobenius-traces |
| P09 | prop:fiber-adjoint-involution |
| P10 | prop:explicit-alpha-k-h4 |
| P11 | prop:q-casimir-exists |
| P12 | prop:order-of-magnitude-screen |
| P13 | prop:mass-identity-unique |
| P14 | prop:genus-filtration-ideal |
| P15 | prop:gb-residue-spectral-sum |
| P16 | thm:klein-icosahedral-quotient |
| P17 | prop:wedderburn-bratteli-recursion |
| P18 | prop:tm-gs-normal-form |
| P19 | prop:binding-functional-is-the-log |
| P20 | thm:reeb-hodge-continuum-maxwell-limit |

## Lean proof class

G 3 (P11, P12, P14); A 0; T 17. No sorry, axiom or native_decide in the proofs shown. Reader B asks for `#print axioms` on P09 (it cites `exists_axiom_2_observability`) and on P08 (`IsWeilZeta` by `inferInstance`).

## Findings

| # | Finding | Status |
|---|---|---|
| P05 | "the figure-eight's chiral partner 5₂": 4₁ is amphichiral and 5₂ is a different knot; 5₂'s chiral partner is its mirror. The phrase should read "the chiral knot 5₂". The two citations also give different sections (§3.2, §5.3) for the same equations (96)–(98). | verified |
| P04 | "Every hyperbolic knot complement admits an ideal triangulation by tetrahedra", each "determined up to isometry" by its shape: whether every cusped hyperbolic 3-manifold has a geometric ideal triangulation is open. What holds is Vol = Σ D(zᵢ) for any ideal triangulation whose shapes solve the gluing and completeness equations, negatively oriented tetrahedra counting negatively (Neumann–Zagier; Francaviglia). "The sum does not depend on the triangulation" needs the same qualifier. | verified |
| P16 | The order-4 exclusion says a fixed point of T is x = τy. T[x:y] = [τx + y : x − τy] fixes the zeros of x² − 2τxy − y², and x = τy is not one (it gives −(τ²+1)y² ≠ 0). The conclusion survives: a common zero with x² + y² = 0, x = ±iy, forces τ = ±i, so τ² = −1, and with τ² + τ = 1 this gives 5 = 0. | verified |
| P10 | The dual-basis table holds for σ = q⁻¹T, not the T² = (Q−1)T + Q normalisation named; "any commutative ring" needs the denominators to be units. | agent |
| P20 | Item 4: the q² weight on the z-term is not derived (equal spacing gives 1). | agent |
| P13 | Frobenius forms differ by an invertible element of A, not in general by a unit of R; 𝔪 is undefined in the statement. | agent |
| P02 | True only with the section hypothesis that every e i ≠ 0. | agent |

## Owner decisions surfaced

Folded into the open card: three more verified fixes (P04, P05, P16).
