# What is still chosen or missing in the compute pipeline, ranked by the error it causes

**Date:** 2026-12-24. **Scope:** evaluation. Nothing is wired and no predicted value changes. Read with
`ACCURACY.md` §2d, §5.1 and `docs/audits/2026-12-17-stage-t2-fit-audit.md`, which list the items; this note
adds what each one costs. Baseline: the production arm (`arm_4` of
`computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json`).

**How the cost was measured.** The arm was rerun with every term of the binding written out for each nucleus.
Then one term at a time was removed, or rescaled by least squares against the measured bindings. A rescaled
term is a diagnosis: it says where the error sits. It is never a proposal for a value.

## Baseline

| Quantity | Nuclei | Median error |
|---|---|---|
| Binding energy | 2548 | 0.557 % |
| Beta decay energy, printed row | 1009 | 9.59 % |
| Beta decay energy, as the difference of the arm's own bindings | 1013 | 12.05 % |
| Alpha decay energy | 1051 | 17.93 % |

The binding error is not spread evenly. Below A = 120 the mean residual is under 1 MeV. From there heavy nuclei
are too strongly bound, by 6 MeV at A = 120 to 160, 17 MeV at 160 to 200 and 30 MeV above 200.

## Ranked gaps

| Rank | Gap | What it is now | What it costs |
|---|---|---|---|
| 1 | One nuclear radius | Three radii in one model: 1.414 fm in the Coulomb energy, 1.172 fm in the oscillator level spacing, and 1.105 fm in the Fermi energy (`a_kin_fcc`, whose comment says 1.172 fm). None of them is derived. | The heavy residual has the shape of the Coulomb term: a 3 % change of that term takes the root mean square binding error from 15.8 to 5.4 MeV. Using 1.172 fm in the Coulomb term alone underbinds by 71 MeV on average. |
| 2 | Volume and surface energy | A straight line through the model's own values at eight cluster sizes listed by hand. | See the section below. The 0.55 % binding figure depends on the list: with the derived volume, surface and curvature terms it is 1.45 %. |
| 3 | Symmetry energy | The part in (N − Z)² is derived. The linear part and its surface factor (9/4)/q are readings. | Without the linear part the beta error goes from 12 to 21 %. A 1 % change of the whole term moves it by up to 2 points. |
| 4 | Binding of the alpha particle | 29.10 MeV against 28.30 measured. It contains an added pairing term used for this nucleus only. | It hides other errors: with the right alpha binding and nothing else changed, the alpha error is 32.5 %, not 17.9 %. |
| 5 | Shell term | Magic numbers are put in by hand, with set amplitudes and a skew of 4. | With every smooth term refitted, a free function of Z plus one of N still takes beta from 14.8 to 7.3 % and alpha from 13.3 to 6.4 %. This is the largest gap once the smooth terms are right. |
| 6 | Pairing strength | 3 w/√A: an empirical shape with a model scale. | Without pairing the beta error is 28 %. |
| 7 | Beta energies do not use the binding table | A separate formula, with pairing 3.5 w where the bindings use 3 w. | The two answers differ by 208 keV in the median. Energy is not conserved around a cycle of decays. |
| 8 | Energy of one bond | Port cap, linear spectral measure, half share per contact, octahedron weight. | It fixes the volume energy, which must be right to about 0.1 %: a 1 % change takes binding from 0.55 to 2.3 % and alpha from 18 to 29 %. |
| 9 | Coupling of valence protons and neutrons | Missing. Deformation carries part of it by a set rule. | After ranks 1 to 5, alpha goes from 6.4 to 4.1 % and beta from 7.3 to 6.3 %. |
| 10 | Alpha formation factor | Not derived; 1/20 is set by hand at N = 126. | 7 powers of ten in the half-life of polonium 212 from one shell configuration. |
| 11 | Free neutron | The rule for the decay functional and the scale of the mass split are not derived. | −2.20 % on the decay energy, −18 ppm on the neutron mass. |
| 12 | Weak couplings | The axial coupling and the quark mixing are conditional. | −0.67 % and +0.55 %; −9.2 % for the strange mixing; +5.9 % on the neutron lifetime. |
| 13 | The integer 12 in the proton identity | A fitted integer. The factor 2 is a reading. | 0.65 % of the proton mass. It sets q, which enters every row; the muon misses by 211 ppb. |
| 14 | Nuclei outside the bulk rule | 71 light nuclei use separate rules. | 2.0 % median; hydrogen 4 to 6 come out unbound. |
| 15 | Two-loop coefficient of 1/α | A conjecture. | Under 1 ppb. |

