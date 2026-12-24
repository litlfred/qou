<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Hydrogen-like ions He II and Li III: preregistration (bean qou-zf1b)

Scope (a). Predictions: `computations/probes/hydrogen_like_ions_predictions.json`, written before any NIST page for He II or Li III is fetched.

## Scaling (zf2a Z-scaling, no fitted input)
In atomic units with nuclear charge Z the energies scale as Z^2, the radii as 1/Z, so the shell oscillator strength f(n -> n') is Z-independent in the infinite-mass nonrelativistic limit: f_Z = f_H(infinite mass). Finite nuclear mass multiplies it by 1 + m_e/M (derived in the reduced-mass preregistration). M/m_e: He, 7294.29954171 (CODATA alpha-particle ratio, the corpus data table); Li, 7Li atomic mass 7.01600343426 u (AME2020 row in `computations/data/ame2020.mas20.txt`) divided by m_e in u, minus 3 electrons, binding energy ignored (about 4e-4 m_e). These are measured inputs at the comparison boundary.

## Expectation stated in advance
Relativistic corrections are of relative order (Z alpha)^2 = 2.1e-4 (He) and 4.8e-4 (Li), which this nonrelativistic table does not contain.

## Criteria
P1: every shell value NIST grades AA or better agrees within 0.05 percent for He II and within 0.1 percent for Li III. P2: the mean absolute error for Li III exceeds that for He II by a factor between 1.5 and 3 (Z^2 ratio 2.25 if the residual is relativistic). Failure or an unlisted line is reported, not hidden. Lines that NIST lists only as resolved fine-structure components are summed by statistical weight; if a summed row exists it is used.
