# RT-3 round-trip blind audit, pass 43 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 80 --offset 0` (population 922) with audited labels skipped; packets 1–20. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:nilpotent-fixed-flag-count |
| P02 | thm:springer-from-point-counts |
| P03 | prop:weak-kms-passivity-and-neutron-lifetime |
| P04 | prop:bn-mtc-action |
| P05 | prop:bohr-model-from-scale-balance |
| P06 | prop:tangent-cosimplicial-group |
| P07 | prop:pairwise-interaction-decomposition |
| P08 | prop:braiding-dirac-twist-defect |
| P09 | prop:q-tetrahedron-algebra-leonard-hinge-bridge |
| P10 | prop:hoefsmit-toroidal-ladder-locus |
| P11 | prop:inductive-gb-reduction |
| P12 | prop:schur-weyl-mass-decomposition |
| P13 | prop:quasi-spin-pairing-gap |
| P14 | thm:two-component-seifert-orbital-and-spin-stats |
| P15 | thm:surface-symmetry-skin-and-alpha-quartet |
| P16 | prop:causal-chirality-sheaf |
| P17 | prop:colour-singlet-exterior-flavour-symmetric |
| P18 | prop:positive-word-degree |
| P19 | lem:topological-mass-holonomy |
| P20 | thm:garside-amphichirality-and-strong-cp-vanishing |

## Lean proof class

G 3 (P01, P10, P18); A 3 (P02, P03, P11); T 14. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P09 | The proof gives, for a perimeter generator U with trace [2] = q + q⁻¹ and determinant 1, "U³ = (q² + q⁻²)U − [2]I". From U² = [2]U − I, U³ = [2]U² − U = ([2]² − 1)U − [2]I = [3]U − [2]I, with [3] = q² + 1 + q⁻². The q-Serre conclusion still holds. | verified |
| P13 | "For every m ≥ 0, the states S₊ᵐφ₀, S₊ᵐ⁺¹φ₀, S₊ᵐφ₁ … are eigenvectors": they vanish once m ≥ Ω (quasi-spin multiplets of spin Ω/2 and (Ω−1)/2), and a zero vector is not an eigenvector. The range is 0 ≤ m ≤ Ω − 1; there E₀(m) + E₀(m+1) − 2E₁(m) = −GΩ holds. | verified |
| P06 | Item 3's "iff Ω¹ = 0" holds with σ¹ = r_T(A) and fails with σ¹ = T(r_A); the statement does not say which. | agent |
| P19 | Nothing says τ̂_n(α) is the curvature of ∇_A, so the non-abelian Stokes step does not apply; hypothesis (c) is unused. | agent |
| P20 | The mirror identity of the cleared trace is asserted from q^N − q^(−N) = h[N] alone. | agent |
| P05 | 4C + 1 = n² holds for the sl₂ Casimir, not for the content sum of a one-row diagram; C is not defined. | agent |
| P04 | "cannot be dropped" needs a simple current with c² = id, which is not given. | agent |
| P10 | The q-version forces α = −½ only when q has no non-trivial roots of unity. | agent |
| P09, P12 | Measured values (B_AME, "5–20 % drift") inside the statement block. | agent |

## Owner decisions surfaced

Two more verified fixes (P09, P13), for the next card.
