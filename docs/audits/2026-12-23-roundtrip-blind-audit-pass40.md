# RT-3 round-trip blind audit, pass 40 (2026-12-23)

Bean qou-da6d. Sampler: `scripts/roundtrip-blind-sample.py 60 --offset 0` (population now 920, after the mass-theory chapter split) with audited labels skipped; packets 1–20. Four blind readers: A (Lean statement to English), B (Lean proof class), C (narrative proof only), D (md statement only). **verified** means rechecked by hand against the source; **agent** means a reader's note that was not rechecked.

## Sample

| # | Label |
|---|---|
| P01 | prop:categorical-coordinate-ring |
| P02 | prop:vertex-algebra-jet-relations |
| P03 | prop:qns-shell-tail-collapse |
| P04 | prop:figure-eight-stokes-leading |
| P05 | thm:kummer-bloch-wigner-identity |
| P06 | prop:inner-gamma-w-radiative-box-beta-shift |
| P07 | prop:residue-at-root |
| P08 | thm:row2-coulson-bent-and-bcs-alpha-preformation |
| P09 | prop:mass-categorical-descent |
| P10 | prop:force-carrier-bring-uniqueness |
| P11 | prop:trace-prefix-causal-site |
| P12 | prop:tannaka-krein-reconstruction |
| P13 | prop:reeb-coefficient-is-hbar-q |
| P14 | prop:tetrahedron-mirror-invariance |
| P15 | prop:unitarity-does-not-fix-frobenius-positivity |
| P16 | thm:droplet-isobaric-and-davies-nix-slope-laws |
| P17 | prop:cyclotomic-trilog-imaginary-closed-form |
| P18 | prop:frobenius-pairing-unique |
| P19 | prop:dirac-power-expansion |
| P20 | lem:degree-max-plus-homomorphism |

## Lean proof class

G 5 (P01, P05, P17, P19, P20); A 1 (P09); T 14. No sorry, axiom or native_decide.

## Findings

| # | Finding | Status |
|---|---|---|
| P17 | "Im Li₃(ζ_n) = (n−1)(n−2)π³/(3n³)" holds for ζ_n = e^(2πi/n) only. From Σ sin(kθ)/k³ = π²θ/6 − πθ²/4 + θ³/12 on [0, 2π], θ = 4π/5 (ζ₅²) gives 2π³/125, while the formula gives 4π³/125. Name ζ_n = e^(2πi/n); the narrative's "Galois conjugates" then need the general θ formula. "Depth-3" should be "weight-3". | verified |
| P04 | "For m ∈ ℤ … as formal power series": for m ≤ −2 the exponent n(n+1)/2 + mn is negative (−1 at m = −2, n = 1), so these are Laurent series. Only m ∈ {−1, 0} is used; restrict to m ≥ −1. | verified |
| P20 | "an ordered commutative ring": item 2 needs positive × positive to be positive. Under the componentwise order on ℤ × ℤ, f = (1,0)q and g = (0,1)q have fg = 0; under the weak linear order, ℤ[ε]/(ε²) fails the same way (pass 31, P06). Say strictly ordered. | verified |
| P15 | If "antipode" means a Hopf antipode, S = id fails: μ(S⊗id)Δ(aᵢ) = wᵢaᵢ but ηε(aᵢ) = wᵢ(a₀ + a₁). | agent |
| P08 | Holds only under one Nilsson convention. | agent |
| P14 | Needs [k]_q ≠ 0. | agent |
| P05 | The proof sketch and the scope remark contain errors. | agent |
| P03, P06, P16 | Hypotheses used but not stated. | agent |

## Owner decisions surfaced

Three more verified fixes (P04, P17, P20), for the next card.
