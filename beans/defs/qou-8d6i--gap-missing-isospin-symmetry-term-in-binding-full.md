---
# qou-8d6i
$schema: bean/1.0.0
title: 'GAP: missing isospin symmetry term in binding, full status, tests and leads'
status: todo
type: task
priority: high
tags:
    - binding
    - symmetry-energy
created_at: 2026-12-06T19:24:56Z
updated_at: 2026-12-29T19:40:00Z
parent: qou-2tzh
targets:
    - 'prop:fold-level-ladder-scaling'
    - 'rem:fold-level-ladder-how-it-fits'
---

Single work item for the MISSING SYMMETRY (isospin / asymmetry) term in the binding model behind composite beta Q. Written 2026-12-06 by thread "Trace origin of each binding term". Scope (a) diagnostics throughout: nothing wired, nothing Derived, every score a Conditional comparison with a decoy null. Related beans: qou-r6r0 (pairing), qou-h1e0 (strong part short), qou-o16c (asymmetry about half), qou-jn4w (shell), qou-brng (saturated fraction), qou-cohd (swarm handoff). Issue litlfred/qou#12566, PR #12567. Full log: handoff/section-binding-term-origins.md (project files); this bean is its durable summary.

## 1. Where the error sits (PR 12563, issue 12562)
Beta Q is a parent-daughter binding difference; the 0.56 % binding error is amplified about 221x. Model error is the differential part (e_p - e_d median 0.56 % x B_d/Q 221); the common part is 5e-5 of squared error; corr(e_p,e_d) = 0.73; ln(B_d/B_p) needed to 0.0045 % for 1 % Q. About 75-77 % of variance is asymmetry shape, pairing and Coulomb about 6 points, 18 % per-nuclide scatter. Missing asymmetry coefficient about 14 MeV, pairing about -9.2/sqrt(A), constant about +3 MeV. Coordinate change (rho, ln rho, o) does not help (dQ/drho invariant to 7e-37).

## 2. Provenance of the symmetry term (answer to "where does it come from")
No braid relation produces (N-Z)^2/A. Four pieces carry isospin:
1. Production strong part (cells face/tet/hinge + edges): isospin only through which strands are p or n, giving cell-type weights. Model T_z^2 coefficient -0.13 vs AME -1.52; |T_z| cusp about 6x AME. Not a Casimir.
2. Flavour K = q^H is grouplike, rank 1: M_flav = M0 - Z delta, delta = 2 E0 ln q; exact zero second difference along an isobar (NucleusFlavourTerm.lean flavourMass_second_difference). Gives the beta step, never a parabola. Checked at higher weights: ln K linear in T_z exactly (d2 = 0).
3. Ledger gaps: G2 (block-dependent braid coefficient T(T+1) at level 3A, "evaluate the convention-D trace block by block", NOT DONE) and G3 (em rank 0-2, Coulomb Z(Z-1)/2). G2 is the candidate home of the term.
4. Conditional, not in production: Pauli ladder (PR 11262/12127; PauliLadderSymmetry.lean sorry-free), a_kin = eps_F/3 = 11.673 MeV on 4T^2/A. Level filling is derived; spacing at corpus density is a Reading. Discrepancy: 8.025 (PR 11877 text) vs 11.673 (committed witness): RESOLVED 2026-12-10 as a radius convention (see 3o). DOS mass factor 4.79/11.67 explains why the cochain Laplacian gives only part (PR 12379 volume-deficit audit).
Vertex/operator tables (VOA dictionary, six-operators, knot-operator basis, nuclear operator dictionary C1-C7): no symmetry-energy, isospin Casimir or T(T+1) row. Isospin is Tower-invisible (Schur-Weyl): it enters only through the block label lambda = (m,k), T = (m-k)/2, so the missing row is a G2 block-label weight.
Weights: ladder weight = single-particle spacing d, cost d(N-Z)^2/8. Two-coupling SU(4): V = w10 P(S=1,T=0) + w01 P(S=0,T=1); kappa = gW/32, mu = -gD/16, mu/kappa = -0.786, w10/w01 = 2.30 fixed by Markov weights; scale g not derived (N-14 gap 122x short). Gibbs weights p+- = q^+-1/[2] = (1+-o)/2, z_D = q p+ give the linear piece only.

## 3. Every test and its verdict (all scope a, float64 sanity probes in handoff/probes/, not witnesses)
| test | result | verdict |
|---|---|---|
| U_q(sl2) coproduct, [E,F] relation, Casimir spectrum n=2..5 | [E,F] error 9e-16; eigenvalues (q^(2T+1)+q^-(2T+1))/(q-1/q)^2, multiplicities, weights correct to 6e-14 | holds |
| Higher flavour weights (rank above 1) | ln K linear; q-Casimir parabolic only for (2T+1)h below about 1 (T below about 5 at q0), plain exponential, log linear beyond | does not supply a parabola |
| T^2 (ladder) on 125 AME odd-A chains, 4 bands, target (-25.8,-56.2,-71.2,-69.6) | dist 1.65; decoy 5th pct 1.64, median 3.14; fraction of decoys at least as bad 0.92 | best shape but a free scale does as well |
| T(T+1) | dist 1.86, 0.74 | marginally worse than T^2 |
| [T][T+1] real q0 | dist 18.3 (x3 at A57-150, x22 at A151-300), 0.10 | fails: exponential growth |
| phase-q sin(n theta)/sin(theta) | 3.96, sign flips, 0.33 | fails |
| saturating T^2/(1+T/Tc) | 3.0, 0.55 | fails (loses the rise) |
| ln-Casimir | 14.8, 0.14 | fails |
| Lattice surface fraction on FCC shell ordering | 1-F = 1.30 A^(-1/3) (derived by counting, 1.28-1.36); shape dist 1.17 vs decoy median 1.60; better than 76 % of decoys | right direction and form, not significant, size and light-A steepness not derived; best-fit k at range edge (10) |
| Associator | Drinfeld associator defect 0, change of associator is gauge conjugation, traces invariant (audit 2026-12-06-associator-defect-accuracy-error-test, not rerun) | not a candidate |
| Dirac sector (n12 grading, induced characters, l.s) | controls l.s and l^2 (ratio about right, 1.4x strong), no row on T(T+1) | not an isospin parabola |
| Kostant cubic Dirac, D^2 = Omega_g - Omega_h + const | not tested | untested lead for the quadratic term origin |
| Electrical-network bound on [T][T+1] growth | network scaling document not located; no bound found | not run |
| Flavour higher weights | see above | negative |
| Level/fold growth and spectrum dual (user question 19:03Z) | see section 3a | not significant |
Key conclusion: the real defect is the A-SHAPE. The target magnitude rises with A (-26 to -70) while every form tried is flat or falls; taming Casimir growth is not what is missing. An A-dependent coefficient is (surface/volume, a_A = a_V/(1+kA^(-1/3)), literature).

