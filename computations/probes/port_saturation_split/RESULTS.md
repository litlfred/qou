# Results: port saturation and split (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 205c516412) before `probe.py` existed.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/port_saturation_split/probe.py`
(about five minutes; ¹⁶O's split dominates). Output in `results.json`.

## Saturation (S1 passes)

| nucleus | bonds | 3-factors | every nucleon saturated in every ground state |
|---|---:|---:|---|
| ⁴He | 6 | 1 | yes |
| ⁸Be | 18 | 6 | yes |
| ¹²C | 32 | 1818 | yes |
| ¹⁶O | 48 | 409591 | yes |
| ²⁰Ne | — | exists (one found, not counted) | yes |
| ⁴⁰Ca | — | exists (ten disjoint tetrahedra) | yes |

Every cluster has a 3-factor. By `PortSaturation.saturated_of_ge_full` (Lean,
sorry-free), every largest bond set then gives every nucleon exactly three bonds. Under the
equal-energy reading, the ground states fill all six ports of every nucleon, which is P2.

## Split (S2 passes)

Fraction of ground states that use a bond, grouped by the degrees of its two ends, against
the even split `3/d` at each end:

| nucleus | degrees | bonds | fraction used | even split at the ends |
|---|---|---:|---:|---|
| ¹⁶O | 5–5 | 18 | 0.733–0.736 | 0.600, 0.600 |
| ¹⁶O | 5–9 | 24 | 0.399 | 0.600, 0.333 |
| ¹⁶O | 9–9 | 6 | 0.202 | 0.333, 0.333 |
| ¹²C | 4–4 | 1 | 0.924 | 0.750, 0.750 |
| ¹²C | 4–9 | 2 | 0.498 | 0.750, 0.333 |
| ¹²C | 7–9 | 1 | 0.212 | 0.429, 0.333 |
| ⁸Be | 3–5, 3–6 | 6 | 1 | 1, 0.600 / 0.500 |
| ⁸Be | 5–6, 6–6 | 5 | 0.167 | 0.600–0.500 |

Every nucleon of ⁸Be (6 of 8), ¹²C and ¹⁶O has an unequal split. Bonds between low-degree
surface nucleons are used more than the even split gives, and bonds into the interior
less: in ¹⁶O an interior bond carries 0.20 where both of its ends' even split is 0.33.
The full per-bond fractions are exact rationals in `results.json`.

## What it says (scope a)

For the equal-energy reading only:
- saturation (P2) is derived, given that the cluster has a 3-factor, which it does for
  every nucleus tested;
- the even split is not what a uniform mixture of ground states gives, so the even split
  stays a separate premise and is not supported by this reading.

The reading ignores the difference between pp, nn and pn bond energies, and the uniform
mixture over ground states is a choice. Nothing is wired, and the conjecture block is not
changed.
