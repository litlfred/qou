# Results: averaged and ground-state strong readouts (2026-12-14)

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md) (items 1-5 in 6d041c54a; addenda 1-2 before
their runs). Scored column: production `strong_contact_budget_mev` minus corpus Coulomb, then the
production shell term recomputed on the new pre-shell binding.

## Averaged readout (trace over all charge-Z arrangements)

- Exactness: the closed-form average equals brute-force enumeration over all subsets (A <= 11) to
  3.6e-94 MeV.
- H0, mirror symmetry: exact (0.0) on all 226 mirror pairs in the table and on direct checks. No
  `min(Z, N)` rule is needed.
- Strong part: lower than production for 99.9 % of nuclides; median shift -18.1 % (range -21.4 % to
  +0.7 %). The preregistered guess (item 4) held.
- Accuracy, mean |B - AME| / AME, with shell term:

| set | n | production | averaged |
|---|---|---|---|
| preregistered set (`AME_BINDING`) | 61 | 12.85 % | 30.02 % |
| all AME 2020 (addendum) | 3547 | 9.35 % | 30.35 % |
| A 17-56 | 438 | 9.23 % | 25.57 % |
| A 57-150 | 1459 | 6.00 % | 27.59 % |
| A 151-300 | 1583 | 2.64 % | 26.84 % |

  Mean signed error moves from -0.15 % to -23.2 % on the full set. The sibling probe on branch
  claude/project-thread-klezt3 (capped `evaluate()` cells) found the same direction (median strong
  shift -19.9 %).

- Note on the preregistered set: item 2 called `AME_BINDING` "the set production scores". It holds
  only 61 named nuclides; the full comparison uses `computations/data/ame2020.json`. Both are reported.

## Ground-state check (addendum 2)

- G1: for 51 of 67 scored nuclides with A <= 16, some arrangement has a larger strong part than
  production's placement (largest gap 8.26 MeV, at Z = 2, N = 6). The other 16 are already optimal.
- G2: for 3342 of 3547 nuclides, a single proton-neutron swap from production's placement raises the
  strong part. Median gain 0.33 % of S, largest 15.09 MeV.

So production's `p_pref` placement is neither the average over arrangements nor the best arrangement.
It is one ordered arrangement, close to but below a local maximum.

## Lean

`QOU/Nuclear/ArrangementComplementSymmetry.lean` (sorry-free; axioms propext, Classical.choice,
Quot.sound): for any readout `f` with `f Sᶜ = f S`, the sum over z-subsets equals the sum over
(A - z)-subsets (`sum_powersetCard_compl_symm`), the counts agree (`card_powersetCard_compl_symm`),
and the maximum agrees (`sup'_powersetCard_compl_symm`). This proves mirror symmetry outright for
both the trace readout and the ground-state readout, with no conjecture class.

## What it means

- Switching production to the averaged readout makes mirror symmetry a theorem but costs about 21
  points of mean accuracy. The trace treats every arrangement as equally likely, which is an
  infinite-temperature isospin average, not a ground state.
- A binding energy is a ground-state energy, so the maximum over arrangements is the readout with the
  stronger derivational claim. It is also mirror symmetric by the same lemma. Its value is not yet
  computed beyond A = 16 (exact) and one-swap bounds (G2); the full maximum is a binary optimisation.

## Ground-state readout (addendum 3, owner chose "Compute ground-state readout first")

`S_gs = max over charge-Z arrangements of S_P`. Sample fixed in advance: all 67 scored nuclides with
A <= 16 (exact maximum by enumeration) and, for each A > 16 divisible by 10, the scored nuclide at the
lower-median Z (28 nuclides). Above A = 16 the value is a local maximum reached from production's
placement by best-improvement swaps (1 to 11 swaps; the 2000 cap was never hit), so it is a lower bound.
Witness: `ground-state-readout.witness.json`.

- Strong part: up to 7.6 % above production for A <= 16 (0 % at the N = Z nuclei, which are already
  optimal); 0.05 % to 3.2 % above production for A > 16.