## 3a. Level-growth and spectrum-dual test (run 2026-12-06, probe handoff/probes/level_growth_dual_test.py, float64 sanity, not a witness)
Setup: fold closures 4,16,40,80,140 = 4*C(n+2,3); continuous level L(A) by interpolation; band median A 28/65/120/200 give L = 2.5/3.6/4.7/5.7. Target magnitude of missing curvature c2*A = 25.8/56.2/71.2/69.6 (audit, not recomputed), shape 0.37/0.81/1.02/1.0. Each candidate g(L) gets ONE best-fit scale; distance = sum |pred-target|/target. Decoy null: 2000 power laws L^p, p uniform in [-2,3], same best-scale fit: distance 5th/50th/95th pct 0.59/1.55/3.42, min 0.54.
| candidate | dist | fraction of decoys at least as bad |
|---|---|---|
| L (linear in level, i.e. A^(1/3)) | 0.66 | 0.89 |
| surface-per-level 1/(1+3/L) | 0.98 | 0.72 |
| L/(L+2) saturating | 1.10 | 0.67 |
| L^2 | 1.16 | 0.65 |
| dual degeneracy A/L^2 | 1.14 | 0.66 |
| L^3 (= A) | 1.90 | 0.35 |
| 1/L (dual size) | 2.86 | 0.19 |
Reading (scope a, Conditional comparison only): the best polynomial is linear in the level count, c2*A ~ 13.5 L, which is the right direction (rises, flattens) and matches the rise-with-A that every Casimir form missed (Milestone 5). But it sits at the decoy 5-th percentile only (0.66 vs 0.59 pct 5), p about 0.11, the scale 13.5 MeV is free and not derived, and four band medians cannot separate it from L^p decoys, so it is NOT evidence. The spectrum-dual readings (1/L, A/L^2, degeneracy dual) do no better than their non-dual partners, and the decreasing dual 1/L is worst. No dual-spectrum contribution is seen. Not done: per-chain fit (needs per-chain binding residuals, which this probe does not read), q-dimension (q-tetrahedral) version of level degeneracy, Hilbert-series dual with the bar involution on the real fold spectrum, and the compact fill F1 variant. Nothing wired.

## 4. q-dependence and special values
C(T) = 1/(2h^2) + T(T+1) + 1/4 + O((2T+1)^2 h^2/12), h = ln q. Weights, Casimir, [2T+1]_q, Gibbs p+-, z_D all explicit in q. Special q: q = 1 (pole 1/(2h^2), weights collapse, C[S_n]); q^2 = -1 ([2] = 0, Gibbs trace zero, non-semisimple, TL delta 0); q = e^(i pi/l) (truncation T below (l-2)/2, linkage 2T+1 with 2l-(2T+1) share a Casimir, blocks T and l-1-T pair up); real q > 1 semisimple, no collapse. Corpus points q0 = 1.1099785827513808, q* about 1.371, q = 1+sqrt2 (zero of Q_beta base) are all real > 1; nearest special point q = 1 at h = 0.104. Strand count: block lambda = (n-k,k), T = (n-2k)/2, multiplicity C(n,k) - C(n,k-1); heavy nuclei need T up to about 25, i.e. n at least 50 (A-doublet reading) or 150 (3A reading); which n governs is the G2 question. Collapse fixes the weight T_z, not T (G5 isospin-state).

## 5. Anomaly table (captured by model?)
Coulomb PARTLY (22-24 % short A>=17, qou-usft radius law); d-u / EM splitting PARTLY (linear only); CSB/CIB NN forces NOT captured (mixed-edge relabel C2 model b unscored, owner a vs b); rho-omega mixing NOT; Nolen-Schiffer PARTLY (Coulomb term, same-sign shortfall 0.76-0.78); bulk symmetry energy PARTLY (ladder Conditional); surface symmetry PARTLY (lattice 1.3 A^-1/3); Wigner/SU(4) PARTLY (class compiled, no instance); isospin 3-body NOT; np vs nn/pp pairing PARTLY (t1-interface-pairing Conditional, PR 11746).

## 6. Earlier findings from other threads (not redone here)
Asymmetry shortfall audit 2026-12-05 (c2*A residual +6 at A16-40 to -24..-39 at A>=41; tetrahedra carry about half of the A-shape loss); contact-budget base audit; Pauli ladder PR 11262 (curvature 8.30 of 19.26 missing; a_kin route leaves 0.28); PR 12127; PR 12379 (lattice DOS mass); heavy-asymmetry A-shape and volume-deficit audits 2026-12-06; PR 12144/12147/12046 as cited by the coordinator (not re-read in this thread, verify before use); q-deformation audit (q-numbers are rep dimensions); bar-symmetry screening rule PR 12417 (swaps move 0.5-3 %, above 10 % are bar-asymmetric framing factors, e.g. edge share +22.5 % = q^2 in z_D = q^2/[2]).

