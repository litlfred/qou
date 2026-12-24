# RT-3 round-trip blind audit, pass 32 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population 914) with audited labels skipped; packets 21–40 of that run, the 20 labels after pass 31. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:hecke-separable-quantum-integers |
| P02 | cor:jet-prolongation-C |
| P03 | prop:blockwise-functional-calculus |
| P04 | prop:su2-bundle-sphere-trivial |
| P05 | prop:helium-scale-balance |
| P06 | prop:categorical-chart-transition-semidirect |
| P07 | prop:categorical-dirac-operator-unique |
| P08 | prop:hecke-weight-trace-charge-symmetric |
| P09 | prop:partition-shadow-prices |
| P10 | prop:categorical-q-connection-gauge-inheritance |
| P11 | prop:fibre-functor-gerbe |
| P12 | prop:q-fourier-model-spectral-sobolev |
| P13 | prop:exact-two-loop-qcd-upward-compression |
| P14 | prop:categorical-lagrangian-unique |
| P15 | prop:chiral-holonomy-charge-symmetry |
| P16 | thm:categorical-trace-properties |
| P17 | prop:no-free-scale |
| P18 | prop:bar-self-dual-confinement-band |
| P19 | prop:vol-through-tau |
| P20 | prop:ohm-local-yang-baxter |

## Lean proof class

G 4 (P04, P06, P14, P20); A 1 (P19, the `VolumeConjecture` class field); T 15 (the rest: assembly of named lemmas). No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P13 | Item 2: "the cleared two-loop upward step satisfies 72π²(α^(N_f) − α^(N_f−1)) = 11(α^(N_f−1))³". The cited decoupling (Chetyrkin–Kniehl–Steinhauser 1997; RunDec, hep-ph/0004189, eqs. 19–20) is α^(N_f−1) = α^(N_f)(1 + (11/72)(α/π)² + O(α³)) at μ = m̄_Q(m̄_Q), so the upward step is −11, and the relation holds to O(α⁴), not exactly. The α_s values in the empirical comparison should be rechecked against the producer's sign. | verified (sign from the source) |
| P17 | Item 2 assumes "σ₀σ₁σ₀ torsion-free over R". That is weaker than what is used: R = ℚ×ℚ, B = ℚ by the first projection, σ₀ = σ₁ = 1, λ₀ = (1,1), λ₁ = (1,−1) satisfies the braid relation with λ₀λ₁ a unit, yet λ₀ ≠ λ₁ (B is torsion-free, since (0,1) is a zero divisor). The Lean assumes the right thing (`hfree : c • (s₀ s₁ s₀) = 0 → c = 0`); the statement should say that. | verified |
| P19 | (a) The statement says ρ: B_n → H_n(R,q) "is neither injective nor surjective". Not surjective, yes; but for q not a root of unity ρ is injective for n = 2 (σ has eigenvalues q, −q⁻¹), and for n = 3 (it contains the faithful reduced Burau representation of B₃); for n ≥ 4 faithfulness is open. (b) The proof's step 3 says the volume conjecture gives "0 when the complement is not hyperbolic"; the Murakami–Murakami form is the simplicial volume v₃‖S³∖K‖, which is non-zero for some non-hyperbolic knots (satellites with a hyperbolic piece). Also, a braid closure is in general a link. | verified |
| P16 | Item 3 writes tr(s·f) without saying which action; it holds for the left action s·f = λ⁻¹(s ⊗ id)λ ∘ f, as in the Lean, and can fail for the right action (bimodules over k×k). | verified |
| P12 | The proof says "[k]_q = [−k]_q"; in fact [−k]_q = −[k]_q, and what is used is [k]_q² = [−k]_q². q > 1 is used but not stated. | verified |
| P05 | Needs Z > 5/16 (2Z > J) for the minimum to be the quoted one. | agent |
| P09 | The four quantities of item 4 are not named; "≥ 8" does not follow from [4]_q ≥ 2. | agent |
| P13 | Measured values and σ-pulls sit inside the statement block; one pull rounds to −1.91σ, not −1.92σ. | agent |
| P07, P10, P14 | Tautological statements (reader A/D). | agent |

## Owner decisions surfaced

One card: apply the five verified fixes.
