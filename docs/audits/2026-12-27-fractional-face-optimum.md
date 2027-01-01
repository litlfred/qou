# Production's face mass exceeds every fractional port placement

2026-12-27, bean qou-6ldx. Preregistered in
`computations/probes/fractional_face_optimum/PREREGISTRATION.md`. Follows
`docs/audits/2026-12-27-fractional-face-capacity.md` (PR 20703), which left open whether a
fractional placement attains production's face mass `P`. No measured value is used, and
nothing in the paper changes.

## Literature

This is the linear relaxation of a b-matching problem with an extra variable per face:
maximise `Σ y_f` subject to `y_f ≤ x_e` for each bond of a face, `Σ_{e∋v} x_e ≤ 3`, and
`0 ≤ x, y ≤ 1`. A dual solution bounds every primal solution (LP duality; Schrijver, *Theory of
Linear and Integer Programming*, ch. 7). Restricting to symmetric solutions is the standard
reduction for a programme invariant under a group: the group average of an optimum is again
optimal (Gatermann–Parrilo, J. Pure Appl. Algebra 192 (2004), for the same argument for SDPs).

## Answer

**No fractional placement carries production's face mass.** The exact optimum `LP*` is below
`P` at every nucleus from ⁸Be to ⁴⁰Ca, by 17 to 25 %:

| | ⁸Be | ¹²C | ¹⁶O | ²⁰Ne | ⁴⁰Ca |
|---|---:|---:|---:|---:|---:|
| `LP*` | 15/2 | 311/27 | 52/3 | 3005/144 | 50 |
| `P` | 8.83 | 14.17 | 20.44 | 26.02 | 58.29 |
| `P / LP*` | 1.18 | 1.23 | 1.18 | 1.25 | 1.17 |

Each `LP*` comes with an exact dual certificate, checked in ℚ, so it bounds all fractional
placements. The preregistered test E1 (`LP* ≥ P`) failed. E2 (`LP* < U`) and E3
(`LP* > M_min`) passed.

## What it changes

PR 20703 read the excess of `P` over whole placements as "consistent with fractional
placements". That reading rested on the upper bound `U` only, and that audit said so. It is now
settled the other way. Fractionality explains the step from the integer optimum to `LP*`. The
rest, `P − LP*`, cannot come from any placement that keeps at most three bonds per nucleon and
lets a face count only as far as its weakest bond. Two readings stay open:

1. Production's geometric-mean face weight uses more than the three-bond budget. If so, the port
   cap is not what production computes.
2. A face can be carried by fewer than its three bonds. Then the face reading R2 is the wrong
   reading.

This is the face version of the open edge rule in `conj:three-strand-port-cap`: the geometric
mean of unequal shares is larger than the least share, and the least share is what a joint
placement attains. Scope (a): this reading, production's cluster, ²H to ⁴⁰Ca.
