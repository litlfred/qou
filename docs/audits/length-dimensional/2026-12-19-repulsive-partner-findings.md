# Findings: repulsive partner with healing-length range (scope a negative)

Probe: computations/probes/length_repulsive_partner_probe.py; output: 2026-12-19-repulsive-partner-output.json.
Preregistration: 2026-12-19-repulsive-partner-prereg.md.

Result: of 24 formulas, 12 have a stable minimum, and none lands within 1% of d = (3/2) lambda_pi-bar = 2.12 fm. The minima lie at 7.4 to 25 fm,
3.5 to 12 times the target. Null mean hits per target: 0.0365, so no selection-hazard issue arises because there are no hits.
The 12 formulas with pion ranges (L = lambda_pi-bar, xi_pi) have no minimum at all: the U-1 depth eps = 4.19 MeV is too small
against the kinetic term at those ranges, matching the earlier no-bound-minimum finding (PR 12349).
The prediction in the preregistration (long ranges give none near 2 fm) held for the 47 and 33 fm ranges, which gave minima far above 2 fm; the
statement that pion ranges might work did not.
What this does not show: the K values and the exponential form are chosen forms, not derived. The partner and its scale remain open.
Nothing is wired and no Lean is added (the form is not derived, so a class would assume it).
