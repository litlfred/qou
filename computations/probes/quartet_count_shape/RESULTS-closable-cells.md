# Closable quartet cells: results (run after PREREGISTRATION-closable-cells.md, commit ab7d5445b5)

n_cl(Z, N) = maximum number of vertex-disjoint tetrahedra with four distinct spin–isospin labels (exact integer program).
Counts in closable-cells-counts.json. The spin convention (x mod 2 vs y mod 2) gives identical counts for all 2542.
n_cl = n_q for 94 nuclides; mean n_cl/n_q = 0.894 (¹²C 1 of 3, ¹⁶O 2 of 4, ²⁰Ne 3 of 5, ⁴⁰Ca 10 of 10; A = 208 about 38 of 40).

| group | QL-L2 (n_q) | CL (n_cl) |
|---|---|---|
| all | 2.01 / −0.04 | 2.63 / −1.53 |
| A ≤ 20 | 13.99 / +5.51 | 14.48 / −1.22 |
| A ≤ 20, \|N−Z\| ≥ 5 | 29.55 / +20.86 | 26.79 / +15.22 |
| 21–40 | 5.87 / +2.95 | 5.95 / −1.22 |
| 41–100 | 1.75 / +0.53 | 2.42 / −1.66 |
| 101–150 | 1.30 / +0.04 | 1.87 / −1.39 |
| 151–300 | 0.94 / −0.41 | 1.66 / −1.52 |

Prediction 1 (n_cl ≤ n_q): **hit** (no violation).
Prediction 2 (light mean below 13.99 %): **missed** (14.48 %), although the light signed median moves from +5.5 % to −1.2 %.
Prediction 3 (light neutron-rich median above +10 %): **hit** (+15.2 %).
Prediction 4 (all within 1 point of 2.01 %): **hit** (2.63 %).

Reading: on production's fixed sublattice placement, the closable cells fall short of n_q almost everywhere (about 11 %
on average), so the rule lowers every band by 1–2 %. It is a surface correction in the light band's sign but not in its
mean. The rule is not adopted; n_q stays in the wired rows. Neutron-excess overbinding is untouched, as predicted.
