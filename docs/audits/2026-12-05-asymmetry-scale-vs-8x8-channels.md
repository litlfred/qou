# Does the asymmetry scale share a factor with the pairing scale? (8⊗8 channel q-dimensions; qou-o16c, cross-lead PR 12123)

Scope (a). **Not preregistered in the strict sense**: the arithmetic is five lines and was run before this note was written,
so the trial count is declared here after the fact and the result is a post hoc comparison.

Trials: 4 channels of 8⊗8 (1, 8, 10, 27; dim_q = [p+1][r+1][p+r+2]/[2]) × 2 conventions ([n] in q0 or in q0²) = **8
candidate values**, each compared with 3 targets (the missing curvature × A / b_pair: −26.6 all-A median, −31.3 at A 91–150,
−30.5 at A ≥ 151) = 24 comparisons. q0 = 1.1099785827513808 (proton pin), mpmath 30 dps.

| channel | dim_q (q0) | dim_q (q0²) |
|---|---|---|
| 1 | 1 | 1 |
| 8 | 8.264 | 9.092 |
| 10 | 10.669 | 12.875 |
| 27 | 29.430 | 37.724 |

Relative gap of the 27 (q0) from the target magnitude: 3.6 % (A ≥ 151), 6.3 % (A 91–150), 9.6 % (all-A). The q0² convention
misses by 17–30 %. No other channel is within a factor 2.

Reading: the 27 in the q0 convention is the only candidate in the right range, 3.6–9.6 % off, **worse than the 0.2–2.7 % the
pairing thread reports, and the target itself moves 15 % between A bands** (−26.6 to −31.3), more than the gap. The data
cannot say whether the match is structural. With 8 candidates spread over 1–38 a single one landing in the 26–31 window
is not strong evidence. Verdict: **not shown, not excluded; the pairing and asymmetry scales are both of order dim_q(27),
no stronger claim.** Also note the target divides by b_pair, so a shared 27 factor would have to appear as dim_q(27) over
b_pair's own definition, which this test does not separate.

What would decide it: derive the T(T+1) coefficient from a channel weight (a Casimir eigenvalue ratio, not a dimension),
then compare. Dimension matching alone is the selection the no-fitting rule warns about.

## Correction (pairing thread, PR 12123, 2026-12-05 20:18Z): unit mismatch, shared-scale reading dropped
The pairing thread's ×29.7 is in units of ε = b_pair·w_like/4 = 0.449 MeV; the targets above (−26.6, −31.3, −30.5) are in
b_pair = 2.278 MeV. In one unit they differ by b_pair/ε = 5.07 (about 5.08): the asymmetry target is about 159 ε against
29.7 ε. The 3.6–9.6 % "match" with dim_q(27) above compared numbers in different units and is **withdrawn**. The
pairing and asymmetry scales do not share one dim_q(27) factor on this evidence. Verdict above ("not shown, not
excluded") is superseded: **not shared**, as a scope-(a) statement about dimension matching only.