## 7. Literature
Held (PR 12541 light ingest): Lattimer-Prakash 2000 (astro-ph/0002232), Danielewicz-Lee 2009 (0807.3743), Bulgac-Shaginyan 1999 (nucl-th/9901100), Myers-Swiatecki 1967 (UCRL-17724) and 1979 neutron skin (LBL-9306), Weizsacker 1935, Drinfeld 1990 and 1991, Meinrenken cubic Dirac (infinite-dimensional), Shi 2023 notes (not Fetter-Walecka). Also held: CD-Bonn nucl-th/0006014, AV18 nucl-th/0103005, chiral EFT 0811.1338, 1105.2919, 1906.12122, 2007.15570, nucl-th/0507033. STILL MISSING: Bethe-Bacher 1936 Rev Mod Phys 8 82; Wigner 1937 Phys Rev 51 106; Nolen-Schiffer 1969 Ann Rev Nucl Sci 19 471; Kostant 1999 Duke Math J 100 447 (original cubic Dirac); Lusztig 1989 Contemp Math 82 59; Andersen-Polo-Wen 1991 Invent Math 104 1; Jimbo 1986 Lett Math Phys 11 247; Kassel GTM 155; Ring-Schuck or Fetter-Walecka. Journal fields from memory marked verify in the thread post.

