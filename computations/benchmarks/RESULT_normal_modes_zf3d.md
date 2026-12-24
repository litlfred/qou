# Result: harmonic normal-mode ratios (bean qou-zf3d)

Run 2026-12-11 after the preregistration commit b9d123dac. Script `computations/benchmarks/normal_modes_zf3d.py`,
witness `computations/benchmarks/normal-modes-zf3d.witness.json`. Inputs from QOU only: theta(H2O) = 104.71946 deg (Table 3.3b),
constituent masses from the production witness. **Both scored blind tests pass.**

| Observable | Blind | QOU harmonic | Target | Relative residual |
|---|---|---|---|---|
| B1 nu3(D2O)/nu3(H2O) | yes | 0.73222 | 0.74233 | -1.36 % (pass, bar 3 %) |
| B2 nu1(D2O)/nu1(H2O) | yes | 0.72254 | 0.73058 | -1.10 % (pass, bar 3 %) |
| B3 nu3(13CO2)/nu3(12CO2) | yes | 0.97161 | no NIST target found | not scored |
| A1 nu3/nu1 H2O | no | 1.01505 | 1.02711 | -1.17 % |
| A2 nu3/nu1 CO2 | no | 1.91485 | 1.76219 | +8.66 % |

Targets: H2O and D2O from the NIST Chemistry WebBook (SRD 69; Shimanouchi 1972, gas IR). CO2 from NIST CCCBDB (SRD 101,
Release 22; Herzberg 1945). Comparison values only.

## Reading

- The isotope ratios come out low by about 1 percent. That is the expected sign, because the harmonic rule ignores
  anharmonicity, which lowers the H frequencies more than the D frequencies. The miss is the anharmonicity that bean qou-zf3c
  has to derive.
- H2O nu3/nu1 is low by 1.2 percent. The central-force model has no stretch-stretch interaction constant.
- CO2 nu3/nu1 is high by 8.7 percent. Pure central forces make the antisymmetric stretch too stiff relative to the symmetric
  one in a linear molecule. This is the standard failure of the valence-force model for CO2, not a fit.

## Deviations from the preregistration

1. The CO2 nu1 target: the preregistration fixed the centroid of the Fermi dyad, but no NIST source lists the dyad.
   CCCBDB lists 1333 cm-1 as the unperturbed nu1, which is what the centroid stands for. That value is used. A2 is not blind and
   has no pass bar.
2. B3 has no NIST target, so it is not scored. Its prediction 0.97161 is recorded here before any target was read.
