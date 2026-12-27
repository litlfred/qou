# Results: fractional face capacity (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit baa8942390) before `probe.py` existed.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/fractional_face_capacity/probe.py`.

| nucleus | `T_max` (whole) | `M_min` (uniform fractional) | `P` (production) | `U` (fractional bound) |
|---|---:|---:|---:|---:|
| ²H | 0 | 0 | 0 | 0 |
| ⁴He | 4 | 4 | 4 | 4 |
| ⁸Be | 5 | 36/5 = 7.20 | 8.83 | 10 |
| ¹²C | 8 | 377/35 = 10.77 | 14.17 | 50/3 = 16.67 |
| ¹⁶O | 9 | 236/15 = 15.73 | 20.44 | 24 |
| ²⁰Ne | 14 | 4001/210 = 19.05 | 26.02 | 63/2 = 31.50 |
| ⁴⁰Ca | 40 | 991/21 = 47.19 | 58.29 | 68 |

- **F1 (check) holds:** `M_min ≤ P`, equal at ⁴He.
- **F2 passes:** `P ≤ U` at every nucleus. Production's face mass is inside the
  fractional shared-port bound.
- **F3 passes:** `M_min > T_max` at ⁸Be and every heavier nucleus. The uniform fractional
  placement alone carries more faces than any whole placement.

## What it says (scope a)

The excess of production's faces over whole placements is consistent with fractional
placements: the uniform share `3/eff`, read with each face at its least corner, already
carries 1.3 to 1.7 times `T_max`. The rest of the gap, from `M_min` up to `P`, comes from
production weighting a face by the geometric mean of its corner shares instead of the
least one. That is the face version of the edge-rule point in `conj:three-strand-port-cap`:
the geometric mean of unequal shares exceeds the least share, and the least share is the
most a joint placement attains.

What is not settled: `U` is an upper bound, not the fractional optimum, so `P ≤ U` does
not show that a fractional placement attains `P`. The bound `U` is argued in the
preregistration and the audit and is not formalised in Lean. Nothing is wired.
