# Preregistration: FCC site-density comparison column (scope (a))

Written before the probe ran. Relation (proved in `QOU/Nuclear/FccSiteDensity.lean`): one nucleon
per FCC site at nearest-neighbour spacing d gives rho = sqrt2 / d^3.

Inputs: lambda_pi = 1.41382 fm (QOU constant). d values: 3/2, 1.4746 (PR 12063 fold), and the
mirror-pair window 1.37..1.45 (PR 11819), all in lambda_pi. The measured saturation density
0.17 fm^-3 (Cook 2011 / standard) appears ONLY as the comparison target in a labelled column.

Predictions recorded in advance (arithmetic only): rho(3/2)=0.1483, rho(1.4746)=0.1561,
window +14.5% to -3.4%. Pass = my numbers agree with PR 12193 to 3 digits. Nothing is wired,
no ruled value changes; 0.17 never enters a derivation.