- Mean |B - AME| / AME with shell term, production -> ground state, same nuclides:

| band | n | production | ground state |
|---|---|---|---|
| A 17-56 | 4 | 9.67 % | 8.10 % |
| A 57-150 | 10 | 7.47 % | 6.54 % |
| A 151-300 | 14 | 2.26 % | 1.81 % |
| A 2-16 | 67 | 241.4 % | 244.7 % |

  Above A = 16 every band moves closer to AME; the light band was already far off in production and
  moves slightly further. Small samples above A = 16; read as direction, not a score.

- Scope: the Lean lemma `sup'_powersetCard_compl_symm` makes the TRUE maximum mirror symmetric. A
  local maximum reached from a seed is mirror symmetric only because the seed is chosen at min(Z, N),
  which is the current convention, not the theorem. Wiring the theorem-backed readout needs either the
  exact maximum or a proof that the ascent reaches it.

## Addendum 4 result (exact maximum by integer program), complete

The first run stopped when the session went idle on 2026-12-14 after 17 of 28 nuclides (log kept as
exact-maximum-ip-partial.log). The checkpointed rerun of Addendum 5 recomputed all 28 on 2026-12-19
(container restarted twice; each restart resumed from the checkpoint), and the 15 rows printed in that
log agree with it. Witness: `ground-state-exact-maximum.witness.json`; rescoring:
`rescore_exact_maximum.py` -> `ground-state-exact-maximum-rescore.witness.json`.

- HiGHS proved the maximum for the 9 nuclides up to Z=43 N=57. From Z=47 N=63 up it hit its 300 s
  limit; those values are lower bounds, with a floating dual gap of 17 to 137 MeV.
- Correction to the partial note: it said only Z=22 N=28 was proved optimal. That was the count of
  nuclides where the Addendum-3 swap search already found the maximum (1 of 28). The integer program
  itself proved 9.
- The swap search is not the maximum. Where the program finished, it is below the maximum by 0 to
  10.4 MeV (0 at Z=17 and Z=22). Under the time limit the program's incumbent beats the swap search by
  up to 21.2 MeV, but in 5 heavy nuclides it is below it (by up to 7.6 MeV), so the best known value is
  max(swap, program).

| Z | N | production S | swap S | best known S | dual bound | proved |
|---|---|---|---|---|---|---|
| 8 | 12 | 146.97 | 151.72 | 154.92 | 154.92 | yes |
| 13 | 17 | 251.91 | 253.27 | 257.23 | 257.23 | yes |
| 17 | 23 | 346.62 | 350.65 | 350.65 | 350.66 | yes |
| 22 | 28 | 449.96 | 455.45 | 455.45 | 455.45 | yes |
| 26 | 34 | 547.32 | 561.66 | 572.07 | 572.11 | yes |
| 30 | 40 | 673.73 | 676.15 | 677.60 | 677.64 | yes |
| 34 | 46 | 759.40 | 764.47 | 768.48 | 768.53 | yes |
| 39 | 51 | 891.11 | 893.13 | 900.39 | 900.44 | yes |
| 43 | 57 | 986.13 | 990.16 | 998.77 | 998.83 | yes |
| 47 | 63 | 1102.70 | 1108.72 | 1109.59 | 1126.28 | no |
| 50 | 70 | 1202.12 | 1212.33 | 1230.37 | 1247.65 | no |
| 54 | 76 | 1322.50 | 1330.34 | 1331.57 | 1371.98 | no |
| 58 | 82 | 1412.76 | 1420.37 | 1428.41 | 1460.90 | no |
| 62 | 88 | 1516.83 | 1537.04 | 1552.42 | 1584.86 | no |
| 67 | 93 | 1642.88 | 1662.65 | 1683.84 | 1718.63 | no |
| 71 | 99 | 1775.87 | 1789.53 | 1789.53 | 1847.54 | no |
| 75 | 105 | 1888.15 | 1890.08 | 1898.42 | 1957.75 | no |
| 78 | 112 | 1975.32 | 1982.67 | 1996.05 | 2061.23 | no |
| 81 | 119 | 2078.50 | 2093.27 | 2097.36 | 2160.88 | no |
| 84 | 126 | 2163.52 | 2189.55 | 2200.71 | 2269.11 | no |
| 87 | 133 | 2264.43 | 2302.73 | 2318.26 | 2394.72 | no |
| 90 | 140 | 2390.93 | 2412.19 | 2421.32 | 2513.95 | no |
| 95 | 145 | 2519.97 | 2538.67 | 2543.16 | 2641.61 | no |
| 99 | 151 | 2640.93 | 2655.83 | 2655.83 | 2769.42 | no |
| 103 | 157 | 2752.48 | 2760.57 | 2762.49 | 2885.15 | no |
| 107 | 163 | 2864.12 | 2865.43 | 2865.43 | 2984.81 | no |
| 110 | 170 | 2950.23 | 2961.18 | 2963.45 | 3095.76 | no |
| 114 | 176 | 3089.11 | 3099.11 | 3099.11 | 3235.85 | no |

