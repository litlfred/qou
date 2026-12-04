# Why the light band (A ≤ 16) looks overbound (2026-12-04, bean `qou-h1e0`)

Diagnostic only. Nothing here is wired, fitted or used in a proof, so no Conditional row and no
Lean class is proposed. Probe `computations/probes/light_band_overbinding/` (readings
preregistered in its `PREREGISTRATION.md`, committed before the run; the isospin follow-up
`posthoc_isospin_probe.py` is **post hoc** and labelled so). Production evaluator (port cap
P = 3), corpus Coulomb `coulomb_energy_mev`, proton q₀ pin, 71 AME2020 rows with 2 ≤ A ≤ 16.
Measured, not carried: band mean signed error **+17.30 %**, matching the anatomy audit.

## Literature (comparison only)

Deuteron bound (T = 0), dineutron and diproton unbound (T = 1, nn scattering length ≈ −18.9 fm,
a virtual state). Hafstad–Teller (1938) α-bond counting for A = 4n; Wigner (1937) supermultiplet
energy, largest at small A; Bethe–Weizsäcker asymmetry a_A ≈ 23 MeV, which weighs
(N−Z)²/A and is therefore largest in relative terms at small A. Pairing a_P/√A.

## Result (Reading, from measurement)

**The +17 % is not a light-nucleus effect. It is the missing asymmetry energy, seen in a band
whose AME rows are mostly far from N = Z.** Near-symmetric light nuclei are *under*bound.

| rows (A ≤ 16) | n | mean signed error |
|---|---|---|
| \|N−Z\| = 0 | 8 | −7.3 % |
| \|N−Z\| = 1 | 14 | −8.8 % |
| \|N−Z\| = 2 | 14 | +28.3 % |
| \|N−Z\| = 3, 4 | 22 | +29.3 % |
| \|N−Z\| ≥ 5 | 13 | +28.4 % |

49 of the 71 rows have \|N−Z\| ≥ 2, so the band average is dominated by them. The band's own
"best uniform factor 0.955" is the average of a +29 % group and a −8 % group, and should not be
read as "light nuclei want a smaller strong part".

**Isobar slope.** At A = 16 the needed strong part (B_AME + C) falls by 70.7 MeV from ¹⁶O (8,8)
to ¹⁶Be (4,12); the model's strong part falls by 21.4 MeV, about a third. The same ratio holds
along the A = 10, 12, 14 chains. So the model's symmetry energy is roughly a third of what the
light chains need (the anatomy audit's bulk fit found about half).

**Where the asymmetry is lost (post hoc).** Production gives like-nucleon edges
`w_like/pn = 0.78810` of the pn bond (`b_pair = 2.27828` MeV), so a pn → nn swap costs only
0.48 MeV per edge. Like-nucleon edges carry 22 % of the strong part in the \|N−Z\| ≥ 2 rows.
Diagnostic counterfactuals on the edge term only (cell terms unchanged):

| \|N−Z\| ≥ 2 rows | mean signed |
|---|---|
| production (like = 0.788 · pn) | +28.8 % |
| like = pn | +37.7 % |
| like bonds carry nothing | −4.6 % |

So almost all of the light-band surplus equals the binding the model gives to like-nucleon
bonds. This is the same defect AGENTS.md records for the A = 3 Mayer sign (`qou-q8vl`): the
live model binds the nn and pp pairs, where the two-nucleon spectrum binds only pn. The two
derived bond families are already excluded from supplying that pattern
(`SingleCrossingAlwaysBinds.interface_mem_Ioo`, `InterfaceScalar.mu_sum_eq_one`). "Like bonds
carry nothing" is a diagnostic, **not** a proposal: choosing it because it lands would be
selection against the target.

## The other candidates

| id | candidate | measured | verdict |
|---|---|---|---|
| C2 | cell terms F+T+H | ≈ 50 % of the strong part at N = Z; edges alone give −56 % | needed, not the source; with them N ≈ Z is still underbound |
| C3 | uncapped ports (deg ≤ 3) | all vertices uncapped only for A ≤ 4; none from A = 10; edge weight per nucleon flat at 1.47 from A = 4 | not the driver (A ≤ 4 errors are +2 % to +8 %, −7 % for ⁴He) |
| C4 | Coulomb shapes | uniform ball +18.2 %, derived +17.3 %, Coulomb off +28.8 % | not the driver (shapes move the band by 0.9 points) |
| C5 | missing pairing | odd-odd +49 % overall, but −0.5 % for \|N−Z\| ≤ 1; inside \|N−Z\| ≥ 2: even-even +5.2 %, odd-A +21 %, odd-odd +62 % | real and second: on top of asymmetry, the far-from-stability odd-odd rows are where a missing pairing gap shows most |

## Against the preregistration

C1 held as the main driver, with two misses I record: near-symmetric rows are not "< 5 %
overbound" but 8 % *under*bound, and the error does not grow with (N−Z)²/A past \|N−Z\| = 2; it
plateaus near +29 % (the linear fit on (N−Z)²/A² has intercept −34 % and slope 5.0, a poor
description). C2 and C3 behaved as predicted (not drivers), C4 as predicted (< 2 points), C5 as
predicted in order (odd-odd > odd-A > even-even) but larger than "a few %".

## Consequence

- The light band does not need a separate fix. Its overbinding belongs to `qou-o16c`
  (asymmetry), with a pairing part in `qou-r6r0`. Near N = Z the light band joins the bulk
  shortfall of `qou-h1e0` (¹²C −18 %, ¹⁶O −20 %), so the strong deficit starts below A = 16.
- The open derivation question sharpens to: what in the strand picture makes a like-nucleon
  bond (nearly) unbound while keeping the pn bond, the requirement `qou-q8vl` reached from the
  A = 3 Mayer sign. Both routes now point at the same missing isospin structure.
