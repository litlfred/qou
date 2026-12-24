# Results: χ_λ of the A = 4 atom word, exact and certified

Bean `qou-fmoi`. Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md). Witness:
[`chi-a4-certified.witness.json`](chi-a4-certified.witness.json). Script:
[`chi_a4_certified_probe.py`](chi_a4_certified_probe.py).

## Outcome

All three preregistered checks pass.

- **Exact.** For each of the ten λ ⊢ 12 of `e_4[h_3]`, `χ_λ(W)` is recorded as an exact
  Laurent polynomial in `q^{1/2}` over ℚ (`chi_exact_laurent_half_exp`, up to 101 terms,
  denominators powers of 2 times 3). Route: 512 signed braid words, each through the Rust
  Geck–Pfeiffer kernel, combined with exact weights. No floating point.
- **Certified (P2).** At 400 bits, from the certified proton-pin ball `q0_ball(400)`, every
  relative radius is at most 7.3e-113 (largest at (6,4,2)).
- **Agreement (P1).** The exact polynomial evaluated on the q₀ ball overlaps the certified
  ball for all ten λ. The two routes share no arithmetic: one is integer Laurent
  polynomials from the Hecke basis, the other is Arb seminormal matrices.
- **Old engine (P3).** The 85-dps `chi_lambda_of_word_sparse_exact` values sit within
  1.1e-83 relative of the certified midpoints.
- **Cost (P5).** Certified route: 78 s for all ten (36 s at dim 4158), against the
  571 h estimated for dense mpmath. Exact route: 26 min on 4 cores.

| λ | dim | χ_λ(W) at q₀ (25 digits) | float64 rel. error |
|---|---:|---|---:|
| (6,6) | 132 | 4.250632591177286744952475 | 4.9e-15 |
| (9,1,1,1) | 165 | 5.522215540542374373609739 | 8.3e-15 |
| (3,3,3,3) | 462 | 2.441612866020091624971050 | 5.9e-15 |
| (8,3,1) | 891 | −0.01544625530136686594554271 | 2.0e-14 |
| (7,4,1) | 1408 | −2.738820576712412226645832 | 8.1e-15 |
| (5,5,1,1) | 1485 | −0.4437491378882821161832061 | 8.9e-15 |
| (6,3,3) | 1650 | 1.467968715423330052150908 | 4.9e-15 |
| (7,3,1,1) | 2376 | 0.4926453946873907419371727 | 1.0e-14 |
| (6,4,2) | 2673 | −0.02583886467330097861602443 | 1.5e-14 |
| (5,3,3,1) | 4158 | 0.1884927623693079297610803 | 1.4e-14 |

## The float64 question (P4)

The bean's open question was how many digits the float64 kernel keeps at dim 4158. Measured
against the certified value: 13 to 14 correct digits (relative error 1.4e-14). The error does
not grow with dimension across 132 to 4158; it is largest on the two small characters (8,3,1)
and (6,4,2), where it is cancellation in the trace, not size. Every value is above the
1 ppQ = 1e-15 target, so a quantity through the float64 kernel cannot meet L1 at A = 4.

## Scope

χ_λ only: no `y_λ`, binding or mass is computed, and no producer changes. The only physical
input is the q₀ pin, carried as its certified ball. The su4 [1⁴] probe uses only (6,6), whose
value it already had; this result does not change its verdict.