Mean |B - AME| / AME with shell term (same formula as Addendum 3; signed mean in brackets):

| band | n | proved | production | swap (Addendum 3) | best known |
|---|---|---|---|---|---|
| A 17-56 | 4 | 4 | 9.67 % (-9.67 %) | 8.10 % (-8.10 %) | 7.14 % (-7.14 %) |
| A 57-150 | 10 | 5 | 7.47 % (-7.47 %) | 6.54 % (-6.54 %) | 5.68 % (-5.68 %) |
| A 151-300 | 14 | 0 | 2.26 % (-1.61 %) | 1.81 % (-0.71 %) | 1.59 % (-0.29 %) |

- Every band moves closer to AME again, and in every band the readout still sits below AME on average.
  So the ground-state readout reduces the error but does not close it.
- The light band (A <= 16) is unchanged: it was exact by enumeration in Addendum 3.
- Above Z=43 the values are lower bounds and may still rise. Since the readout is below AME on average,
  a higher true maximum would most likely lower the error further, but the shell term is not monotone,
  so this is not a bound.
- Scope unchanged: wiring a theorem-backed readout (Lean `sup'_powersetCard_compl_symm`) needs the
  proved maximum, which the program gives only up to Z=43 in 300 s.

## Addendum 6 result (boundary share vs shortfall): NOT SUPPORTED

Script `boundary_share_probe.py`, witness `boundary-share.witness.json`. Both arms fail conditions (i)
and (ii) of the preregistered test. Condition (iii) passes, but only against the total control, because
S_bulk = 0 for Z=8 N=12, which leaves CV(k_bulk) undefined. That case was not foreseen in the
preregistration and is reported as undefined, not counted as a pass for the bulk.

| arm | dB <= 0 | CV(k_surf) | CV(k_total) | CV(dB/A^(2/3)) | Pearson(sigma, error) |
|---|---|---|---|---|---|
| P (production) | 5 of 28 | 0.80 | 0.85 | 0.77 | -0.89 |
| G (swap ground state) | 7 of 28 | 0.96 | 0.98 | 0.97 | -0.86 |

- The surface share sigma runs from 1.00 (A=20) down to 0.65 (A=290), so it falls with A. The strong
  sigma-error correlation therefore only restates that the error falls with A. It is not evidence for
  the surface reading.
- The missing energy does not have a surface shape. In arm G, dB rises from 7 MeV (A=20) to a band of
  about 30 to 67 MeV for A = 40 to 200, crosses zero near A = 230, and reaches -62 MeV at A = 290 (too much
  binding). With the integer-program values (Addendum 4), the heavy readout rises by up to 21 MeV more, so
  that overshoot only grows.
- Reading (not tested here): two pieces are mixed. A roughly A-independent shortfall of about 50 MeV in
  the middle, and a heavy-side overshoot that grows with A and Z. The heavy trend is in the direction a
  Coulomb or shell term that is too weak at large Z would give. Scope (a): this rejects the one surface
  definition of Addendum 6 and does not exclude boundary effects defined another way.

