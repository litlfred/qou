# Preregistration addendum: zf4b alkane branching, C6 and C7 (milestone qou-zfm0)

Written 2026-12-19, before any C6 or C7 target value is read. This adds a
route to the zf4b row of `PREREGISTRATION_blocked_zfm0.md` and moves no bar.

## Why this is runnable now

The blocked row said "a molecule-by-molecule toolbox decomposition beyond
B1-B8". For one family that decomposition already exists: Table 3.3b track B3
(`observations/organic-gb-confinement-toolbox-comparison`) prices an alkane
isomer against its straight-chain isomer as

    dH_iso = -(P_gem(iso) - P_gem(n)) * w_gem + (G(iso) - G(n)) * w_gauche

with `P_gem = sum_v d_v (d_v - 1) / 2` over carbon degrees, `G` the
edge-wise gauche floor `g(d_u, d_v) = (d_u-1)(d_v-1) - min(d_u-1, d_v-1)`,
`w_gem = d * hbar_q^2 * E_sigma(CC)` and `w_gauche = d * hbar_q^3 * E_sigma(CC)`
(`computations/chemistry/organic_toolbox_95dps.py`, lines 917-918 and 960-983).
The formula takes a carbon graph and nothing else, so it applies unchanged to
every alkane isomer. B3 used only C4 and C5.

## Route (one route only)

Route T3 = the B3 formula above with `w_gem` and `w_gauche` read from
`computations/chemistry/organic-toolbox-95dps.witness.json`
(`data/substrate_and_atomic_scales/w_gem_r2_kJmol`, `w_gauche_r3_kJmol`).
**Status: Conditional** on `conj:organic-gb-confinement-toolbox-hypothesis`.
No parameter is changed or added. The gauche floor `g` is taken as the
toolbox fixes it, including where it may undercount real gauche contacts.

## Observables and pass test

For each held-out isomer X of C6H14 (2-methylpentane, 3-methylpentane,
2,2-dimethylbutane, 2,3-dimethylbutane) and C7H16 (2-methylhexane,
3-methylhexane, 3-ethylpentane, 2,2-dimethylpentane, 2,3-dimethylpentane,
2,4-dimethylpentane, 3,3-dimethylpentane, 2,2,3-trimethylbutane):

- O1 (per isomer): `|dH_iso(pred) - dH_iso(NIST)| <= 2.0 kJ/mol`, the
  Table 3.3b B3 bar. Equivalently `<= 2.0 / E_h` in hartree units.
- O2 (per isomer): sign of `dH_iso` (branched more stable than straight).
- O3 (per carbon count): the most stable isomer is the predicted one.

Reported: pass counts for O1, O2, O3 over the 12 isomers; C4 and C5 are
re-run as an in-sample check and not counted.

## Dataset

NIST Chemistry WebBook (SRD 69), gas-phase standard enthalpy of formation
of each isomer and of n-hexane and n-heptane, the value the WebBook lists
first under "Gas phase thermochemistry data", with its cited original
reference. Cited per molecule in the script; no bulk mirror.
