---
# qou-nurv
$schema: bean/1.0.0
title: 'Critical review of the neutrino probes (F2, F3, F10, N5, mass sum, double beta): findings to fix'
status: in-progress
type: task
priority: normal
tags:
    - neutrino
    - sm-26
    - review
created_at: 2026-12-29T17:20:00Z
updated_at: 2027-01-02T01:30:00Z
parent: qou-8lxd
---

Review done on main e9357679a. Owner tapped "Fix all the page errors" 2026-12-29 17:11Z; PR #21565 merged 18:51Z with the page and scorecard fixes. PR #22728 merged 2027-01-02 01:27Z with the two-scales sentence and the fit label. The F3 and F10 rows are covered by `docs/audits/2027-01-01-selected-f2-f3-f10-attack.md`. Still open: the other neutrino probes have checks that test only arithmetic and do not say so.

- [x] `bring-a4-seesaw-pmns-conjecture` clause 2: a 1/3 second column forces sin^2 theta_12 >= 1/3 (0.341), which JUNO (arXiv:2609.37895, 0.3036 +- 0.0064) excludes at 5.8 sigma; the F10 branches also violate it.
- [x] ACCURACY note [75] scores the unrun seesaw scale (+0.80 %) that notes [27], [29], [60] call excluded (-34.4 % with running). Line 430 calls F2 a theorem; the register says Fit.
- [x] `juno-ordering-and-mass-triad` and `predictions-intro`: 16 tanh^2(ln q0) = 0.1729 is m2/m3; the splitting ratio is its square, 0.029907.
- [x] "Normal ordering: blind prediction" is an input (m1 = 0 and m2 < m3 are set by hand).
- [x] F10: two branches kept by matching the reactor angle; label as chosen with data in view.
- [ ] (Stated in the header of `neutrino_unknot_sweedler_lift_probe.py`, #22728; not yet in the other neutrino probes) Most assertions test arithmetic only: m3 = 500 meV and theta_13 = 24.5 degrees both pass.
- [x] Data: update to JUNO. F3 goes from +0.13 to +1.1 sigma; F3 with the unrun scale gives dm21^2 at +3.2 sigma. Record the worse numbers, re-choose nothing.
- [x] ACCURACY note [40]: the two-neutrino double beta factors agree with a 1985 calculation to 0.8 %, but are 10 to 25 % above Kotila and Iachello (2012), which the witness already holds.
- [x] JUNO page: its double beta band 1.22 to 3.19 meV uses a second version of the seesaw scale (m3 = 43.6 meV), the table band 1.14 to 2.97 meV the first (40.6 meV); both are excluded, and the paper should say it carries two; KATRIN citation is the 2022 one.
- [x] `neutrino_unknot_sweedler_lift_probe.py` selects powers 12 and 3 by measured windows: label as a fit.

Related: qou-qydm, qou-mrsc.