## Addendum 7 result (heavy overshoot vs Coulomb shape): NOT SUPPORTED (undecided, not excluded)

Script `coulomb_shape_probe.py`, witness `coulomb-shape.witness.json`, 14 nuclides with A 151 to 300.

| arm | r(dB, E_C) | r(dB, A) | r(dB, A^(2/3)) | r(dB, shell) | slope dB on E_C |
|---|---|---|---|---|---|
| G (swap ground state) | -0.949 | -0.953 | -0.950 | -0.08 | -0.18 |
| IP (best known) | -0.927 | -0.937 | -0.934 | -0.12 | -0.16 |

- The missing energy falls steadily with A, so it does correlate strongly with the Coulomb term
  (condition 1 passes). But on this sample E_C, A and A^(2/3) all rise together, and dB correlates with
  each of them equally well (A slightly better). So the test cannot say that the trend is Coulomb-shaped
  rather than just "grows with A". It fails on that discrimination, not on the correlation.
- The model's shell term does not track dB at all (|r| <= 0.12), so the heavy overshoot does not come
  from the shell term.
- Diagnostic only (not wired, not a fit to use): if the whole trend were Coulomb, the model's E_C would
  have to be about 16 to 18 % larger across this band.
- Separating a Coulomb shape from a volume-like one needs nuclides at fixed A with different Z (the
  isobar direction), which this sample does not have. That would be the next test if wanted.

## Addendum 8 result (isobar test): G arm COULOMB SUPPORTED, P arm UNDECIDED, but the size does not fit

Script `isobar_coulomb_probe.py`, witness `isobar-coulomb.witness.json`. 79 nuclides in 7 isobars
(A 160 to 280, 6 to 17 members each).

| arm | verdict | mean kappa | CV(kappa) | kappa range | asymmetry coefficient range |
|---|---|---|---|---|---|
| P (production) | UNDECIDED (CV 0.53 > 0.5) | -1.16 | 0.53 | -2.40 to -0.67 | -55 to -14 MeV |
| G (swap ground state) | COULOMB SUPPORTED | -0.79 | 0.20 | -1.11 to -0.60 | -23 to -16 MeV |

- At fixed A, the missing energy falls as E_C rises in every isobar, so the model over-binds the
  proton-rich side of each isobar. By the preregistered rule the G arm passes.
- The size contradicts a plain Coulomb deficit. Within isobars the E_C coefficient is about -0.8, so the
  model's Coulomb energy would have to be about 80 % larger. Along the valley (Addendum 7) it was 16 to 18 %.
  A single Coulomb scale cannot give both, so the pass most likely picks up a Z-dependence of the strong
  part that the E_C regressor absorbs, not Coulomb itself. Read the pass as "the error depends on Z at
  fixed A, in the proton-rich direction", not as "the Coulomb term is too weak".
- The asymmetry regressor is large and stable in the G arm: about -16 to -23 MeV times (N - Z)^2/A. So the
  model over-binds asymmetric nuclei by roughly the whole classical symmetry energy (SEMF a_A is about
  23 MeV). This is diagnostic, not part of the verdict. It agrees with the earlier finding that the
  beta-decay log-coordinate error was mostly missing symmetry energy.

## Addendum 9 result: the corpus kinetic Pauli term supplies about 60 % of the missing asymmetry

Probe `pauli_ladder_readout_probe.py`, witness `pauli-ladder-readout.witness.json`. The term is the corpus
`ladder_shift` (pauli_ladder_conditional.py), eps_F = 35.0231 MeV, a_kin = eps_F/3 = 11.6744 MeV; nothing
chosen or fitted.

Isobar asymmetry coefficient of dB = B_AME - B (mean over the 7 isobars A = 160 to 280, MeV x (N-Z)^2/A):

