# Is the neutron-rich tail of the beta table a fair test? (preregistered 2026-12-12, before any run)

Context: the worst light-band errors (20B, 29F, 28F, 15Be, 13Be; errors -18 to -21 MeV) are very neutron-rich, and the asymmetry shape drives the table. Coordinator question: are they near or beyond the neutron drip line, where the AME values are weakly bound, uncertain or extrapolated, so that part of the table is not a fair test? Diagnostic only; model and witnesses untouched; nothing wired; zero fit. Any scope note is a PROPOSAL for the owner, not a change.

Literature first: AME2020 marks values estimated from systematics with "#" (the data file's *_estimated flags); the neutron drip line is where the one-neutron separation energy S_n = B(A,Z) - B(A-1,Z) crosses zero (AME2020, Wang et al. 2021, tabulates S_n).

Scope sets, fixed now, evaluated on the 1009 transitions. A nuclide is flagged by AME's own fields: (F1) mass_excess_estimated or binding_energy_per_A_estimated true for the parent or the daughter; (F2) mass_excess_unc_keV above 100 for the parent or the daughter; (F3) parent S_n below 2 MeV, computed from AME binding energies, where S_n of a parent whose (A-1,Z) neighbour is absent from AME counts as flagged (the neighbour is unbound or unmeasured); (F4) parent S_n <= 0 (unbound against neutron emission; subset of F3, reported separately). The "unfair" set U = F1 or F2 or F3.
Predictions (thresholds fixed now):
- C1 The five named nuclides (20B, 29F, 28F, 15Be, 13Be, as parents of their transitions) are all in U.
- C2 U is at least 5 % of the transitions and its squared-error share exceeds its count share by a factor above 1.5.
- C3 Excluding U moves the median signed error toward zero by more than 2 MeV (from about -6.2 MeV) and lowers |Spearman(e, |N-Z|/A)| over the remaining transitions below its all-transition value.
- C4 After excluding U, the |N-Z|/A >= 0.3 group has squared-error enrichment below 1.3 (from 3.42).
Verdict rule: "part of the table is not a fair test" is supported if C1 and C2 hold; it is CONFIRMED as the explanation of the asymmetry error only if C3 and C4 also hold, otherwise the isospin-slope error persists in the well-measured set and a scope note would hide a real model error, which is then reported as such. A scope note is proposed only in the first case, as an extra column or footnote with the flagged set listed, never an exclusion from the headline. Also reported: composite beta median relative error with and without U, and the counts per flag.

## Result (run 2026-12-12 after the preregistration commit ee9be74; witness beta-scope-drip-line.witness.json)
Flag counts over 1009 transitions: F1 (AME estimated "#" flag) 0; F2 (mass-excess uncertainty above 100 keV, parent or daughter) 81; F3 (parent S_n below 2 MeV or neighbour missing) 41; F4 (parent S_n <= 0) 12; union U = 99 (9.8 %), rest 910. The table is already restricted to measured parents, so no estimated (#) value enters (F1 = 0).
Named cases (S_n of the parent from AME binding energies; all in U): 20B S_n -1.56 MeV (unbound), 28F -0.20, 15Be -1.80, 13Be -0.51 (all F4, beyond the neutron drip line); 29F S_n +1.33 MeV (weakly bound, F3). 20B, 29F, 28F, 15Be have mass-excess uncertainty above 100 keV (F2); 13Be does not.
| Prediction | Measured | Verdict |
|---|---|---|
| C1 all five named nuclides in U | all five in U | confirmed |
| C2 U >= 5 % of transitions and squared-error enrichment above 1.5 | 9.8 % of transitions, 27.7 % of squared error, enrichment 2.82 | confirmed |
| C3 excluding U moves median signed error toward zero by more than 2 MeV and lowers abs Spearman vs asymmetry | median -6.09 to -5.72 MeV (0.37 MeV), Spearman -0.63 to -0.57 | falsified (the shift is small and the correlation stays strong) |
| C4 asymmetry >= 0.3 enrichment falls below 1.3 without U | 2.11 (6 transitions remain) | falsified |
Composite beta median relative error: all 1.221, without U 1.366, U alone 0.808 (U is not worse in relative terms because its Q values are large).
Verdict by the preregistered rule: the claim "part of the table is not a fair test" is SUPPORTED for the tail (C1, C2: the five worst cases are unbound or weakly bound with AME uncertainties above 100 keV, and U carries 28 % of the squared error from 10 % of the transitions), but it is NOT the explanation of the isospin-slope error (C3, C4 falsified): the rest set has median error -5.72 MeV and Spearman -0.57 against asymmetry, so the shape persists in the well-measured 910 transitions. A scope note would therefore flag the tail without hiding a real model error.
Proposed scope note (for the owner, not applied anywhere): "Parents flagged by AME as unbound or weakly bound against neutron emission (S_n < 2 MeV, 41 transitions, of which 12 unbound) or with mass-excess uncertainty above 100 keV (81 transitions) are listed as a separate column; the headline composite beta median is unchanged. Excluding them moves the median signed error by only 0.4 MeV, so the table's accuracy is not an artefact of the neutron-rich edge." Nothing wired.