Fourteen of the 70 conditional rows also rest on a hypothesis that is not yet a conjecture in the paper
(`ACCURACY.md` §2b).

**Errors cancel now.** Ranks 1 to 4 partly hide each other. Closing one alone can make a printed error larger,
so they have to be derived together and judged together.

## First result: the volume, surface and curvature energies, derived

The energy of a cluster is a sum over the edges, triangles, tetrahedra, hinges and octahedra of the
face-centred cubic lattice, so its expansion for a large ball can be computed. No list of sizes is needed.

**Volume.** In the bulk each site has 12 neighbours, so with three ports every cap is 1/4, and the share of an
edge in two tetrahedra and two octahedra is `z q⁻² = 1/[2]` for `z = q³/(q² + 1)`. Per nucleon there are 2 like
and 4 unlike edges, 8 triangles, 2 tetrahedra, 6 hinges and 1 octahedron. At N = Z

    a_vol = (2 b_like + 4 b_pair)/[2] + (8 w_face + 2 w_tet + 6 w_hinge + w_oct)/4 = 15.3788 MeV.

**Surface.** Cut the lattice by a plane with normal n. The energy of a site at depth t changes only when t passes
a value n·u, for a neighbour vector u. So the energy lost per unit area is a sum of (energy step) × (n·u), linear
in n on each cone where the order of these values is fixed. There are 1053 cones in one sixteenth of the sphere.
The integral of n over a spherical polygon is half the sum of its side arcs times their unit normals, so the
mean over the sphere is a finite sum of arcs: `a_surf = 20.4762 MeV`.

**Curvature.** At the next order in 1/R each step carries `|u|² − 3 (n·u)²`, a harmonic quadratic form. Its
integral over a polygon is a sum over the corners: `a_curv = −4.3407 MeV`. Hence

    B(A) = 15.3788 A − 20.4762 A^(2/3) + 4.3407 A^(1/3) + O(1), averaged over the radius.

**Check.** The direct count of balls up to A = 7000, averaged over radius windows, differs from this by a constant
of about 5 MeV that does not grow with A. The production line gives 14.7601 and 15.9266 without a curvature term;
the probe reproduces it on its own list. That line is not this expansion: its eight sizes are closed clusters.

**Effect on the errors, for information.** With the derived coefficients in place of the line, and nothing else
changed, the median binding error goes from 0.545 to 1.45 % on the bulk nuclei and the alpha error from 17.9 to
26.7 %. Beta energies do not see these terms. So part of the printed accuracy comes from the choice of the eight
sizes. Nuclei between A = 16 and 160 are then underbound by 7 to 16 MeV and those above 160 overbound. This is the error that
gaps 1, 3, 4 and 5 have to explain. It is not an argument for the line.

**Correction (same day): the ball is not the shape to use.** The binding energy belongs to the shape of lowest energy. Its surface term is
18.2116 MeV (18.3601 in `wulff.py`, which gave two different kinds of facet the same energy), and its edge term adds 1.5294 MeV on A^(1/3). With these, the
volume term and the Coulomb energy at 1.172 fm, the median binding error is 0.40 %, against 0.54 % in production for the same nuclei; beta and alpha get
worse. Derivation and all rows: `computations/probes/wulff_edge_term/RESULTS.md`.

Probe, with its preregistration and results: `computations/probes/bulk_volume_term/`.

## Open pull requests that bear on a gap

| Pull request | Gap | What it does |
|---|---|---|
| #18632 | 4, 8 | One trace in every binding term of the tower. Changes printed values. |
| #18378 | 10 | Barrier integral, radius rule and interior speed. Corrects four table rows. Conflicts with main. |
| #18443 | 11 | Refutes and retires two conjectured neutron corrections. |
| #18597 | mass laws | Removes a retired strange ratio; proves what the pion and kaon laws do not fix. Conflicts with main. |
| #18427 | charge | Proves the charge is read from strand labels. Corrects a scorecard row. |
| #18423, #18432, #18363 | 1 | Say which premises the Fermi spacing and the Coulomb laws need. They narrow the radius gap; #18363 waits for #18199. |
| #18437 | 8 | Part of Bridge A, under nearly every binding row. |
| #18439, #18388 | 15, 11 | Prove that a coefficient is not fixed by the present premises. |

None of them lowers a printed error by itself.

## Limits
- The costs of ranks 1 to 9 are for the 2477 nuclei under the bulk rule and are double-precision diagnostics.
- Ranks 5 and 9 use free functions, so they are upper bounds on what a derived term can gain.
- No Lean statement is made here.
- The diagnostic scripts are not in the repository, because they use double precision. They are kept with the
  project files, folder `pipeline-evaluation-2026-12-24`.