| arm | before | after | shift | P1 (shift = 11.7 +/- 2) | verdict |
|---|---|---|---|---|---|
| G (swap ground state) | -19.84 | **-8.14** | +11.70 | pass | PARTLY CLOSES |
| P (production placement) | -26.29 | -14.59 | +11.70 | pass | PARTLY CLOSES |

G arm after, per isobar: -6.2, -11.4, -4.2, -9.6, -9.4, -10.5, -5.8 (all still negative). The E_C
coefficient kappa does not move (-0.787 -> -0.785), so the Coulomb-shaped part of the Addendum-8 signal
is separate from the asymmetry.

Band errors on the 28 nuclides (IP-best placement), mean |B - AME|/AME, signed in brackets:

| band | before | after |
|---|---|---|
| 17-56 (4) | 7.14 % (-7.14) | 10.82 % (-10.82) |
| 57-150 (10) | 5.68 % (-5.68) | 8.91 % (-8.91) |
| 151+ (14) | 1.59 % (-0.29) | 6.28 % (-6.28) |

Reading. The corpus kinetic term enters exactly as stated (P1) and removes about 11.7 of the roughly
20 MeV missing asymmetry; about 8 MeV remains, which is the size the corpus assigns to its other half,
labelled Reading (virial), not added here. But every band now under-binds: before the term, the strong
readout's missing asymmetry was hiding a level shortfall. So the strong part is short twice over: a
remaining asymmetry of about -8 MeV x (N-Z)^2/A, and a volume-level shortfall of about 6 % at A > 150
(about 9 % mid, 11 % light) once the kinetic term is in. Scope (a): one corpus term on one readout.

## Addendum 10 result: the cells already carry about the Wigner Lane term; the remaining 8 MeV is something else

Probe `virial_half_probe.py`, witness `virial-half.witness.json`. S_G recomputed for the 79 nuclides; B_G
reproduces Addendum 8 to 5.1e-9 MeV.

| quantity | MeV |
|---|---|
| a_vol (global OLS of S_G, isobars 160-280) | 12.975 |
| c_cells, the cells' own isovector stiffness (global) | 10.479 (per isobar 8.8 to 11.8) |
| residual after the kinetic term (Addendum 9) | 8.143 |
| c_need = c_cells + residual | 18.621 |
| c_pot = (a_vol + (9/5) a_kin)/3, corpus arm L1 | 11.329 |
| c_pot - c_need | **-7.29** |

**Preregistered verdict: TOO SOFT.** The Wigner contact-exchange Lane term is 7.3 MeV short of the total
potential stiffness this readout needs.

Observation, not preregistered: c_cells = 10.48 against c_pot = 11.33, 0.85 MeV apart. The cell budget's
own pn-versus-like weighting already supplies about the Wigner Lane term. So the virial half is, in effect,
already in the readout, and the remaining 8.1 MeV x (N-Z)^2/A is a third piece. Its size matches the
effective-mass part of the Hugenholtz-Van Hove split (bulk_terms_site_geometry RESULTS.md section 16: about 6
MeV in fitted interactions, m*/m about 0.7). The corpus has no m* < m (section 17 proves the lattice k-mass is at
least m), so that piece stays open.

Caveat: on isobars 160-280 alone, A and A^(2/3) are nearly collinear, so a_vol (12.98) is poorly separated from
the surface term; c_pot moves by 1/3 MeV per MeV of a_vol. a_vol = 15.8 (the classical value) would give
c_pot = 12.27, and the verdict would not change.

Lean: `QOU/Nuclear/WignerContactLaneCoefficient.lean` (sorry-free, generic CommRing, no division) derives
the arm-L1 coefficient from the contact-force functional: the functional splits into a volume and a delta^2
part (`contactFunctional_split`), and 15 c = (2x+1)(5 a_vol + 3 eps_F) (`lane_coeff_of_volume'`). The
contact functional is the hypothesis (cited, Vautherin-Brink 1972), not derived from the strand cells.

## Addendum 11 result: pion-range Wigner exchange softens, it does not stiffen

