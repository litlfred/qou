# Tait network, relabelling arm: findings (issue 13793; bean qou-tnur)

Preregistration `2026-12-13-tait-relabelling-preregistration.md` committed first. Probe `computations/probes/diatomic_tait_relabel_probe.py` (imports the PR 13868 harness unchanged), output `2026-12-13-tait-relabelling-output.json`. arb arithmetic, 200-bit. Scope (a), nothing wired, no measured input. Cross-check of the harness: its E0 control gives 7.428473163 at A = 8, mode S, matching PR 13817.

max/min of G*A over A = 8, 12, 17, 24, 40, 56 (flat would be near 1; pairing demand G ~ 1/A):
| interface class c | mode U | mode S |
|---|---|---|
| 0 (g mod 3 = 0) | 7.86 | -0.31 (G changes sign) |
| 1 | 7.92 | 7.94 (A = 17 outlier 0.082 vs ~0.02) |
| 2 (corpus labelling, = E1) | 6.24 | 6.24 |
| mean over c | 6.88 | 6.24 |

- P1 held: RL(2) reproduces E1 (U 6.242, S 6.236 against 6.24 recorded).
- P2 failed as written, for a bookkeeping reason: S0 has G changing sign (from -0.035 at A = 8 to +0.032 at A = 17 and back), so max/min of G*A is negative, below the 2.0 threshold only formally. Substance: no labelling is flat. U and the S1, S2 cases are 6.2 to 7.9; S0 and S1 have |G| about 0.02 to 0.035 (conductance nearly cancels between signed edges), which is not the 1/A pairing shape either.
- P3 reported: at A = 24 mode U, RL(0) and RL(1) differ from RL(2) by -61 % and -62 %. The labelling matters by a factor 2.5 in level, not in A-dependence.

Reading. Relabelling the three strands within a nucleon (which generator class carries the interface multiplier) changes the conductance level by a large factor in U and can cancel it almost entirely in S, but it never makes G*A flat. The average over relabellings is no better (6.88 U, 6.24 S, the S average being dominated by class 2 because the other two are near zero). So bean qou-tnur loses its relabelling arm; the cable-average arm was reported negative earlier (PR 13868). What remains untested on the Tait network is a weight that depends on the position of the bond along the word (a profile in A), which would need a corpus source for the profile. Default if nothing is decided: nothing changes.
