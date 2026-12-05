# AME2020 single source: compute rerun, before and after

Owner, 2026-12-04: card "Upgrade all to AME2020" (bean qou-sdx12), then "use on ame2020 soruce for all infra". Every AME2020_* named input in `computations/named_inputs.json` is now computed from `qou-mass/src/qou_mass/data/ame2020.json` (gate `scripts/ame2020-single-source.py --check`).

- 220 named values changed from their typed digits to the AME2020 value (each keeps the old digits under `typed_before`).
- 78 Python scripts that read a changed value were run on the parent branch (typed values) and on this branch, 180 s each, same environment.
- 39 ran cleanly both times; 15 of those print something different. 39 fail or time out on both branches for reasons unrelated to this change (missing data files or optional dependencies, 180 s limit); they exit the same way on both branches, and their printed AME reference lines change the same way as below.
- 26 witness files changed in data (not just timestamps) and are committed with this PR. Two assertions flip from FAILED to passed: `binding-depth-stratified-knot-weighted` and `binding-depth-stratified-selfconj` compared against a mistyped deuteron B (2.22456607); against the AME2020 value 2.2245662 they pass.

Predictions do not change. What changes is the AME reference and what is computed from it: errors and ratios (4th–5th significant digit), and the c_S that `b_over_a_evaluator.py` fits to measured ⁴He (−509.0026 → −509.0027). That fit inverts a measured value; it is flagged as bean qou-sdx13 and was not refitted or changed here.

## Changed output, before → after (first lines per script)

**`computations/b_over_a_evaluator.py`** (4 lines)

```
- fitted c_S = -509.0026
+ fitted c_S = -509.0027
- 4He   4  7.0739142     7.0739 -8.8817842e-16 -1.25557e-14%
+ 4He   4  7.0739156     7.0739 -8.8817842e-16 -1.25557e-14%
- 12C  12  4.2632301     7.6801 -3.4169147 -44.4902%
+ 12C  12   4.263231     7.6801 -3.4169136 -44.4902%
```

**`computations/binding_depth_stratified_knot_weighted.py`** (1 lines)

```
- ✓ Witness: binding-depth-stratified-knot-weighted.witness.json  (1 assertions, FAILURES)
+ ✓ Witness: binding-depth-stratified-knot-weighted.witness.json  (1 assertions, all passed)
```

**`computations/binding_depth_stratified_selfconj.py`** (1 lines)

```
- ✓ Witness: binding-depth-stratified-selfconj.witness.json  (1 assertions, FAILURES)
+ ✓ Witness: binding-depth-stratified-selfconj.witness.json  (1 assertions, all passed)
```

**`computations/binding_wn_multianchor_tower_refute.py`** (7 lines)

```
- 7Li    7     41.50        1296.09      3022.9%
+ 7Li    7     41.50        1296.09      3022.8%
- 9Be    9     62.32       21388.85     34221.7%
+ 9Be    9     62.32       21388.85     34222.3%
- 12C   12    101.60     2299824.82   2263587.6%
+ 12C   12    101.60     2299824.82   2263587.2%
```

**`computations/bw_chirality_isotopes.py`** (3 lines)

```
- 7Li    3  4   7   45.6947   -3.8899     2.8827   1.0000    46.9421    39.2445 +19.614%
+ 7Li    3  4   7   45.6947   -3.8899     2.8827   1.0000    46.9421    39.2451 +19.613%
- 9Be    4  5   9   65.7027   -6.2980     2.0428   1.0000    65.0979    58.1651 +11.919%
+ 9Be    4  5   9   65.7027   -6.2980     2.0428   1.0000    65.0979    58.1640 +11.921%
- 11B    5  6  11   86.4732   -9.1105     1.7870   1.0000    84.4301    76.2055 +10.793%
+ 11B    5  6  11   86.4732   -9.1105     1.7870   1.0000    84.4301    76.2051 +10.793%
```

**`computations/evaluate_fmap_impact.py`** (1 lines)

