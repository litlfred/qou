# Preregistration addendum: the light band under the TF edge rule (written before any run)

Follow-up promised in PR 12659 / thread "Settle the light nuclei and deuteron g", after PR 12667 (TF, fractional link closure, 2.12 % weighted) landed. Scope (a), nothing wired, nothing Derived; AME2020 is the comparison side only.

## Literature
As in `PREREGISTRATION.md` of this directory and PR 12670 (odd-odd staggering). TF is the Reading of PR 12667 (Turaev and Viro 1992 boundary class, log-affine interpolation between z_D and 1/2); not re-derived here.

## Arms (fixed now, 0 parameters)
TF = `edge_link_closure_probe.Bfull(z, n, "TF")`; TFL = TF minus `pauli_ladder_conditional.ladder_shift(N, Z, eps_F)` with eps_F exactly as `ladder_plus_edge_share` (35.0196 MeV). Population: AME2020 nuclides with a measured binding and 2 <= A <= 20 (same filter as `oddodd_probe.py`).

## Scores
Mean |B - B_AME| / B_AME over (a) 2 <= A <= 20 and (b) 4 <= A <= 20; the share of the (a) rise TF to TFL carried by ²H and ³H.

## Predictions (written now)
- Q1 On (a), TFL is at least 1.5 times TF (the A <= 3 step is rule-independent: the ladder does not see the edge share).
- Q2 On (b), TFL minus TF is below 1.5 points.
- Q3 ²H and ³H together carry at least 80 % of the (a) rise.
If all three hold, the PR 12678 domain A >= 4 carries over to a TF-based ladder row unchanged.
