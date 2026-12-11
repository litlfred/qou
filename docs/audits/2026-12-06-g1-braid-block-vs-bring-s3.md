# G1: braid-block S3 versus Bring-monodromy S3 (2026-12-06)

Scope (a). Follows [2026-12-06-hecke-quantum-involution-semidirect-s3.md](2026-12-06-hecke-quantum-involution-semidirect-s3.md).

## Literature
S3 has no outer automorphisms, so any two S3's are abstractly isomorphic by a map unique up to
inner automorphism; the content of G1 is therefore only equivariance. The B3 → SL(2,Z) → SL(2,F5) →
A5 chain is in the corpus (`BringBraidIcosahedral`); N_{A5}(Z3) = S3 is standard.

## Preregistered test (`computations/probes/s3_g1_f5/PREREG.md`, committed before running)
Prediction: at the F5 specialisation K = σ0·J is an odd element of PGL2(F5) = S5, so ⟨c,K⟩ is an S3
not inside A5, hence not N_{A5}(Z3). **Falsified.** Exact result: c has order 3, K has order 2 and is
even, |PGL2(F5)| = 120, c has 6 inverters (3 even, 3 odd), and ⟨c,K⟩ has order 6 inside A5. So at this
specialisation the braid-block S3 **is** N_{A5}(⟨c⟩) (order 6 inside A5). The guess failed because
det J = −1 = 2² is a square mod 5, so the mirror J is projectively inner there. The earlier idea
"θ ↔ S5∖A5 swap" is therefore not supported at F5.

## Status table
| Claim | Status |
|---|---|
| Over ZMod 5: braid relation, c³=−1, J inverts s0 and s1, J²=1, K²=1, K c K = c⁻¹ = −c² | Lean (`decide`), `HeckeS3BringBridge.f5_*` |
| ⟨c,K⟩ = N_{A5}(⟨c⟩) at the F5 image | exact probe (finite), not Lean |
| Equivariance hypothesis (φ : Perm(Fin 3) → G, shift ↦ c, swap ↦ K) | **named hypothesis, not proved** (`BraidBlockBringEquivariance`) |
| Hypothesis ⇒ K c K⁻¹ = c⁻¹ | Lean |
| Generic-q equivariance with the Bring cover (3 strands ↔ 3 sheets; θ ↔ ruling swap) | Reading, open |

Caveat: the generic block has no q with q²=−1 (S1 needs (q²+1)⁻¹), so F5 is checked through the SL2
image of B3, not through the Hecke block formulas. Nothing here is wired.
