# Results: exact fractional face optimum (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 6a2b295a4a) before `probe.py` existed.
Run: `PYTHONPATH=computations:tools/qou-substrate/python python3 computations/probes/fractional_face_optimum/probe.py [nuclei]`.

`LP*` is solved exactly over ℚ by `exact_lp.bounded_lp_min`. Its primal and dual certificate is
checked in ℚ, and the duality gap is 0 at every nucleus. To save time the probe solves the
programme restricted to orbit-constant bonds and faces under the cluster's point-group
symmetries. Averaging any optimum over the group gives a symmetric optimum, so the value is
unchanged. On ⁸Be and ¹²C the unreduced programme was also solved and gives the same value
(an assertion in the code). ²⁰Ne has no symmetry and was solved unreduced (25 minutes).

| nucleus | `LP*` (exact) | `LP*` | `P` (production) | `P / LP*` | `M_min` | `U` | budget spent at the optimum found |
|---|---:|---:|---:|---:|---:|---:|---:|
| ⁴He | 4 | 4 | 4 | 1 | 4 | 4 | 4/4 |
| ⁸Be | 15/2 | 7.500 | 8.826 | 1.177 | 7.200 | 10 | 6/8 |
| ¹²C | 311/27 | 11.519 | 14.171 | 1.230 | 10.771 | 16.667 | 8/12 |
| ¹⁶O | 52/3 | 17.333 | 20.437 | 1.179 | 15.733 | 24 | 16/16 |
| ²⁰Ne | 3005/144 | 20.868 | 26.020 | 1.247 | 19.052 | 31.5 | 16/20 |
| ⁴⁰Ca | 50 | 50.000 | 58.288 | 1.166 | 47.190 | 68 | 40/40 |

| Prediction | Result |
|---|---|
| E1: `LP* ≥ P` | **fails** at ⁸Be, ¹²C, ¹⁶O, ²⁰Ne and ⁴⁰Ca (holds only at ²H and ⁴He, where both are equal) |
| E2: `LP* < U` from ⁸Be | **passes** |
| E3: `LP* > M_min` from ⁸Be | **passes** |

So production's face mass is above every fractional placement in this reading, by 17 to 25 %.
The certificate is the dual solution: it bounds every feasible placement, so the statement
holds for all fractional placements, not only for the one the solver returned.