## 8. Ranked leads and next steps (owner = this thread unless noted)
1. G2 block-by-block evaluation: convention-D Markov trace at level 3A, T(T+1) coefficient per Wedderburn block (derives the quadratic term; needs Lean character check of QOU/Nuclear/* vs tables). Owner: this thread plus Lean sibling.
2. A-dependent coefficient: q-tetrahedral surface fraction (q-dimensions of tet/hinge/edge cells instead of counts), compiled Lean class, then Conditional column; the a_kin 8.025 vs 11.673 discrepancy is resolved (3o, radius convention). Owner: this thread, check with the asymmetry-A-shape thread.
3. Level and fold growth: run (section 3a), linear-in-level best but not significant; remaining: per-chain fit, q-dimension version, F1 variant.
4. Kostant cubic Dirac as origin of T(T+1) via SU(4) over SU(2)_I x SU(2)_S Casimir difference; needs Kostant 1999.
5. Two-coupling SU(4) scale g (122x short at N-14): underived, owner call on instance.
6. Electrical-network ceiling: locate scaling document, test bound; low priority.
7. Owner decisions: CSB model (a) vs (b); lumped vs separate bookkeeping; wiring of R1 T(T+1) / R2 q-Casimir columns needs a compiled Lean class first (R3 G2 and R4 SU(4) not wireable: no number).
Not leads (negative, scope a): taming q-Casimir growth, phase-q, saturating forms, associator, flavour higher weights.

Rules in force: Conditional never Derived, no empirical inputs in formal proofs, never rebaseline, preregistration at computations/probes/symmetry_readings_conditional/PREREGISTRATION.md.

## 3b. What a "fold level" is in the code, and the level recursion test (2026-12-06, 19:35Z)
**Definition.** In computations/tetrahedral_3d_simplicial_binding.py, build_fcc_shell_ordering(max_a, layers) places FCC sites {x+y+z even} around the tetrahedral hole (1/2,1/2,1/2). With layers=True the grouping key is the taxicab layer d = |2x-1|+|2y-1|+|2z-1| = 3,5,7,... Layer n holds 2n(n+1) sites (4, 12, 24, 40, 60, 84), cumulative 4, 16, 40, 80, 140, 224 = 4*C(n+2,3). A "full level" is a completed taxicab layer. Within a partial layer, F1 fills nearest the hole first, then most contacts.
**Is it tracked now? No.** Production uses layers=False: radial (Euclidean) shells, closures 4, 16, 28, 44, 68, 80 (owner card 2026-12-04, because the shell term nuclear_shell_term.py already supplies shell structure and the layer fold double counted it). In both modes the layer key d2_4 is a local variable inside build_fcc_shell_ordering and is discarded; the function returns only an ordered list of (x,y,z). precompute_complex_for_a / strong_contact_budget_mev / evaluate see contacts and cells, never a level index. The belt/magic code (belt_magic_closure, belt_major_shell_cap) tracks the oscillator magic numbers 2,8,20,28,50,... separately and is a different counter.
**To track it:** return (point, layer, rank-within-layer) from build_fcc_shell_ordering (or a parallel list), and expose L(A) = n + (A - cum(n))/size(n+1) on the complex dict that complex_for_a returns. Cheap, no number changes.

## 3c. Level recursion: can the symmetry term accrue per level during folding?
Recursion (smoothed Pauli ladder over fold layers): fill protons and neutrons separately; layer n takes n(n+1) per species (half of 2n(n+1) sites); single-particle level energy eps(L) rises continuously through the layer (layer centre eps_n); E_species(k) = integral of eps over filled count; E_asym(A,T) = E(A/2+T)+E(A/2-T)-2E(A/2); c2*A = A*E_asym/T^2 (T = 1,2 mean). Probe: handoff/probes/level_recursion_test.py (float64 sanity, not a witness).
DERIVES (given the layers): the shape. With eps_n = hbar-omega * n and hbar-omega independent of A, c2*A rises as about L (A^(1/3)) with no exponent chosen; total layer capacities 2n(n+1) are the Lean-checkable fold counts. ASSUMES: (i) one nucleon per site, species split half and half (spin-paired); (ii) eps_n = n, i.e. the oscillator ladder (Reading, as in the corpus oscillator shell route PR 11277); (iii) hbar-omega is A-independent per layer; (iv) the scale.
Results (shape vs missing curvature 25.8/56.2/71.2/69.6, one free scale each, 2000-decoy power-law-in-L null: dist pct 5/50/95 = 0.61/1.36/3.16):
| variant | dist | fraction of decoys at least as bad | fitted scale |
|---|---|---|---|
| eps=n, hbar-omega fixed | 0.70 | 0.86 | 15.7 (needed hbar-omega per band 11.1/17.3/17.8/14.6 MeV) |
| eps=n^2 | 0.91 | 0.72 | 1.46 |
| eps=n, hbar-omega ~ A^(-1/6) | 0.97 | 0.69 | 33.9 |
| eps=sqrt(n) | 1.02 | 0.66 | 68.9 |
| eps=n, radius law hbar-omega ~ A^(-1/3) | 1.48 | 0.44 | 70.1 (shape flat) |
Reading (scope a, Conditional comparison only): the recursion reproduces the A^(1/3) rise from the construction; this is the same shape as the earlier linear-in-L fit, now with a mechanism. It is NOT significant (best 0.70 vs 5th pct 0.61; p about 0.14). Two things stand out: (1) the growth exists only if hbar-omega per layer is A-independent; the corpus radius law (hbar-omega ~ A^(-1/3), the Reading used for the ladder spacing) removes it and gives a flat shape, so the growth and the radius-law spacing are mutually exclusive; (2) the scale needed is an oscillator spacing of 11-18 MeV, fixed for all A, against the radius-law 41 A^(-1/3) = 13 (A=28) to 7 (A=200) MeV, i.e. right size only at the light end. Whether the layer ladder spacing is A-independent is the open Reading; the literature (held: Shi 2023 notes; Ring-Schuck missing) uses A^(-1/3). Not run: q-dimension weights on layers, the F1 partial-layer ordering inside the recursion, the production radial ordering (no layers), per-chain fit.
**Lean class outline (not compiled, nothing wired):** class FoldLevelPauliLadder (cap : N -> N) (eps : N -> R) : Prop with fields cap n = n(n+1) per species (derivable from the layer count 2n(n+1) by a tetrahedral-number lemma), eps strictly increasing, and hbar-omega layer-independent; theorem: asymmetry energy second difference = eps'(L) when counts lie inside layers (sorry-free finite sum). Conditional column hangs on instance eps_n = n; this is not wireable until the spacing Reading is settled (owner call).
**Production hook:** return layer index from build_fcc_shell_ordering; add level_for_a to complex_for_a; new Conditional column symmetry_level_recursion next to binding_pauli_ladder in computations/pauli_ladder_conditional.py, scored on the composite beta- Q set with the decoy null; ACCURACY.md row only after the Lean class compiles.

## 3d. What could supply the 11-18 MeV layer spacing? (2026-12-06, probe handoff/probes/spacing_candidates_test.py, float64 sanity, not a witness)
Question: the level recursion (3c) needs an A-independent per-layer spacing hbar-omega of 11-18 MeV (fitted band values 11.1/17.3/17.8/14.6, single-scale fit 15.7). Here every candidate is fed in as a FIXED spacing with NO free scale (prediction = hw * g(A), g = 2.33/3.25/4.00/4.76 per unit hw). Target 25.8/56.2/71.2/69.6. Decoy null: 4000 fixed hw log-uniform 0.1-100 MeV, distance pct 5/50/95 = 0.87/3.76/14.58, min 0.66. LOOK-ELSEWHERE WARNING: 16 candidates were tried, so the best of 16 beats the 95th percentile of a decoy about half the time; and the multiples (3 E0, 4 E0, m_pi/10, Delta-N/20) are post-hoc picks chosen near the answer, shown only as a selection-hazard control.
| candidate | value (MeV) | status | A-independent? | dist | frac decoys at least as bad |
|---|---|---|---|---|---|
| a_kin = eps_F/3, FCC Fermi gas (ladder witness; 8.025 in PR 11877 text) | 11.673 | Reading (Fermi gas at corpus density) | yes at fixed density | 0.93 | 0.94 |
| lattice DOS-mass band (PR 12379, audit asymmetry-volume-deficit) | 4.79 | derived count of the nearest-neighbour cochain Laplacian | yes | 2.69 | 0.76 |
| E0, order-zero scaled (qbeta_e0.order_zero_scaled, q0 proton pin) | 4.186 | corpus unit, Reading (U-1) | yes | 2.86 | 0.74 |
| E0 [3]_q, [3]_q = q^2+1+q^-2 | 12.74 | natural q-dimension multiple, no fit, but untested by the audits | yes | 0.83 | 0.96 |
| E0 [2]_q | 8.42 | same | yes | 1.70 | 0.87 |
| E0/(2h), h = q - 1/q (Casimir-type) | 10.01 | q-ring | yes | 1.27 | 0.91 |
| E0/h | 20.02 | q-ring | yes | 1.46 | 0.89 |
| E0/ln q; E0/(2h^2) (Casimir double-pole constant) | 40.1; 47.9 | q-ring | yes | 6.95; 9.07 | 0.13; 0.10 (too big) |
| 2 E0 ln q (flavour step delta) | 0.874 | derived in NucleusFlavourTerm | yes | 3.76 | 0.50 (too small by 10x+) |
| corpus radius-law hbar-omega at A = 40 (12.26 at A=16 to 5.08 at A=208) | 8.87 | Reading (radius law, qou-usft) | NO, falls as A^(-1/3) | 1.58 | 0.88 |
| textbook 41 A^(-1/3) at A = 65 | 10.2 | comparison only (empirical) | NO | 1.22 | 0.92 |
| Wigner SU(4) pair-scale splitting g(w10-w01) (N-14 gap) | 0.019 | derived shape, scale g underived (122x short) | yes | 3.99 | 0.18 |
| m_pi/10; Delta-N 293/20 | 13.96; 14.65 | post-hoc / empirical comparison only | yes | 0.72; 0.66 | 0.98; 1.00 |
Reading (scope a, Conditional comparison only, nothing wired): (1) No candidate that is both natural and derived reaches the decoy 5th percentile. The Fermi-gas a_kin = 11.67 sits in the right range (0.93, better than 94 % of decoys), but it is a Reading and is not the same object as a layer spacing: in the Fermi-gas picture A*d is constant (about 64 MeV), whereas the recursion needs a fixed per-layer spacing, i.e. A*d rising as A^(1/3). So a_kin falls in range by coincidence of units, not by identity. (2) The lattice DOS band 4.79 and the unit E0 = 4.19 are 2.5-3x too small; the flavour step 0.87 and the Wigner scale 0.019 are 13x and 600x too small. (3) The q-ring multiples E0 [3]_q = 12.74 and E0 [2]_q, E0/(2h) land in or near the window; E0 [3]_q is the closest natural one (0.83, p about 0.04 before the look-elsewhere correction, about 0.5 after). It is a Reading with no derivation of why the layer spacing is E0 times a q-dimension; it needs a row in the operator dictionary. (4) The corpus radius law does not provide an A-independent spacing (it falls as A^(-1/3)), and its value (12.3 to 5.1) is below the needed band except at the lightest end. (5) Danielewicz-Lee 2009 and Lattimer-Prakash 2000 (held in PR 12541, not re-read here): symmetry energy S_v about 30 MeV and slope L about 50-100 are empirical comparison numbers; they cannot enter a derivation, and they do not give a layer spacing. What would settle the question: a derivation of the per-layer spacing from the cochain Laplacian with the next-neighbour hopping that the DOS audit says is missing; until then every value in 11-18 MeV is either a Reading or a selection.

## 3e. Quantum-pressure route: does the Fermi gas fix the spacing conflict? (2026-12-06, probe handoff/probes/quantum_pressure_surface_test.py, float64 sanity, not a witness)
Read first: docs/audits/2026-12-04-quantum-pressure-stability.md (PR 11303), 2026-12-03-quantum-pressure-network-and-nuclear-beta.md, 2026-12-06-asymmetry-volume-deficit-is-dos-mass.md; literature held: Dalfovo et al RMP 71 (1999) via the audit, Danielewicz-Lee 2009 and Lattimer-Prakash 2000 (PR 12541, not re-read; their S_s/S_v about 2-2.5 is comparison only).
Two different things are called quantum pressure; keep them apart (PR 11303 does): (1) Fermi DEGENERACY pressure, bulk, a_kin = eps_F/3 = hbar^2 k_F^2/(6 m*), moves results (S5, the only unstable piece); (2) Bohm/Madelung GRADIENT pressure, a Weizsaecker surface term, which in the bulk drops out (Thomas-Fermi) and whose only q-dependent part is a uniform shift -q*hbar_q^2 = -0.0109 at q0 that cancels in differences, so q-deformation of the gradient term cannot supply any isospin scale (checked here, 1 % of hbar^2/2m units).
**Resolution of the "fixed spacing vs falls with A" conflict (algebra, no data).** Level spacing at the Fermi surface d = hbar*omega / (layer degeneracy n(n+1) per species), A ~ (2/3) n^3 per layer-closing, so A*d ~ hbar*omega * A^(1/3) at fixed hbar*omega. A saturating Fermi gas has A*d = const (a_kin independent of A), which is the same recursion with hbar*omega ~ A^(-1/3) (the corpus radius law). So the two pictures are the SAME ladder with different hbar*omega(A): Fermi gas = radius law = flat c2*A (recursion with radius law: shape flat, scale 70, i.e. a_kin = 17.5, not 11.67, dist 1.48); the A^(1/3) rise needs hbar*omega fixed, i.e. a density that grows with A (no saturation), which the corpus radius law and the gas itself exclude. So the Fermi gas does NOT supply a rising coefficient; it supplies the flat bulk a_kin.
**Surface (gradient) part, no free scale** (a_A = a_V/(1+k A^(-1/3)), c2*A = -4 a_A; target 25.8/56.2/71.2/69.6 at A = 28/65/120/200). Decoy null: k log-uniform 0.1-10 at a_V = 11.673: pct 5/50/95 = 1.57/1.62/2.69; a_V and k both random: 1.37/2.86/3.82.
| reading | pred | dist | frac decoys at least as bad (k only / a_V,k) |
|---|---|---|---|
| a_kin 11.673, no surface | 46.7 flat | 1.65 | 0.28 / 0.82 |
| a_kin 11.673, lattice k = 1.30 (derived count) | 32.7-38.2 | 1.57 | 0.88 / 0.87 |
| a_kin 11.673, k = 2.0 (literature size, comparison) | 28.2-34.8 | 1.57 | 0.92 / 0.87 |
| a_kin 11.673, k = 2.5 | 25.6-32.7 | 1.59 | 0.71 / 0.85 |
| DOS band 4.79, k = 1.30 | 13-16 | 2.78 | 0.03 / 0.52 |
| a_kin 8.025 (PR 11877 text), k = 1.30 | 22.5-26.3 | 1.96 | 0.21 / 0.70 |
| a_V 17.5, k = 1.30 (heavy end needs 17.5) | 49-57 | 1.36 | 1.00 / 0.95 |
| best two-parameter fit (diagnostic only) | | 0.90 | a_V 40, k 7.6 (not physical, not a candidate) |
Reading (scope a, Conditional comparison only, nothing wired): the quantum-pressure route gives the right two ingredients, a bulk Fermi coefficient and a surface correction of the right form, but with natural values it reaches only the decoy median: the surface form rises too slowly (about 1.2x from A = 28 to 200) against the target's 2.7x, and the heavy end needs a_V about 17.5 against 11.67 (the Fermi value carries the effective-mass factor m/m*: 11.67 corresponds to m* = m, the lattice has m*_DOS 2.4 m). The light-A steepness (25.8 at A=28) is not produced by any smooth bulk+surface form; it is the light-band distortion already flagged (the base over-captures there and the shell term is excluded). q-deformation adds nothing (gradient term shift 1 %). What is new: the Fermi gas and the fold-level recursion are one ladder (hbar*omega ~ A^(-1/3)), which closes the question of why they looked different; the A^(1/3) growth is the non-saturating limit and should not be wired.
Lean: nothing real-valued is needed for the identity A*d = hbar*omega*(A/(n(n+1))) over naturals (layer counts, tetrahedral numbers); the spacing and a_kin stay Readings. No class compiled; nothing wired.

## 3f. Quantum pressure as a per-fold discrete step (user 19:37Z; probe handoff/probes/fold_quantum_pressure_test.py, float64 sanity, not a witness)
Definition used: on the contact graph of the folded sites with amplitude a = sqrt(density) = 1 on occupied sites and 0 off them, the discrete quantum pressure is Q_i = -(Delta a)_i / a_i, and the Fisher / Tellegen identity (docs/audits/2026-12-03-quantum-pressure-network-and-nuclear-beta.md) gives sum_i a_i^2 Q_i = sum over edges kappa (a_i - a_j)^2 = the CUT (occupied-to-vacant FCC contacts). Per fold step: placing site k with n_k contacts to earlier sites changes the cut by 12 - 2 n_k (production radial ordering: 12, 10, 8, 6, 8, 6, 6, 4, 6, 4, 6, 4 for folds 1-12). Checked: summed over folds the cut equals 12A - 2*E_contacts exactly (144, 248, 376, 558 at A = 28, 65, 120, 200). So the per-fold quantum pressure, summed, IS the contact budget the production strong part already counts (a bond energy per contact times E_contacts); it supplies no new term. Mean contacts per site c(A) = 6.86, 8.18, 8.87, 9.21.
Species-resolved (protons and neutrons as separate amplitudes): the cut summed over species has expected T^2 coefficient -2 c(A)/A * T^2 per unit weight, NEGATIVE: asymmetry reduces the unlike-neighbour cut in a well-mixed fold, so a gradient (Bohm) kinetic term of this form would have the wrong sign for a symmetry cost. (My 30-sample Monte Carlo of the coefficient was too noisy at A >= 64 to confirm the formula; only the sign at A = 28 and the exact identity above were checked.) The effective rise of c(A) is 1.34x from A = 28 to 200 against the target's 2.7x.
q-ILP moderation: the ILP weight q^-2 = p-/p+ = 0.8117 used as the like-edge to unlike-edge weight ratio (the corpus already carries like/pn = 0.788, 3 % from q^-2, inside the bar-symmetric screening band of PR 12417) gives c2*A = b (1 - r) c = 3.0, 3.2, 3.1, 3.0 MeV at A = 28, 65, 120, 200 (b = 2.3, 2.1, 1.9, 1.7 MeV per contact from AME binding per contact, comparison only) against 25.8, 56.2, 71.2, 69.6 needed: 9x short at A = 28 and 23x short at heavy A. The uniform q shift -q*hbar_q^2 cancels in differences (PR 11303), so q-deformation of the quantum pressure adds no isospin term.
Verdict (scope a): the quantum pressure on each fold is real but it is the contact count, already in production; its species-resolved piece has the wrong sign and a q^-2 edge ratio gives only 3 MeV of the 55-70 MeV missing. It is NOT the missing piece; it does moderate the ILP only through the like/unlike ratio, which is already 0.788.

## 3g. Lean and exposition (PR 12567, f08d16d42)
FoldLevelLadder.lean proves the structural pieces sorry-free over generic rings: closure counts, second-difference identities, flavour log-linearity, q-Casimir bar/linkage, closure*spacing law. Fermi-gas / uniform-spacing readings are named classes without instance. Exposition: prop:fold-level-ladder-scaling, rem:fold-level-ladder-how-it-fits. Nothing here closes the missing symmetry term; it pins down what is proved vs assumed.

## 3h. Spacing vs radius law (handed to the sibling thread)
See section file Milestone 15 and computations/probes/spacing_vs_radius_law/. Radius row sits mid-null; fixed omega at matched scale is worse; freeing the scale makes shape irrelevant (47.5 vs 48.0 % median Q) and the 0.5-0.7x scale carries the gain. omega=E0[3]_q is better (53 %) but a selection hazard. Nothing wired.

## 3i. Strategy file Steps 1-3, term table, Lean identities
See section file Milestone 16 and docs/audits/2026-12-06-binding-term-origins.md. D0: one-sided missing c2A 56.6/63.7/70.6/69.6 (vs 25.8/56.2/71.2/69.6): cusp leakage explains the low light bands. Coordination ladder column Conditional, decoy-matched, not evidence for the reading. Lean: SymmetryContentIdentities.lean.

### 3j. Round 4 strategy execution (2026-12-06, Conditional)
a_kin 8.0224 (sphere r0 = lambda_pi) vs 11.6732 (FCC r0 = 0.829 lambda_pi), exact ratio c^2 = 0.68725 (not 11/16): density choice; Coulomb uses the sphere radius, ladder the FCC one (flag). P1 L_rob: no candidate passes the gate on 120 one-sided chains; Y1 has 17 negative chains. Single factor per term: tet f=1.375 and Coulomb f=0.85 only ones beating within-A shuffled decoy; dB median still 3.8-4.0 MeV. D0-b b0 slope vs A +0.43; D0-c ee/oo means within ~10 % of odd-A profile. Lean ExtensivePairWeight added. See docs/audits/2026-12-06-binding-term-origins.md Round 4.

### 3k (2026-12-06 late): merge blockers for PR 12567
Lean files restated division-free (strangler clean, no rebaseline); probes fixed for nonexact-compute and mpf json. Remaining precision-gate reds belong to other threads' probes. U(1) thread told no binding row carries a one-sided (1+o)^-2.

### 3l (2026-12-07): G2 status correction and the sector-share test (owner card "A: test sector-share term")
G2 is NOT open as stated in §2 item 3 and §8 lead 1: it was executed 2026-11-27/12-05 (IsospinCasimirTwist.lean, coefficient 2; IsospinTwistWrithe.lean, coefficient = writhe/N(N-1), zero on gamma-gamma words, chain ~1000x short; block multiplicity -2T^2/N; chirality follow-up §2, no slope left after the Pauli ladder). What stays open is G5 (nucleus word contains the twist?) and the trace-to-energy scale.
Sector-share test (preregistered 989329518; docs/audits/2026-12-07-sector-share-symmetry-term.md; probe computations/probes/sector_share_symmetry/): Markov-share normalisation of the K-weighted sector trace keeps ln C(n,k), which is exactly the classical (N-Z)^2/A step with a_eff = alpha/2 = 1.872 MeV (nucleon labels) or alpha/6 (quark strands). Per-state normalisation (ruling 2026-12-05) removes it. At fixed alpha it removes 32 % of r0 SSE and beats all within-A shuffles, but is 0.954-correlated with the Pauli ladder (which alone removes 64 %) and worsens r1: same counting, double count. No change to the per-state ruling proposed. Open quantity remains one scale: ladder spacing / density (8.02 sphere vs 11.67 FCC, §3j). Branch claude/sector-share-symmetry-2026-12-07 (no PR yet; owner asked first).

### 3m (2026-12-07): ladder scale by corpus density (preregistered 548e9e635; audit 2026-12-07-sector-share-symmetry-term.md §7; PR 12599)
Fixed-density ladder on r0 (1009 beta- rows, 2000 log-uniform decoys): K2 sphere r0 = lambda_pi (8.0224) SSE 11633, 99.75 % decoys worse; K3 Coulomb cell q0^2 lambda_pi (5.285) 77.9 %; K4 FCC band (4.791) 74.1 %; K1 FCC continuum ruled (11.673) 71.6 %, worst. Diagnostic optimum 8.078 (odd A 7.844). NOT blind (post-hoc 8.025 seen first). Three densities in use (Coulomb q0^2 lambda_pi, ladder FCC, data lambda_pi): one shared derived density is the open step. Owner card pending on the ruled density.

### 3n (2026-12-07): density reconciliation, Law H local density (owner card 00:50Z "A: record + derive shared density"; owner 01:04Z "Work fcc" / "With both. Reconciliation")
Preregistered 039717745; audit 2026-12-07-sector-share-symmetry-term.md §8; PR 12599 head 1041e64cf7eb. One FCC core density (c_fcc lambda_pi A^(1/3)) folded with the Law H Gaussian sigma = 0.58787 lambda_pi (from c_eq(3) = q0^2). Coulomb sees point charges on FCC sites (PR 12624: 36 mirror pairs, 1.8 % median); the ladder's kinetic term in local density gets g(A) = 0.70 (A=28) to 0.84 (A=200), mean a_eff 9.27 MeV, SSE 13880 vs ruled FCC 20537 vs lambda_pi optimum 11633: 75 % of the gap, no parameter. Remainder: g rises with A, data want flat 8.0. Band mass (x 1/2.4366) would undershoot (mean ~3.8 MeV, analytic, not run). Scope split agreed: Coulomb thread owns Coulomb; "Resolve the three-radii units issue" owns the shared convention object and all-rows scorecard; this bean owns the ladder scale.

### 3o (2026-12-10): a_kin 8.025 vs 11.673 RESOLVED, radius convention (owner card "Yes, mark resolved (Recommended)"; PR 13387; audit docs/audits/2026-12-10-second-cumulant-double-row.md §3)
Both are a_kin = eps_F/3 with eps_F = (9 pi/8)^(2/3) (hbar c)^2/(2 m_N r0^2) (computations/pauli_ladder_conditional.py). 11.6732 MeV at r0_FCC = (3/(4 pi sqrt2))^(1/3) (3/2) lambda_pi (owner tap 2026-12-04, committed witness); 8.0224 MeV at r0 = lambda_pi (K2 sphere, qou-10v9; PR 11877 text says 8.025). Exact ratio (lambda_pi/r0_FCC)^2 = (32 sqrt2 pi/81)^(2/3) = 1.45508, q-independent, no (ln q0)^2 content. Not a missing term; the corpus value is 11.673 at the FCC network density. The Sklyanin double-row second-cumulant route was checked and dropped (no t(z), no fixed K, no z-q link in the corpus).

### 3x (2026-12-11 20:06Z): light-branch kinetic term folded into this ruling (owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMVmaxRZnZ61JE1cfXjvzGqf, "Fold into the density ruling")
Light (ikedaAlphaPolyhedra) branch of the production binding arm adds −a_kin_k2(N−Z)²/A with a_kin_k2 = ε_F/3 at sphere
density (8.02 MeV), no surface factor, on top of a bond polynomial that already weights like bonds at w_like/pn = 0.788.
Isospin curvature: A=10 11.09 (bond) + 8.02 = 19.11; A=14 16.50 + 8.02 = 24.52 MeV vs Danielewicz–Lee 2014 a_a ≈ 10 MeV
near A ≈ 10. Drives the ¹⁴C Q_β miss (+1503%; ΔB +1.725 vs −0.626 MeV). Bulk branch uses 2a_kin_fcc/(1+κ_ss A^(−1/3)).
The density/kinetic-scale ruling here must also say: surface factor in the light branch, or no explicit kinetic term where
the bond polynomial splits pn/like, or keep. Details: qou-sq2r; branch claude/qbeta-six-benchmarks-production-2026-12-11.



## 2026-12-15 — re-checked against the V(2)³ bond ruling (milestone drain qou-sfms, batch A, theme card 'bond' option A)
Still open. V(2)³'s isospin split is order h³ (at most 0.0281 MeV with E₀ on the whole interval), so it cannot supply the missing symmetry-energy layer; the production-arm question in this bean stands.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter, read on spin); PR https://github.com/litlfred/qou/pull/14511 (isospin gap is order h³: (16/9)h³ ≤ Δw ≤ 4h³ on (1, 111/100], leading term ε³ times the q = 1 exchange expectation of s₂₃). Status unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — bond theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
RE-SCOPED, stays open: the missing symmetry term is letter-independent. The binding error stands (median 0.556% with production's j-parity split), and V(2)³'s own isospin gap is order h³, far too small to supply (N−Z)²/A. Still the single tracker for the symmetry term.
Context: owner ruling 2026-12-14 (V(2)³ is the bond letter); PR https://github.com/litlfred/qou/pull/14511 (V(2)³ isospin gap is order h³); bond-switch check, draft PR https://github.com/litlfred/qou/pull/14588 (production already uses V(2)³; the spin reading made binding worse, median 0.556% → 3.37%, so production keeps its j-parity split; this corrects the 'read on spin' wording of the earlier note). Session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua


## 2026-12-19 — cup-cap Q readout: corpus isospin terms on ⁶He → ⁶Li (PR https://github.com/litlfred/qou/pull/16029, issue #16028)
Preregistered test, scope (a). On the order-free cup-cap readout (PR 15997), Q(⁶He → ⁶Li) is −0.39 to −0.77 MeV vs 3.505. Added as they stand: continuous −a_kin(N−Z)²/A overshoots (+5.35 at sphere, +7.78 at FCC density); the wired Pauli ladder points the WRONG way (−7.78), because the odd-odd SU(4) label charges the T = 0 daughter ⁶Li a |N−Z| = 2 cost; ladder without label 0; like-pair bonus another −1.28. All cancel on ³H → ³He. Missing object: T = 0 pn pair binding. Same rule hits every T = 1 → odd-odd N = Z β⁻ decay (¹⁴C → ¹⁴N, §3x +1503 %); link untested. Thread "Finish Δm_np and β-decay readout PRs", session https://claude.ai/code/session_0151ZZJx171GJbSGxQdtUrzy

## 2026-12-19 — q-dimension surface fraction (lead 2), scope (a); PR https://github.com/litlfred/qou/pull/15928, head 258a41e5f6
Preregistered (1b491839f5). Lean `QOU/Nuclear/WeightedSurfaceFraction.lean` (sorry-free): a uniform weight cancels from a single-type fraction; weighted totals stay inside the per-type hull. Production FCC ordering, exact counts: contact distance 1.168, triangle 0.836, tetrahedron 0.916; q-dimension weightings 0.909–0.922, none below the decoy 5th percentile 0.889. W3 failed only at the scanned triangle corner, and the decoy family's own best is 0.865 (post hoc), so four bands cannot separate readings. Size and scale untouched. Audit docs/audits/2026-12-19-weighted-surface-fraction.md.
Status refresh: §8 is behind the corpus. G2 done (§3l), G5 done (computations/probes/g5_isospin_stabilizer/, 2026-12-04), Kostant done (audit 2026-12-07-kostant-killing-symmetry-shape.md, needs the ladder's ε_F again), ¹⁰Be/¹⁴C link done (PR 16029 amendment 2). Still open: the energy scale (one ε_F), the T = 0 pn pair term, the SU(4) scale g, the network ceiling. Stays open. Session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ

## 2026-12-19 — T = 0 pn pair term, double difference on odd-odd N = Z (scope a); PR https://github.com/litlfred/qou/pull/15928, head e5a6f3c188
Preregistered (3463b0224e). D = B(Z,Z) − B(Z−1,Z) − B(Z,Z−1) + B(Z−1,Z−1), Z = 5..29; Lean NpPairDoubleDifference.lean: like pairs and affine A-terms cancel. AME D falls 6.77 → 2.18 MeV (A 10 → 58; ⁶Li 6.40). Production D swings −15.8 to +24.1, all from the face/tet/hinge cells (the mixed-cell cusp at N = Z), so production has no stable pn pair term. Constant P0 = −U₁ ln μ₋ = 6.29 matches 0 of 13 gaps; post hoc it sits within 1 MeV of D_AME only at A = 6, 10, 14. Open: a derived A-falling pair term, and a base whose cell counts do not jump between neighbours. Audit docs/audits/2026-12-19-np-pair-double-difference.md. Stays open. Session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ

## 2026-12-19 18:30Z — odd-odd label joint score (owner card 18:11Z "Score both uses on one table"; PR https://github.com/litlfred/qou/pull/16029, probe computations/probes/odd_odd_label_joint_score)
Label improves staggering (mirror placement miss 4.02 → 3.57) and is neutral on 32 isobaric pairs (5.51 → 5.56). Conflict confined to A = 6, 10, 14 (label costs 3.3–4.7 MeV on both isobars); helps from A = 18 up. A cutoff would be a fit; nothing wired. Open: the light T = 0 binding of ⁶Li, ¹⁰B, ¹⁴N.



## 2026-12-27 06:02Z
Not re-dispatched: G2 is done (§3l).

## 2026-12-27 — contact-counted Wigner term tested (PR https://github.com/litlfred/qou/pull/20541)
The channel-split Wigner energy, contact-counted exactly, leaves only the odd-odd shape (D(λ) = 20) in the double difference: D_W = 6Aκ_W/(3A²+12A−20), with κ_W = (32/3)(b_pair − b_like) = 5.15 MeV. It has the right sign but is 13–18× below D_AME at all 13 nuclei (A = 10–58), and it falls too steeply (×4.64 against ×3.10). Scope (a). Not excluded: a larger pn/like gap, uneven contact counting. Lean QOU/Nuclear/WignerOddOddDoubleDifference.lean; audit docs/audits/2026-12-27-wigner-contact-count-oddodd.md. Stays open. Session https://claude.ai/code/session_0151ZZJxyNLrCSArV8tPUxWQ

## 2026-12-27 — backup: contacts on the odd pair (no new PR; algebra only)
If the odd pn pair carries its own contacts instead of an even share of the nucleus's contacts, its isospin part is that pair's force alone. In the channel split, 4F = Σ(1 − st) + Δ(s − t). For S = 1, T = 0 (s = +1, t = −1) the Δ part is Δ/2 per contact, with Δ = (4/3)(b_pair − b_like) = 0.644 MeV. Over z = 12 contacts that is 3.86 MeV, and it does not depend on A. Any A-independent term has D(10)/D(58) = 1 against the measured 3.10; this is the same failure as the constant P0 of 2026-12-19. So uneven counting fixes the size at light A only by losing the fall with A. Scope (a). What remains open: a pair term whose count per nucleus falls with A, somewhere between the even-share dilution (too steep, too small) and one undiluted pair (flat).

## 2026-12-27 21:00Z — surface-shared pair term (PR https://github.com/litlfred/qou/pull/20999)
Shape test, preregistered (0c8397a331): CV of D_AME x count over A = 10-58 is 0.230 for production's surface sites S, 0.249 for the open folding layer, 0.257 for A. Surface share fails (S1, S2): production's cluster is almost all surface below A ~ 60 (S = A to A = 18, 48 at A = 58), so it behaves like the even share. Open-layer share jumps at 16 and 40 (S3 held). Scope (a). Still open: a count tied to the odd pair's own neighbourhood that is not a site count, a larger pn/like edge gap, a term outside contact counting.

2026-12-29 (PR #21597): the q-Casimir / Jucys–Murphy log readout is classical in T but gives no 1/A; the contact-graph bond sum gives the 1/A law (Lean, sorry-free) and is 9.8× short with g = κ; it needs g ≈ α (gap A, bean qou-jlyg). Stays open.
