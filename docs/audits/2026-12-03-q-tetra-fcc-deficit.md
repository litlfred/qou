# FCC edge deficit of hyperbolic q-cells with edge 2 ln q

**Date:** 2026-12-03 · Issue #11074 · **Status:** reading, not a derivation.
**Preregistration:** [`preregistration.md`](../../computations/probes/q_tetra_fcc_deficit/preregistration.md), written before
the run and committed in the same PR (not in a separate earlier commit).
**Probe:** [`q_tetra_fcc_deficit_probe.py`](../../computations/probes/q_tetra_fcc_deficit/q_tetra_fcc_deficit_probe.py),
mpmath 50 dps, proton pin, **6/6 predictions held**.

## Setup

Literature context: Taylor–Woodward §9 (arXiv:math/0305113) gives hyperbolic edge lengths (2kj + 1)·ln q at real q,
stated without proof, in the regime of large labels with q → 1. Reading: one spin-½ edge has ℓ = 2 ln q. Build the
regular hyperbolic tetrahedron and octahedron of edge ℓ (curvature −1) from explicit vertices on the hyperboloid, and
take the deficit around one edge of the tetrahedral–octahedral (FCC) honeycomb, δ = 2π − 2θ_T − 2θ_O.

## Results at q₀

| quantity | value |
|---|---|
| ℓ = 2 ln q₀ | 0.208681 |
| θ_T | 70.38327° (matches arccos([2]_{q²}/(2[3]_q)) to 1e-40) |
| θ_O | 109.18060° (flat 109.47122°) |
| δ | 0.015224 rad = 0.8723° |
| lim δ/ℓ² (q → 1) | 0.3535533906 = 1/(2√2) to the precision of the q = 1 + 1e-7 point |

## Reading

- The q-cells do not close around an FCC edge: δ(q₀) = 0.87° > 0. The deficit depends on q alone and is second
  order in the edge, δ ≈ ℓ²/(2√2). The coefficient 1/(2√2) is observed numerically, not proved.
- None of δ, δ/ℓ², 2π/(2π − δ) or 1/(2 ln q₀) is within 1% of the ruled cell factor q₀² (prediction P6). This route
  gives a q-dependent geometric number, but not the cell coefficient c and not the unit λ̄_π.
- Scope (a): this assembly (spin-½ edge reading, regular cells, FCC gluing) does not reproduce c. It excludes nothing
  else.

No measured value enters. Nothing is wired.

## Update (same day): the coefficient is now proved

`QOU/Nuclear/QTetFccDeficitClosedForm.lean` (block `prop:q-cell-fcc-deficit-closed-form`) gives the closed forms
`cos θ_T = [2]_{q²}/(2[3]_q)`, `cos θ_O = −1/[3]_q`, and the exact identity `1 − cos(δ/2) = h⁴/(2D([3]_q))` with
`h = q − q⁻¹`, `D(x) = 2x² − x + 1 + (x+1)√((x−1)(3x−1))` and `D(3) = 32`. So `δ ≈ h²/(2√2)`, which is the observed
`1/(2√2)`. At q₀ the identity matches the probe's δ to 40 digits. The reading `ℓ = 2 ln q` is unchanged.
