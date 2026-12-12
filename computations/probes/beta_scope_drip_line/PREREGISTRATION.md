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
