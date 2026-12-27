# Fractional face capacity: are production's extra faces fractional placements?

2026-12-27. Bean qou-6ldx. Follows `2026-12-27-face-port-sharing.md` (PR 20695). Probe
`computations/probes/fractional_face_capacity/` (preregistered, commit baa8942390).

## Literature

This is the linear relaxation of a triangle packing in a graph of bounded degree. The
integrality gap of LP relaxations for packing problems is textbook (Schrijver,
*Combinatorial Optimization*, 2003, vol. A, ch. 5 and 22). The bound `U` is a
vertex-local double count of the kind used for triangle counts in bounded-degree graphs.

## Setting

Bond fractions `x_e ∈ [0,1]` with `Σ_{e∋v} x_e ≤ 3`; face fractions `y_f ≤ x_e` for its
three bonds. Production's corner share `3/eff_v` is a uniform fractional placement.

## Bound

At a nucleon `v`, a face through `v` is at most the mean of its two bonds at `v`, so
`Σ_{f∋v} y_f ≤ ½ Σ_{e∋v} x_e c_v(e)`, where `c_v(e)` counts the faces through `v` and
`e`. Under the per-nucleon budget this is at most half the sum of the three largest
`c_v(e)`. Every face has three corners, so the total is at most
`U = (1/6) Σ_v top3_v`.

## Result

| nucleus | whole optimum | uniform fractional | production | bound `U` |
|---|---:|---:|---:|---:|
| ⁴He | 4 | 4 | 4 | 4 |
| ⁸Be | 5 | 7.20 | 8.83 | 10 |
| ¹²C | 8 | 10.77 | 14.17 | 16.67 |
| ¹⁶O | 9 | 15.73 | 20.44 | 24 |
| ²⁰Ne | 14 | 19.05 | 26.02 | 31.50 |
| ⁴⁰Ca | 40 | 47.19 | 58.29 | 68 |

All three preregistered predictions held. Production's faces sit inside the fractional
capacity. The uniform share alone exceeds whole placements, and production's
geometric-mean face weight adds the rest.

## Scope

Scope (a). The excess over whole placements is consistent with fractional placements plus
the geometric-mean weight. It does not show that a fractional placement attains
production's value, since `U` is only an upper bound, and it does not choose between the
least-corner and geometric-mean face rules. That choice is the same open question as the
edge rule in `conj:three-strand-port-cap`. Nothing is wired.

## Later result (2026-12-27)

The exact fractional optimum is now computed (`docs/audits/2026-12-27-fractional-face-optimum.md`).
It is below `P` at every nucleus from ⁸Be up, by 17 to 25  %, so `P` is not attained by any
fractional placement in this reading.
