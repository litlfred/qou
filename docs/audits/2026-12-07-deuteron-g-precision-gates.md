# Precision gates on main for the deuteron backward-g content (PR 12097), and a K-offset test

**Date:** 2026-12-07 · **Main at:** `08686a23e` · **Scope:** (a), nothing wired, no number in the paper moves.

PR 12097 (merged 2026-12-05) added `computations/probes/deuteron_backward_g/`. Its precision gates were never run, and the shared offset K of reading R2 had no test.

## Literature
Nothing new to cite: the test pins the algebra of PR 12097's reading R2 (Talmi; Cohen-Kurath 1965; arXiv 0710.0310 as cited there). No derivation is claimed.

## Precision gates (`scripts/precision-gates.sh`, full run on main)
Five blocking gates are red on main; **none names a file of PR 12097** (`deuteron_backward_g/`, nor its inputs `n14_isospin_gap_size/`, `edge_isospin_channels/`):

| gate | offenders on main (not this PR's) |
|---|---|
| q0-anchor refill ratchet | `weyl_surface_size/mass-ratio-vs-filling.witness.json`, `yd_star_triangle/yd-exact.witness.json` (2 new unstamped) |
| module-const precision | `gibbs_two_leg_gap_survey/probe2.py:13` (module-scope `mpf('1.1099785827513808')`) |
| reference-literal ratchet | truncated `B_2H = 2.224566` literals in 4 other scripts |
| mpf json encoder ratchet | 9 new bare `json.dump` sites (gibbs, neutron_*, vertex_average_strong_em, weyl_surface_size, yd_star_triangle) |
| mixed mpf/f64 -> serializer | candidates only, none in `deuteron_backward_g/` |

The deuteron probe reads B_d from `codata_constants.AME_B_DEUTERON_MEV_VALIDATION` (not a truncated literal) and runs at 60 dps.

## Reproduction
Re-running `deuteron_backward_g_probe.py` reproduces `deuteron-backward-g.result.json` byte for byte. The committed `out.txt` was **stale**: it printed R2 (B_s = −0.074) g = 511.82746 MeV, while the JSON (and the rerun) give 511.827506. It is regenerated here; no stored number in the JSON or the audit moves (the audit quotes 511.8).

## The K-offset test
`computations/probes/deuteron_backward_g/test_k_offset.py` (mpmath 60 dps, 5 tests, all pass): K matches the recorded values to 1e-50; with K both channels reproduce B_d and B_s exactly; K = (B_d w0 − B_s w1)/(w1 − w0) is positive, in 1.70 to 1.86 MeV and grows as the singlet is pushed further unbound; K = 0 exactly when B_s = B_d w0/w1, the bound singlet of the refuted reading R1. The test pins that K is a second fitted parameter, not a corpus object.

## Provenance fix (owner card 2026-12-07 01:36Z, "Do all of these")
`deuteron-backward-g.result.json` had `"fitted": {}`, while the audit lists fitted parameters R1: g; R2: g, K. The producer now writes `{"R1": ["g"], "R2": ["g", "K"], "R3": ["g"]}` and the result was regenerated; no number moved. `test_k_recorded_as_fitted` pins it.
