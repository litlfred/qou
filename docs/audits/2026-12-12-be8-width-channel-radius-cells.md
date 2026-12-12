# Gamma(8Be): two of eight radius-by-dimension cells land within 1 sigma (2026-12-12)

Scope: diagnostic, preregistered in `computations/probes/be8_channel_radius/PREREGISTRATION.md` before the run. Nothing is wired, rescored or removed. Output: `computations/probes/be8_channel_radius/scan.out.txt`; script `be8_channel_radius_scan.py` (mpmath end to end, reuses the committed R-matrix function of `alpha_cluster_dumbbell_be8_and_halo_probe.py`).

## Literature first
Lane and Thomas 1958: the channel radius is a matching radius, and a width computed at a fixed (Wigner-limit) reduced width depends on it. Standard 8Be analyses use about 4 to 5 fm (comparison only, not an input here).

## Why it matters for the scorecard
ACCURACY section 2, row 6, quotes the collapsed single-sphere Gamma(8Be) (-0.89 dex, -87 %). Table 3.7b also carries the Conditional touching-dumbbell row at -3.39 % (-0.75 sigma). Both come from one formula at different radii, so the headline depends on which radius is used.

## Result (Gamma_exp = 5.57 +- 0.25 eV)
| radius (fm) | derived length | 3D Wigner limit | 1D Wigner limit |
|---:|---|---|---|
| 2.344 | collapsed sphere 2 r0 | 2.736 eV, -50.9 % (-11.3 sigma) | 2.352 eV, -57.8 % |
| 3.721 | Wigner-Seitz alpha pair 2^(5/3) r0 | **5.381 eV, -3.39 % (-0.75 sigma)** | 4.502 eV, -19.2 % |
| 4.241 | K4 bond diameter 2 l_bond (= 2d) | 6.782 eV, +21.8 % | **5.632 eV, +1.12 % (+0.25 sigma)** |
| 4.718 | K4 bounding spheres | 8.306 eV, +49.1 % | 6.856 eV, +23.1 % |

Radius that reproduces the measurement within 1 sigma: 3D 3.80 fm (band 3.70 to 3.89), 1D 4.215 fm (band 4.107 to 4.320).

Preregistered predictions: P1 monotone, band narrower than 0.3 fm: pass (0.20 fm and 0.21 fm). P2 the WS radius lies in the 3D band: pass (3.721 is just inside 3.696). P3 the 1D radius exceeds the 3D one by 5 to 20 %: pass (1.110). P4 exactly two of eight cells within 1 sigma, at different radii: pass.

## Reading (scope a)
- The two cells that land are the two geometrically consistent pairings: a volume-equivalent sphere with the 3D Wigner limit, and a linear bond diameter with the 1D limit. The two cross pairings miss by 19 % and 22 %. So the table's -3.39 % is not a lone lucky cell, but it is one of two, and they differ by 4.5 % (about one experimental sigma). The honest model spread on Gamma(8Be) is therefore about +-2 %, not the single -3.39 %.
- No rule in the corpus chooses between the two pairings before looking at Gamma. Reporting only the WS cell would be selection; the table currently reports it as the Conditional row and the K4-bond 1D value appears only inside that row's description.
- The collapsed -0.89 dex headline in section 2 row 6 is the cell furthest from the measurement and is the one the headline uses.

## Proposal (not applied; owner call because it changes what a scored row says)
Row 6 headline: quote both Conditional cells (-3.39 % and +1.12 %) and name the collapsed -87 % as the superseded arm. Nothing in this PR changes ACCURACY.md.

## Not shown
That either pairing is derived: the Wigner-limit reduced width (theta^2 = 1) and the choice of radius are both hypotheses (`conj:alpha-preformation-unity`, `conj:uniform-sphere-fcc-charge`). No Lean class is added, so no row is wired.