```
- Base Q_beta: 0.783646 MeV (Error: +0.1677%)
+ Base Q_beta: 0.783646 MeV (Error: +0.1678%)
```

**`computations/kl_betti_cell_dependence_probe.py`** (9 lines)

```
- ... 122/720 elements  (63s)
+ ... 122/720 elements  (51s)
- ... 246/720 elements  (64s)
+ ... 246/720 elements  (52s)
- ... 364/720 elements  (64s)
+ ... 364/720 elements  (53s)
```

**`computations/knot-particle-generation.py`** (27 lines)

```
- ²H         1   1   2 𝔭 ⋈ 𝔫 ⋈ T_{2,3}                    1876.122     1876.124     -0.002   1.05e-06
+ ²H         1   1   2 𝔭 ⋈ 𝔫 ⋈ T_{2,3}                    1876.122     1876.124     -0.002   1.14e-06
- ³He        2   1   3 2𝔭 ⋈ 𝔫 ⋈ 2T_{2,3}                  2809.409     2809.414     -0.004   1.53e-06
+ ³He        2   1   3 2𝔭 ⋈ 𝔫 ⋈ 2T_{2,3}                  2809.409     2809.414     -0.004   1.51e-06
- ⁴He        2   2   4 2𝔭 ⋈ 2𝔫 ⋈ 2T_{2,3}                 3728.397     3728.401     -0.004   1.15e-06
+ ⁴He        2   2   4 2𝔭 ⋈ 2𝔫 ⋈ 2T_{2,3}                 3728.397     3728.401     -0.004   1.16e-06
```

**`computations/mass_sweep_wiring_status.py`** (8 lines)

```
- 5Li   5     26.3280               gap     —             (no B_pred)  no atom→knot rule for A=5
+ 5Li   5     26.3307               gap     —             (no B_pred)  no atom→knot rule for A=5
- 7Li   7     39.2445               gap     —             (no B_pred)  no atom→knot rule for A=7
+ 7Li   7     39.2451               gap     —             (no B_pred)  no atom→knot rule for A=7
- 9Be   9     58.1650               gap     —             (no B_pred)  2α+n Borromean halo — composite rule needed
+ 9Be   9     58.1640               gap     —             (no B_pred)  2α+n Borromean halo — composite rule needed
```

**`computations/per_braid_tower.py`** (1 lines)

```
- B_AME = 2.224573 MeV   → the n=0 pair term ADDS binding under both conventions (deuteron is already over-bound at level 0).
+ B_AME = 2.2245662 MeV   → the n=0 pair term ADDS binding under both conventions (deuteron is already over-bound at level 0).
```

**`computations/probes_local_hamiltonian_exact_atom_trace.py`** (10 lines)

```
- 2H      3      2      0.264214     0.00546979     -0.0176008         0.746506         1.0461e+07    1.112
+ 2H      3      2      0.264214     0.00546979     -0.0176008         0.746506         1.0461e+07   1.1122831
- 3H      5      3      0.127094      -0.025739     -0.0266729          1.27789        2.07315e+07    2.827
+ 3H      5      3      0.127094      -0.025739     -0.0266729          1.27789        2.07315e+07   2.8272654
- 3He      5      3      0.145124      0.0438215     0.00378212          1.09118        2.07348e+07    2.573
+ 3He      5      3      0.145124      0.0438215     0.00378212          1.09118        2.07348e+07   2.57268044
```

**`computations/probes_mtower_f1_derived_pair_probe.py`** (1 lines)

```
- 3H atom H_9: max|R_full - R_pieces| = 2.07e-68   (12s)
+ 3H atom H_9: max|R_full - R_pieces| = 2.07e-68   (11s)
```

**`computations/shell_binding_transfer_matrix.py`** (3 lines)

