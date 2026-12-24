# Light-band odd-even staggering: where the other half comes from (bean `qou-r6r0`)

Written and committed before `smooth_curvature_oes_probe.py` was run.

## Context

D17 (PR #11809, `shell_coulomb_attribution/oes_level_spacing_probe.py`) compares the
single-particle half gap ε/2 of the spherical D12a spectrum with the AME2020 odd-even signature
S = mean Δ⁽³⁾(even centre) − mean Δ⁽³⁾(odd centre), filter
Δ⁽³⁾(x) = (−1)^x [2B(x) − B(x−1) − B(x+1)]/2. In A 17–56: ε/2 = 0.59 MeV against S = 1.24 MeV
(N 0.90, Z 1.57). The question is where the other ~0.65 MeV comes from.

## Hypothesis (structural, no new constant)

The three-point filter removes terms linear in x but not quadratic ones. Any smooth term
B ⊃ −a·x²/A (or −a_C·Z²/A^{1/3}) contributes (−1)^x·a/A to Δ⁽³⁾, hence +2a/A to S.
The production binding already carries two such smooth terms that D17's ε/2 does not see:

1. the potential (bond) part of the symmetry energy, measured as the model's own isobar
   curvature 10.96 MeV per (N−Z)²/A (PR #11262, D3), which enters S along N and along Z;
2. the corpus Coulomb energy, which is quadratic in Z and enters S along Z only.

The kinetic part of the symmetry energy is NOT in production (it is the level spacing D17
already counts), so adding the two arms does not double count.

Literature (comparison and method only): Satuła–Dobaczewski–Nazarewicz, PRL 81 (1998) 3599
(the filter and the ε/2 mean-field part); Bender, Rutz, Reinhard, Maruhn, Eur. Phys. J. A 8
(2000) 59 (contamination of finite-difference gap filters by the smooth mean-field
curvature); Jensen, Hansen, Jonson, Nucl. Phys. A 431 (1984) 393 (smooth-background
contribution to odd-even mass differences).

## Arms (no fit; AME2020 is the comparison boundary only)

- M: the same filter applied to production `B_pred_MeV` from
  `computations/mass-table-comprehensive.witness.json`, split into its strong part S = B_pred + C
  and its Coulomb part −C, band means of even-centre minus odd-centre, along N and along Z.
- D17 ε/2 is read from its committed witness, not recomputed.
- Bands as D17: 17–56, 57–150, 151–300.

## Predictions

- **P29.** In A 17–56 the production model's own signature M (N and Z averaged) lies in
  [0.40, 0.90] MeV. (My expectation: ≈ 2·10.96/⟨A⟩ ≈ 0.6 plus half the Coulomb Z part.)
- **P30.** In A 17–56, ε/2 + M lies within ±20 % of the AME 1.24 MeV.
- **P31.** The Coulomb arm along Z is positive, and the model's Z − N signature difference lies
  within ±40 % of the AME Z − N difference 0.67 MeV in A 17–56.
- **P32.** In A 57–150 and 151–300, ε/2 + M lies within ±30 % of the AME 0.54 and 0.34 MeV.

If P29 fails the hypothesis that production carries the missing half is wrong. If P30 holds but
P31 fails, the bond part does the work and the Coulomb split is not understood.
