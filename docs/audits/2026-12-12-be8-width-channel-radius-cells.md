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

## Addendum: can a corpus rule pick the cell before looking at Gamma? (owner question "derive?")
**Answer: a consistency rule exists, it is not a derivation, and it was formulated after the numbers were known.**

Rule (hypothesis, stated here and not wired): use the alpha-alpha separation and internal profile of the geometry the production binding already uses. The production arm is the simplicial K4 (tetrahedral bond) network with bond length l_bond = (3/2) lambda_pi-bar; two touching K4 alphas are at 2 l_bond = 4.241 fm, and a bond network is a linear (1D radial) channel. This picks the K4-bond 1D cell, +1.12 % (+0.25 sigma). The Wigner-Seitz sphere with the 3D uniform-density limit belongs to the other geometry (uniform sphere charge, `conj:uniform-sphere-fcc-charge`), which the production binding does not use.

What this does and does not establish:
- Why it is not derived: (i) that the 1D limit is the right internal profile for a bond channel is the hypothesis `conj:alpha-preformation-unity` (theta^2 = 1) restated, not proved; (ii) 2 l_bond as the channel radius, rather than another multiple, is a reading of the probe's own definition.
- Why it is post hoc: I formulated the rule with all eight cells on the table. A rule fixed before looking would have to be written down first; this one cannot count as a prediction.
- Out-of-sample test that would settle it: apply the same rule (K4 bond geometry, 1D limit, channel radius from l_bond) to another measured two-cluster width before looking at it, e.g. 5He (alpha + n) and 5Li (alpha + p), which need an l = 1 penetrability that `evaluate_be8_resonance_channel` does not have. Not built here. Until it passes, the row quotes both cells with the selection caveat (done in ACCURACY row 6 on the owner's card).

## Held-out l = 1 test: 5He and 5Li (preregistered in `PREREGISTRATION_5he_5li.md`, run `a5_held_out.py`)

Result: **the preregistered primary arm FAILS.** Validation V0 passes exactly (the l-general code at l = 0 reproduces the corpus 8Be 1D value, 5.63219250902852 eV, relative difference 0).

| nucleus | reference | primary (1D, R = 3.4567 fm, E = AME Q) | at the evaluation's own energy |
|---|---|---|---|
| 5He (alpha+n) | 648 keV (extended R-matrix, 798 keV above threshold) | 603.8 keV, -6.8 % | 683.8 keV, +5.5 % |
| 5Li (alpha+p) | 1.23 MeV (ENSDF adopted; Q 1.97 MeV) | 1702 keV, +38.4 % | 1710 keV, +39.0 % |

The preregistered criterion was both within 25 %; 5Li misses by 38 %. The secondary arms (bounding-sphere 1D, Wigner-Seitz 3D) give 5He -7.8 % / -4.6 % and 5Li +36.9 % / +47.7 %: none passes. Scope (a) negative: the radius-by-dimension pairing that lands on 8Be does not transfer to alpha+p.

Caveats that cut both ways, and which do not change the verdict: (1) published 5Li widths range 1.23 to 2.6 MeV by reaction and analysis (TUNL A=5 page), and 5He 0.65 to 1.36 MeV, so for widths comparable to the energy the reference is analysis-dependent; 1.70 MeV lies inside that range, but choosing that reference after seeing the result would be the selection this test exists to avoid, so it is not used. (2) The formal single-level width is not the observed pole width at Gamma ~ E. (3) 5He, an uncharged channel, passes within 7 %, so the failure is specific to the Coulomb l = 1 channel (the penetrability P = 0.335 at R = 3.46 fm).

Reading: the rule is not supported out of sample. The Gamma(8Be) row stays Conditional with both cells and the selection caveat; no change to ACCURACY.

## "Derive the rule?" (owner, 10:30Z), attempt without looking at Gamma

Corpus objects: the K4 simplex (alpha) with bond length l_bond = (3/2) lambda_pi-bar, centroid-to-vertex distance sqrt(3/8) l_bond, a bond network as the cluster-cluster link. Deriving the contact distance from these gives the centroid-bond-centroid separation (1 + 2 sqrt(3/8)) l_bond = 2.2247 l_bond = 4.718 fm, which is the "K4 bounding spheres" cell, +23.1 % in 1D and +49.1 % in 3D. That is the geometry the corpus objects give by themselves, and it misses. The 2 l_bond radius (4.241 fm) is not obtained from them: it equals the vertex-to-vertex bond length counted twice, i.e. it treats each alpha as a point on a bond with a unit-length arm. Missing premises: (P-a) why the channel radius is 2 l_bond (a bond diameter) and not the centroid separation 2.2247 l_bond; (P-b) why the internal profile is the 1D limit (theta^2 = 1 for the bond channel, `conj:alpha-preformation-unity`). With the geometrically derived radius there is no preregistrable cell within 1 sigma at all (best +23 %). So the rule is not derivable from the present corpus, and the one derivable radius is disfavoured by the measurement.