```
- ⁹Be  4  5     2.0219     9.0000     28.573     58.165    -50.9%
+ ⁹Be  4  5     2.0219     9.0000     28.573     58.164    -50.9%
- ¹²C  6  6     0.0000    12.0000     49.136     92.163    -46.7%
+ ¹²C  6  6     0.0000    12.0000     49.136     92.162    -46.7%
- ¹⁶O  8  8     0.0000    16.0000     65.515    127.621    -48.7%
+ ¹⁶O  8  8     0.0000    16.0000     65.515    127.619    -48.7%
```

**`computations/unified-mass-molecular.py`** (13 lines)

```
- Li   3   4    10    -5.5797   6571.760   6535.367  +0.557%
+ Li   3   4    10    -5.5797   6571.760   6535.366  +0.557%
- Be   4   5    13    -3.7171   8451.060   8394.794  +0.670%
+ Be   4   5    13    -3.7171   8451.060   8394.795  +0.670%
- C   6   6    18   -11.7560  11264.084  11177.930  +0.771%
+ C   6   6    18   -11.7560  11264.084  11177.929  +0.771%
```

**`docs/audits_scripts_he4_magic_8G_provenance.py`** (1 lines)

```
- B_AME(⁴He) = 28.2957 MeV   ->  B_AME/B_magic = 0.9446  (+5.9% over)
+ B_AME(⁴He) = 28.2956624 MeV   ->  B_AME/B_magic = 0.9446  (+5.9% over)
```

## Largest value changes

| Name | Typed before | AME2020 |
|---|---|---|
| `AME2020_QBETA_Bi210_MEV` | 1.163 | 1.1611549 |
| `AME2020_QBETA_H3_MEV` | 0.01861 | 0.01859202 |
| `AME2020_QBETA_He6_MEV` | 3.508 | 3.5052147 |
| `AME2020_BA_H2_MEV` | 1.112, 1.1122 | 1.1122831 |
| `AME2020_B_H2_MEV` | 2.224, 2.22452, 2.224566, 2.22456607, 2.22456612, 2.2245662, 2.22457, 2.224573, 2.22458, 2.2246 | 2.2245662 |
| `AME2020_BA_Pm145_MEV` | 8.3040 | 8.3026583 |
| `AME2020_BA_Ge74_MEV` | 8.7264 | 8.7252011 |
| `AME2020_B_Li7_MEV` | 39.24, 39.24451, 39.24452, 39.244529, 39.24453, 39.24454, 39.2446, 39.245, 39.245389 | 39.2450807 |
| `AME2020_BA_He3_MEV` | 2.5727, 2.573 | 2.57268044 |
| `AME2020_QBETA_Sr90_MEV` | 0.54590 | 0.5459674 |
| `AME2020_B_Be9_MEV` | 58.1645, 58.16497, 58.16498, 58.165, 58.1650, 58.16500, 58.16505, 58.1651, 58.17 | 58.1640237 |
| `AME2020_B_Li5_MEV` | 26.328 | 26.3306625 |
| `AME2020_B_He6_MEV` | 29.26836, 29.2712 | 29.271119400000003 |
| `AME2020_BA_H3_MEV` | 2.827 | 2.8272654 |
| `AME2020_BA_Li7_MEV` | 5.606, 5.6063 | 5.6064401 |
| `AME2020_BA_In115_MEV` | 8.5160 | 8.5165472 |
| `AME2020_BA_Li6_MEV` | 5.332, 5.3325 | 5.3323312 |
| `AME2020_BA_Be8_MEV` | 7.062 | 7.0624356 |
| `AME2020_BA_Sn120_MEV` | 8.5050 | 8.504488 |
| `AME2020_BA_Be9_MEV` | 6.4628, 6.463 | 6.4626693 |
| `AME2020_BA_Ru102_MEV` | 8.6070 | 8.6074275 |
| `AME2020_BA_B11_MEV` | 6.9277, 6.928 | 6.9277323 |
| `AME2020_BA_Ac227_MEV` | 7.6510 | 7.6507084 |
| `AME2020_BA_Eu153_MEV` | 8.2290 | 8.2287011 |
| `AME2020_BA_Ag107_MEV` | 8.5536 | 8.5539012 |
