# Results: where production's extra faces come from (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 81a6439f3b) before `probe.py` existed.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/face_excess_source/probe.py <nucleus> <b=p/q | mean>`.
Every value is solved exactly over ℚ with a certified dual (duality gap 0), restricted to
symmetric solutions under the cluster's point group. At `b = 3` the values reproduce `LP*`
from PR 20918.

## Reading 1: budget b bonds per nucleon, `LP*(b)`

| b | ⁸Be | ¹²C | ¹⁶O | ²⁰Ne | ⁴⁰Ca |
|---|---:|---:|---:|---:|---:|
| 3 | 7.500 | 11.519 | 17.333 | 20.868 | 50.000 |
| 13/4 | 8.125 | 12.478 | 18.444 | | 54.167 |
| 7/2 | 8.750 | 13.438 | 19.556 | | **58.333** |
| 15/4 | **9.375** | **14.398** | **20.667** | | 62.500 |
| 4 | 10.000 | 15.358 | 21.778 | **27.522** | 66.667 |
| 9/2 | 11 | 17.250 | 24 | | 75 |
| 5 | 12 | 18.750 | 26.222 | | 83.333 |
| 6 | 14 | 21.333 | 30.667 | | 100 |
| production `P` | 8.826 | 14.171 | 20.437 | 26.020 | 58.288 |

Bold: the least listed budget that reaches `P`. ²⁰Ne has no symmetry (one solve takes 25
minutes) and was solved at b = 4 only, as preregistered.

## Reading 2: a face carried by the mean of its three bonds, budget 3

| | ⁸Be | ¹²C | ¹⁶O | ²⁰Ne | ⁴⁰Ca |
|---|---:|---:|---:|---:|---:|
| `LP_mean` | 26/3 = 8.667 | 44/3 = 14.667 | 20 | 79/3 = 26.333 | 64 |
| `P` | 8.826 | 14.171 | 20.437 | 26.020 | 58.288 |
| fits | no | yes | no | yes | yes |

## Predictions

| Prediction | Result |
|---|---|
| B1: `P ≤ LP*(4)` at every nucleus | **passes** (⁸Be to ⁴⁰Ca) |
| B2: least budget ≤ 7/2 at ⁸Be, ¹²C, ¹⁶O, ⁴⁰Ca | **fails** at ⁸Be, ¹²C and ¹⁶O (needs 15/4); passes at ⁴⁰Ca |
| B3: `P ≤ LP_mean` at every nucleus | **fails** at ⁸Be and ¹⁶O; passes at ¹²C, ²⁰Ne and ⁴⁰Ca |
