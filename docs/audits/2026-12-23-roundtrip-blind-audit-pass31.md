# RT-3 round-trip blind audit, pass 31 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914), with audited labels skipped before the packet loop, so the first 20 packets are the first 20 labels by hash not already in an RT-3 record. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:descartes-knot-eigenbasis-general-q |
| P02 | thm:dilogarithm-archimedean-limit |
| P03 | thm:cell-expansion-connected |
| P04 | prop:spin-orbit-ladder-ribbon-exclusion |
| P05 | prop:coend-ribbon-functional |
| P06 | prop:max-plus-composition |
| P07 | prop:markov-trace-gram-determinant |
| P08 | prop:jimbo-braiding-commutes-with-coproducts |
| P09 | prop:dirac-propagator |
| P10 | prop:fcc-bragg-reflection |
| P11 | thm:fai-projector-coadjoint-orbit-full |
| P12 | prop:binding-period-involution-statistic |
| P13 | prop:sw-period-residue-sum |
| P14 | prop:vacuum-ring-sqrt-q-criterion |
| P15 | thm:rogers-five-term-one-complex-argument |
| P16 | prop:operator-valued-combiner-convergence |
| P17 | prop:shell-closure-normal-form |
| P18 | prop:categorical-dq-squared-horizontal |
| P19 | lem:categorical-irreducible |
| P20 | prop:quantum-schur-weyl-duality |

## Lean proof class

G 4 (P06, P12, P18, P19); A 0; T 15 (P01–P05, P07–P11, P14–P17, P20: assembly of named lemmas); W 1 (P13, reader B). No sorry, axiom or native_decide.

The P13 W is a false alarm: `HolomorphicAtInfinity f` (ResidueTheorem/SumZero.lean) asks that the form f(z) dz be holomorphic at ∞, i.e. f(1/w)·w⁻² analytic at 0. For f = 1/z that is 1/w, not analytic, so 1/z is excluded and `sum_residues_eq_zero` is the residue theorem on ℙ¹. Verified.

## Findings

| # | Finding | Status |
|---|---|---|
| P04 | Item 3 and its proof call the shell-5, ℓ = 1, j = ½ level "1p₁/₂". In the paper's own 0-based radial labels (0f₇/₂ at N = 3, 0i₁₁/₂ at N = 6), N = 5, ℓ = 1 has n_r = 2, so it is 2p₁/₂; 1p₁/₂ is the N = 3 level. The energies (10 and 12 + 70D, doubled) and 35D + 1 ≤ 0 are right. | verified |
| P06 | "linearly ordered commutative ring" admits zero divisors under the weak axiom (0 ≤ a, 0 ≤ b ⇒ 0 ≤ ab): in ℤ[ε]/(ε²), lexicographic with ε > 0, the 1×1 arrays (εq)·(εq) = 0 break item 3. The Lean assumes `IsStrictOrderedRing` (0 < a, 0 < b ⇒ 0 < ab); the statement should say strictly ordered. | verified |
| P13 | "d/dz = (1/2t) d/dt acts on Laurent coefficients by e ↦ (e+2) f(e+2)": the multiplier is (e+2)/2, since (1/2t) d/dt sends tᵐ to (m/2) tᵐ⁻². The vanishing at e = −2 is unchanged. | verified |
| P17 | The statement speaks of an undefined "nuclear braid … constructed by sequential Hopf linking with alternating p–n filling", assumes q > 1 while counting rank over ℤ[q^{±1}], and its conclusion ("N(p,n) is in normal form", defined as the normal form) is a tautology. The Lean (`normalWords_basis_card`) proves the general fact: over any commutative ring, the normal words number (m+1)!, biject with the permutations, and the products of σ along them form a basis. The statement should say that. | verified |
| P20 | Step 2 upper bound: embedding HW_μ piecewise in HW_{μ−εᵢ} does not show HW_μ = 0 for non-dominant μ (N = 2, n = 3, μ = (1,2): the pieces sit in HW_(0,2) = 0 and HW_(1,1), of dimension 1). Dominance of highest weights needs its own argument (the U_q(sl₂) relation E Fᵏ v = [k][μᵢ − μᵢ₊₁ − k + 1] Fᵏ⁻¹ v). Step 2 lower bound: the trace of K^{⊗n} on ρ(E^λ_bb)V^{⊗n} is asserted to be s_λ(1, q², …), with no proof or citation. | verified |
| P02 | Clauses 2–3 are vacuous for η ≳ ½ (the points xqᵏ are about (1−q) apart). Harmless: the theorem is for every η > 0. | agent, not an error |
| P05 | Kassel's ribbon element must be central; not derived. | agent |
| P19 | The category must be abelian; not stated. | agent |
| P13 | The statement carries model narrative (colour cubic, jet levels, Wedderburn blocks) around the residue theorem on ℙ¹. | agent |

## Owner decisions surfaced

One card: apply the five verified fixes.