Probe `yukawa_exchange_probe.py`, witness `yukawa-exchange.witness.json`. k_F = 1.2996 fm^-1 (corpus FCC
density); t0 fixed by E/A(0) = -a_vol = -12.975 MeV.

| arm | S_HF (MeV) | m*/m | HVH mass term (MeV) |
|---|---|---|---|
| contact limit (check; must equal L1 = 23.003) | 23.004 | 1 | 0 |
| **a = lambda-bar_pi (primary)** | **12.76** | 1.141 | -1.45 |
| a = lambda-bar_pi/2 (secondary) | 14.96 | 1.213 | -2.05 |
| a = lambda-bar_pi, a_vol = 15.8 (diagnostic) | 12.85 | 1.155 | -1.57 |

Needed: 30.296. **Verdict: NO GAIN.** The contact check reproduces L1 to 0.001 MeV. With the corpus pion range,
the exchange of an attractive Wigner force gives m* > m (momentum dependence falling with k), and its exchange
weakens at finite range, so the symmetry coefficient drops from 23.0 to 12.8 rather than rising to 30.3.
The direction is structural for this force shape: a central attractive Wigner force cannot make m* < m by
exchange. An m* < m needs a momentum dependence that rises with k (Majorana/space-exchange content, or a
repulsive short-range part), and the corpus has neither derived. Scope (a): one force shape, two ranges.

## Addendum 12 result: the stiffness sits in the mixed-only cells; the edges are a zero-range force with x0 = -0.32

Probe `cell_isovector_split_probe.py`, witness `cell-isovector-split.witness.json`. The first run stopped on a
reproduction limit tighter than the stored reference (deviation recorded in PREREGISTRATION.md before the
rerun); the rerun reproduces S_G to 4.8e-9 MeV.

| cells | volume a (MeV) | isovector c (MeV) | share of c |
|---|---|---|---|
| edges (pn b_un, like b_like) | 6.085 | 0.857 | 8 % |
| faces (mixed only) | 4.996 | 4.870 | 46 % |
| tetrahedra (exactly two protons) | 1.459 | 3.799 | 36 % |
| hinges (two mixed tetrahedra) | 0.434 | 0.953 | 9 % |
| sum | 12.975 | 10.479 | |

- **Edges follow a zero-range force (part 3 passes).** The braid-derived w_like/pn = 0.78810 implies
  x0_e = -0.3222. The zero-range prediction for c/a is (2 x0_e + 1)/3 = 0.1185; measured 0.1408, within 0.05.
- **Part 2: TOO SOFT.** The L1 Lane term at x0_e is 4.03 MeV against the 18.62 needed.
- **Reading.** Addendum 10's closeness of c_cells (10.48) to the x0 = 0 Wigner term (11.33) is a coincidence of
  totals. The edges are a two-body zero-range force with x0 = -0.32 and carry only 0.86 MeV of stiffness. 92 % of
  the cells' stiffness comes from the cells that bind only mixed proton-neutron sets: faces, tetrahedra with
  exactly two protons, and hinges. Those are many-body isovector terms with no two-body counterpart. Any closing
  of the remaining 8.1 MeV must come from them (or from new cells of the same kind), not from the pair force.
- **Diagnostic on a uniform rescale** (the colour-thread bond factor multiplies every cell weight through
  b_pair). A single factor s moves the level and the stiffness together. After the kinetic term, the level wants
  roughly s = 1.06 to 1.11 (heavy to light), and the stiffness wants s = 18.62/10.48 = 1.78. So a uniform bond-factor
  change cannot close both. Reported only; the colour thread decides the factor.

## Addendum 13 result (2026-12-19): corpus chiral-OPE tensor stiffness — PARTLY CLOSES

Probe `tensor_stiffness_readout_probe.py`, witness `tensor-stiffness-readout.witness.json`. B13 = B9 - a_T (N-Z)^2/A,
a_T^U = 2.933721743892 MeV (corpus, zero-fit, Lean `ChiralOpeFccTensorSymmetryStiffness`).

