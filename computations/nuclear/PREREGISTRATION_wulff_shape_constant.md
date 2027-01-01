# Preregistration: the model's own equilibrium (Wulff) shape and its constant term (target 5, step 6)

Issue #21591, PR #21598. The shape derivation asked for by the coordinator relay, after the
smoothing backup (step 5). Written and pushed before any AME scoring.

## Shape derivation (done already, no data)

The constant term depends on shape (step 4b), so the shape has to be derived. The model's own
variational principle supplies it: at large A, the ground-state shape is the one with the
least surface energy at fixed volume. That is the Wulff construction (Wulff 1901; Herring 1951).
For an FCC crystal with nearest-neighbour bonds, the textbook Wulff shape is the regular
truncated octahedron: (111) facets at distance ratio 2/√3 to the (100) facets.

Measured with the producer's exact channel sums and weights (no AME value), using the family
`|x|+|y|+|z| ≤ 12t, max(|x|,|y|,|z|) ≤ λt`, plus a (110) cut `|x|+|y| ≤ μt`:

| shape | surface coeff (MeV, A^{2/3}) | constant (MeV) |
|---|---|---|
| λ = 7 | −19.148 | +4.397 |
| **λ = 8 (regular truncated octahedron)** | **−18.922** | **+3.413** |
| λ = 9 | −19.047 | +2.998 |
| λ = 12 (octahedron) | −19.674 | +3.880 |
| λ = 6 (cuboctahedron) | −20.200 | +5.116 |
| λ = 8 with a (110) cut, μ = 9 / 11 | −23.019 / −19.465 | −3.214 / +5.339 |

The least surface energy is at λ = 8, the regular truncated octahedron. The model's Wulff
shape therefore agrees with the nearest-neighbour textbook shape on this grid. Its constant
term is **+3.413 MeV**, and every candidate near the optimum (λ = 7…9) gives +3.0 to +4.4.
The sign is opposite to what the heavy band needs (it is over-bound by about +6 MeV).

## Arms to score (no recoil, as in L1)

- W1: L1 plus the Wulff constant C_W = +3.413 MeV (uniform isospin; split per channel and
  weighted the way the producer weights each channel), for A ≥ 5.
- W2: every channel's smooth projection replaced by the exact four-term Wulff expansion
  (volume, surface, curvature and constant from the truncated-octahedron cubics), for A ≥ 5.

## Predictions

- Q1: W1 heavy band (A 151–270, median |error|) is worse than L1 (0.390 %).
- Q2: W2 heavy band does not reach 0.12 %.
- Q3: W2 light band (A 2–16) is below 15 %.
- Q4: W2 all-nuclide median is worse than L1 (0.508 %).

AME2020 enters only at the comparison boundary. No parameter is fitted to it.
