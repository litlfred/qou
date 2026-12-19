# Result: zf4b alkane branching on held-out C6 and C7 isomers (milestone qou-zfm0)

Preregistration: [`PREREGISTRATION_alkane_isomers_zf4b.md`](PREREGISTRATION_alkane_isomers_zf4b.md),
committed before any C6 or C7 value was read. Script: [`alkane_isomers_zf4b.py`](alkane_isomers_zf4b.py).
Witness: [`alkane-isomers-zf4b.witness.json`](alkane-isomers-zf4b.witness.json).
Target: NIST Chemistry WebBook gas-phase enthalpies of formation, first listed value per molecule,
accessed 2026-12-19 (references per row in the witness).

## Route and status

Route T3: the Table 3.3b track B3 branching formula, unchanged, with
w_gem = 7.46352 and w_gauche = 0.73950 kJ/mol read from the toolbox witness.
Conditional on `conj:organic-gb-confinement-toolbox-hypothesis`.

## Numbers (dH_iso = dfH(isomer) - dfH(straight chain), kJ/mol)

| Isomer | dP_gem | dG | Predicted | NIST | Residual | O1 (<= 2.0) |
|---|---|---|---|---|---|---|
| 2-methylpentane | 1 | 1 | -6.72 | -7.2 | +0.48 | pass |
| 3-methylpentane | 1 | 2 | -5.98 | -4.5 | -1.48 | pass |
| 2,2-dimethylbutane | 3 | 2 | -20.91 | -18.5 | -2.41 | fail |
| 2,3-dimethylbutane | 2 | 2 | -13.45 | -10.7 | -2.75 | fail |
| 2-methylhexane | 1 | 1 | -6.72 | -7.2 | +0.48 | pass |
| 3-methylhexane | 1 | 2 | -5.98 | -4.5 | -1.48 | pass |
| 3-ethylpentane | 1 | 3 | -5.25 | -1.9 | -3.35 | fail |
| 2,2-dimethylpentane | 3 | 2 | -20.91 | -18.4 | -2.51 | fail |
| 2,3-dimethylpentane | 2 | 3 | -12.71 | -11.4 | -1.31 | pass |
| 2,4-dimethylpentane | 2 | 2 | -13.45 | -14.3 | +0.85 | pass |
| 3,3-dimethylpentane | 3 | 4 | -19.43 | -13.7 | -5.73 | fail |
| 2,2,3-trimethylbutane | 4 | 4 | -26.90 | -17.0 | -9.90 | fail |

- O1 (residual within 2.0 kJ/mol): **6/12 held out** (in-sample C4, C5: 3/3).
- O2 (sign, branched more stable): **12/12**.
- O3 (most stable isomer): **1/2** (C6 right: 2,2-dimethylbutane; C7 wrong:
  predicted 2,2,3-trimethylbutane, NIST 2,2-dimethylpentane).

## Reading

The rule holds for singly branched isomers and fails as branching crowds.
Every fail overbinds, and the miss grows with the number of quaternary or
adjacent branch points (3,3-dimethylpentane -5.7, 2,2,3-trimethylbutane
-9.9). The gauche term is the toolbox floor g(d_u, d_v), which counts only
one edge at a time, so it cannot see 1,3 crowding across two branch points.
This is a scope-(a) negative: the B3 formula alone does not reach the bar
past C5. It does not exclude the geminal or gauche ingredients.

Note: the in-sample NIST differences (isobutane -8.6, neopentane -21.1)
use the WebBook first-listed values and differ from the Table 3.3b
reference column (-8.4, -20.6) by up to 0.5 kJ/mol.

## Bean

qou-zf4b stays open: half the held-out isomers miss the bar, and the
rings and wider CCCBDB set are not yet run.