| arm | asym. coeff. B9 | asym. coeff. B13 | P1 shift | verdict |
|---|---|---|---|---|
| G (primary) | -8.143 | **-5.209** | +2.934 (pass) | PARTLY CLOSES |
| P | -14.590 | -11.657 | +2.934 (pass) | DOES NOT CLOSE |

kappa (Coulomb slope) unchanged, -0.785 (G). Band errors (rescore sample, all signed negative), B9 -> B13:
A 17-56 10.82 -> 11.68 %; A 57-150 8.91 -> 9.72 %; A 151+ 6.28 -> 7.78 %. The level gets worse because every
added term is a cost; the level shortfall is the overall-size gap, worked in the unbonded-contact thread.

Diagnostic, not scored: reading D (5.867 MeV) gives -2.275 on the G arm.

Reading of the result. Of the isovector stiffness the readout needs, the corpus now derives: the cells
(10.5 MeV, Addendum 10), the Pauli kinetic term (11.7 MeV, Addendum 9) and the OPE tensor term (2.9 MeV here).
About 5.2 MeV (N-Z)^2/A is still missing on the G arm.

Correction to the first version of this note, made the same hour: it called the choice between the two tensor
readings open. It is not. `bulk_coefficients_derived/RESULTS.md` §12 already shows reading D is not a pure
isovector term: at N = Z it adds +4.56 MeV per nucleon of like-pair repulsion (undoing the derived volume term)
and, because S_cross = 0, an equal linear |N-Z| term. §15 then uses reading U. So U is the corpus reading, and the
D diagnostic above should not be read as a way to close the gap. Scope (a). Nothing is wired.

## Result 2026-12-25: Addendum 7 rerun on the FCC site-sum Coulomb: NOT SUPPORTED (both arms)

Preregistration: PREREGISTRATION.md "Preregistration 2026-12-25, FCC site-sum Coulomb rerun of Addendum 7"
(commit d3edf827291, before the run). Script `coulomb_shape_fcc_probe.py`, witness `coulomb-shape-fcc.witness.json`;
the Addendum 7 script and witness are unchanged. Strong parts S as committed (G: S_gs; IP: max(S_swap, S_ip), HiGHS
300 s, not re-solved); B, the shell term and E_C recomputed with the current production code.
Reproduction (structural): R1 holds (E_C equals the mass table's FCC column for all 14), R2 holds (IP input equals
the committed rescore S_best for all 14). The run is valid.

| arm | r(dB, E_C) | r(dB, A) | r(dB, A^(2/3)) | r(dB, shell) | slope dB on E_C (diagnostic) | verdict |
|---|---|---|---|---|---|---|
| G (swap ground state) | +0.972 | +0.962 | +0.960 | +0.022 | +0.173 | NOT SUPPORTED |
| IP (best known) | +0.975 | +0.962 | +0.960 | +0.001 | +0.190 | NOT SUPPORTED |

- Failing conditions, both arms: r_C <= -0.9 (r_C is now positive), and |r_C| exceeds |r_A| and |r_A^(2/3)| by
  at least 0.02 (margins 0.010 to 0.015). The shell condition passes. Verdict per the preregistered rule: NOT SUPPORTED.
- What moved: with the FCC Coulomb (E_C 561 to 1365 MeV on this sample, against 404 to 965 before) the
  heavy side is no longer over-bound. dB = B_AME - B is now +189 to +350 MeV and rises with A, so the Addendum 7
  question (is the heavy over-binding a too-weak Coulomb?) no longer has an over-binding to explain. dB still tracks
  E_C, A and A^(2/3) about equally, so the sample still cannot separate a Coulomb shape from a plain rise with A.
  This matches the cost stated on the #12890 owner card: the strong part does not carry the extra Coulomb.
- The model's shell term still does not track dB (|r| <= 0.03). Scope (a): a correlation test of one shape on 14
  nuclides; nothing wired, nothing fitted. Correlations are mpmath values, not exact.
