# qou-zf3c result: anharmonic vibrational ladder (Dec 11 2026)

Preregistration: preregistration.md (written before the run). Script: ladder.py. Output: run-output.txt.

## Verdict per route (every preregistered route reported)
| Route | O1 sign of D2(0) | O2 shape S = D2(1)/D2(0) (obs H2 0.979, D2 0.982) |
|---|---|---|
| R1 q-oscillator [v]+[v+1] at real q0 | FAIL (+, overtones above harmonic) | FAIL (1.68) |
| R1b Chebyshev crossing coefficients at q0 | FAIL (+) | FAIL (0.45) |
| R2 q-oscillator on the unit circle, e^{i theta} | PASS (−) | FAIL (S >= 1.56 for theta <= pi/10, -> 5/3) |
| R3 finite su(2) irrep ladder j^2 - (j-v)^2 (Morse/vibron) | PASS (−) | PASS (exactly 1, miss 0.02) |

O3 isotopologue (Born–Oppenheimer hypothesis, masses): anharmonic ratio D2/H2 pred 0.5002 obs 0.5062 (+1.2 %), fundamental ratio pred 0.7073 obs 0.7194 (+1.7 %). Both PASS the 2 % test. This tests BO, not QOU masses.
O4 water: R3 local-mode gives (4−20r)/(1−2r) < 4 for every j (sign PASS); the value needs j, which nothing derives. Not computed as a prediction.

## Mathematics (proved by hand, Lean pending Carl's tap)
1. Sign theorem. For real q > 0, q != 1, x -> [x]_q = sinh(xh)/sinh(h) is strictly convex on x >= 0, so any ladder E_v = f([v]_q, [v+1]_q) that is a positive sum of q-numbers has D2 > 0. So no real-q deformation (q0 included) gives the observed sign. For q = e^{i theta}, [x] = sin(x theta)/sin(theta) is strictly concave on [0, pi/theta], so the sign is right.
2. Shape theorem. The unit-circle ladder sin((v+1/2)theta) has no quadratic term; its second difference grows like (v+3/2), so S -> 5/3 for every small theta. The observed S ~ 0.98 says the ladder is quadratic in v to 2 %, i.e. a Casimir / weight-squared ladder (R3), not a q-number ladder.
3. Scaling no-go. O3 passing means the anharmonicity ratio scales as mu^(-1/2). So the depth j of R3 cannot be a pure topological integer: j + 1/2 must carry sqrt(mu/m_e) times a number from the electronic potential (sqrt(2 D_e)/a in atomic units). A zero-fit j needs a derived bond potential (depth D_e/E_h and range a·a0) plus QOU's m_p/m_e.


## Addendum A: spectral relations across Hecke <-> U_q(sl2) duality (preregistered before computing)
Level k = second-row length of the two-row block (n-k,k), spin block L(m), m = n-2k.
| Route | O1 sign | O2 shape S | anharmonicity D2(0)/(E1-E0) (obs H2 -0.057) |
|---|---|---|---|
| R4a twist ladder, -m(m+2)/2 (jmProd_twist, q-free integer exponent) | PASS | PASS (exactly 1, Morse form) | -2/(n+2), so omega_e x_e/omega_e = 1/(n+2) exactly |
| R4b Casimir / JM power-sum ladder at real q0, -cas(n-2k) | PASS (the duality fixes R1's wrong sign at real q0) | PASS n=4..9 (0.958..0.878), FAIL n>=10 (-> q0^-2 = 0.812) | always <= -(1-q0^-2) = -0.188 for every n: 3.3x too anharmonic for H2 at any depth (n-free no-go) |
| R4c Casimir ladder on the unit circle | PASS (after sign flip) | FAIL in all tested cases (1.08..1.26) | - |

Reading: the twist ladder R4a is the QOU-native form of the Morse/su(2) ladder R3. It is exactly quadratic, has the right sign and shape at every depth, and gives omega_e x_e/omega_e = 1/(n+2) with n a strand count. What stays open is n: no derivation gives it, H2 would need n+2 ~ 36 (not chosen, information only), and the isotopologue scaling (O3) says the depth grows like sqrt(mu/m_e), so n must carry the nuclear mass ratio.

## Side findings (doc bugs, not fixed here)
- def:chebyshev-torus-coefficients says c_n = U_{n-1}((q − q^{-1})/2). False: the Lean recurrence gives c_2 = 1 + q − q^{-1} = 1.209, but U_1 = q − q^{-1} = 0.209.
- tbl:torus-knot-shell-binding-table1 lists c_3 = 1.463, d_2 = 1.000; the Lean recurrence gives c_3 = 2.462 (c_6 = 13.28, c_8 = 41.79 vs table 4.42, 9.71).

## What this unblocks / next
- zf1e (water): sign settled (R3); value blocked on j for O–H.
- zf1f (C2 Swan): same ladder form; blocked on j and excited states.
- New zero-fit integer target: number of bound J=0 levels, H2 = 15 (v = 0..14), D2 = 22.
- Research path: read R3 as minus the squared Cartan weight m = j − v on a spin-j block (the twist exponent is quadratic, as in prop:rydberg-content-ladder). Derive j from a bond potential.

Literature: Biedenharn 1989, Macfarlane 1989 (q-oscillator); Bonatsos, Daskaloyannis et al. (q-oscillators for vibrational spectra need q on the unit circle; nucl-th/9510042, quant-ph/9701025); Alhassid–Iachello–Levine vibron model (Morse = finite su(2) irrep, omega_e x_e/omega_e = 1/(N+1)); Komasa et al. JCTC 7, 3105 (2011) for H2/D2 levels.

## Addendum B: harmonic normal-mode ratios from the spring-network Laplacian (bean qou-zf3d)
Preregistration: preregistration-zf3d-harmonic.md. Script harmonic.py, output harmonic-output.txt.
Within a symmetry block, the product of squared frequencies is det F · det G. F (force constants) cancels between
isotopologues, which is a Schur-complement / Kron statement on the mass-weighted Laplacian (Teller–Redlich).
- H1 CO2 13C/12C, nu3 and nu2: pred 0.97154, miss +0.053 % and +0.014 %. PASS (masses only, no force constant).
- H2 D2O/H2O nu3: pred 0.7328 (QOU angle 104.7195) / 0.7342 (tetrahedral), miss +1.29 % / +1.09 %. PASS. The angle moves it only 0.2 %.
- H3 D2O/H2O (nu1 nu2) product: det G = 2 mu_H (mu_H + 2 mu_O), so the angle drops out. Pred 0.5276, miss +2.31 %. FAIL at the preregistered 2 % against fundamentals. The miss is the anharmonic shift of two H modes added together, which is the job of the ladder above, not of the Laplacian.
- H4 CO2 nu3/nu1 with a bare spring chain: pred 1.915 vs 1.757, miss −8.2 %. FAIL. A bond-bond interaction constant is needed and it is not derived.
Electrical-network reading for the depth question: the path-graph Laplacian (ladder network) has eigenvalues
2 − 2cos(k pi/(n+1)), i.e. unit-circle q-numbers at a root of unity. That is the R2 shape, which already failed, so it does not give the depth n.

## Addendum C: Morse potential with the QOU bond energy (preregistration-C-morse-depth.md, morse.py, morse-output.txt)
Depth D from QOU (H-H 4.50243 eV, O-H 4.74119 eV, Conditional). Range a NOT derived. Two candidate ranges, both UNADOPTED:
- M1 a = 1/a0: H2 omega +5.7 % FAIL, x −3.9 % PASS, D2(0)/(E1−E0) −7.1 % PASS; OH omega +19.9 % FAIL, x +11.5 % FAIL; D2O/H2O nu3 +0.131 % PASS (was +1.29 %). Depth n: H2 32.9, OH 47.1.
- M2 a = 2/a0: fails every test (−40 to −56 %).
Neither range is promoted; no choice is made by miss. Next target: derive the Morse range a (equivalently the bond curvature k = 2 D a^2) from QOU.

## Addendum D: deriving the shape number a r_e (all preregistered, all FAIL; nothing adopted)
Target omega_e x_e/B_e = (a r_e)^2, free of mass and length (H2 1.994). Files preregistration-R5..R11*.md, R*-output.txt.
- R5 q-power stiffness asymmetry: mass-free, so it fails the isotope scaling (x must go as mu^-1/2).
- R6 production H2 Phi_1 per ordering: flat in proton separation (adjacent pairs only).
- R7 all-pair crossing words T(c,d)^L: equilibrium at s = 1 emerges; (a r_e)^2 = 0.024 (min), 0.009 (mean).
- R8 chirality (mirror words on one side): right direction when the compress side is mirrored; 0.17 / 0.71.
- R9 quantum pressure U = E - Q(a) (prop:discrete-quantum-pressure (d)): standard amplitudes give a q-free unit wall with no well; bond amplitude e^-Phi gives 0.65 / 1.23 (R8b), 0.027 / 0.004 (R7).
- R10 one strand = one Jackson q-lattice step: closest 2.52 (R9 on R7 mean), others 3.7 or 24-138 or wrong-side.
- R11 fold-rebound pleat stiffening of the chiral q-tetrahedron as V''(0)/V''(r_e): S = 1.0027, prediction ~1e-6.
- Kratzer (sibling benchmarks thread): fixed 3 for every diatomic, median deviation 1.34.
- Coulomb q-lattice length (structural, no computation): E_q(2) has a q^Z dilation symmetry and the Coulomb pair energy has degree −1 (docs/audits/2026-11-27-coulomb-shape-factor-qbessel.md, 2026-11-28-coulomb-block-size.md), so the lattice fixes only energy·length products. It gives r_e only if an equilibrium Coulomb energy is known, and it cannot give the dilation-invariant a r_e at all.
Structural lessons: bar-even quantities (flip coefficient lambda(q) = lambda(1/q)) feed only the harmonic part; the asymmetry must be bar-odd (chirality). At q0 ~ 1.11, each q-step changes things by ~10 %, while a real bond's compress wall is ~17x steeper than its stretch side over one bond length, so it needs ~ln 17 / ln q0 ~ 27 chirally aligned crossings per bond step (information only). Open: a derived crossing count per bond step, or a derived equilibrium Coulomb energy.

## Addendum E: the two remaining options (preregistered R12, R13)
- R12 H2 curve from hydrogen 1s orbitals + Coulomb on QOU's a0 and E_h (standard QM; Selected, no fitted parameter):
  Heitler-London: r_e 1.643 a0 (−14.7 %), D_e +50 %, omega_e +16 %, omega_e x_e/B_e 2.61 (−24 %). Integrals check against textbook HL (1.64 a0, 3.15 eV).
  Wang (exponent minimised): r_e 1.414 a0 (−0.9 % PASS), omega_e 4206 cm^-1 (+4.6 % PASS), D_e 3.78 eV (+25 % FAIL), omega_e x_e/B_e 2.36 (−15 % FAIL).
  So the equilibrium-Coulomb-energy route gives the bond length and harmonic frequency to ~5 %, and the shape number to 15 %.
- R13 crossing count N per bond step, x = N ln q0: candidates 2, 3, 5, 10 (and the fitted label 12) give 0.04 to 1.57; all FAIL.

## Addendum F: literature and R14 (UBER)
References added to references.bib (bib only; no PDFs here, so no referenced L1 entries yet, and no full text):
varshni1957, ferrante1983 (UBER for diatomics), rose1983, ruedenberg1962, kolos1964, kolos1968.
Library rescan (scripts/library-question-scan.py, bond-potential terms): only pauling1932 is relevant; nothing on potential shapes.
R14 (preregistered; UBER shape, QOU D, Wang k and r_e): Sutherland Delta = 2.037.
- R14a UBER form with its 0.05 a*^3 term: omega_e x_e/B_e 2.351 (−15.2 %) FAIL.
- R14b Rydberg form: 1.867 (+6.8 %) PASS.
Two forms, one passes: neither is adopted (no choice by miss). Information only: the measured H2 Delta is 2.078, so the
derived scale Delta (QOU depth with Wang curvature and length) is within 2 %; the remaining spread is the shape family.

## Addendum G: R15, braid-fixed shape (preregistered)
The twist ladder's exactly quadratic spectrum (Lean, PR 13600) fixes the Morse family; scale Delta = 2.037 from R14 (QOU depth, Wang k and r_e).
- omega_e x_e/B_e H2: 2.037 vs 1.994 (−2.1 %) PASS (contaminated: Delta and the target were known; Morse justification predates).
- x = omega_e x_e/omega_e: H2 0.02895 vs 0.02757 (−4.8 %), D2 0.02048 vs 0.01984 (−3.1 %), HD 0.02508 vs 0.02404 (−4.2 %), all PASS; not computed before the file.
- Twist-ladder depth n = 32.5 for H2 (from x = 1/(n+2)); not an integer, so n is a scale readout, not yet a strand count.
Status: Selected (Morse identification; Wang curve is standard QM on QOU a0, E_h; QOU depth Conditional). Nothing wired.

## Addendum H: R16, winding-quantised (Bohr) H2 curve (preregistered)
Carl's pick "Braid-native curvature". Schrodinger-free curve: Coulomb in QOU a0, E_h; each electron's angular momentum = integer winding 1 (Hopf linking number); lowest of Chen et al. 2005's three extremum configurations; braid fixes the Morse shape (R15).
- r_e 1.1007 a0 (−21 %), D_e 0.1005 E_h (−42 %), omega_e 6775 cm^-1 (obs 4401): FAIL.
- omega_e x_e/B_e = Delta: 5.27 with the curve's own depth (+164 %), 3.20 with QOU depth 4.50243 eV (+61 %): FAIL. x H2 0.077 / 0.047, x D2 0.054 / 0.033: FAIL. Direct Dunham read-off 1.62 (info).
- Reading: winding quantisation about the axis over-binds the electrons near the nuclei axis (r_e too short, well too stiff). The braid supplies the shape (Morse) but not the length or curvature; every Schrodinger-free curve tried so far misses the length scale r_e.

## Addendum I: R17, bond length from the q-spiral and the GS confinement count (preregistered, Carl 20:13-20:14Z)
H2 word = product of the six pair crossings (corpus table), length 10 in H4; quadratic (S-polynomial s_i^2) reductions on the leading branch L = 10 - len(Dem) = 4 (14 over all branches).
- (a) q-spiral, factor q0 per reduction: r_e = q0^4 a0 = 1.518 a0 vs 1.401 (+8.3 %) PASS, heavily contaminated (q0 and r_e known; L >= 4 seen before computing). Unadopted candidate.
- (b) covalent ratio q0^2 = 1.232 a0 (−12 %) FAIL. (c) Brocard pitch: not definable without a new choice.
- Info: Delta with Wang k and r_e from (a) = 2.35 vs 1.994 (+18 %): the length alone does not rescue the shape number.

## Addendum J: R18, h-weight bond curve (preregistered, Carl tap 20:36Z)
Energy E(s) = -c x (h-weights of S-polynomial reductions) for the H2 word at strand separation s = 0, 1, 2 (corpus table pair crossings), atoms = intra-atomic crossings only.
- Leading-branch count L = 5, 4, 4 (s = 0, 1, 2), atoms 0; top h-degree the same; all-branch count 21, 14, 11.
- T0 (well at the corpus ordering s = 1): FAIL for all three weightings. The h-weight grows as the protons come together, so the curve has no minimum and no repulsive wall; Delta is not read (formally −1/8, −1/7).
- Reading: S-polynomial weights behave like attraction only. The wall has to come from a term with the opposite sign (the inter-nuclear crossing p1p2 carries d = 0 in the corpus table, so it adds no h-weight).

## Addendum K: R19, vibrational quantum defect test of R15 (preregistered, Carl tap 20:48Z; method jelassi2025)
delta(v) = v_D - v - sqrt(D0_obs(v)/(omega x)) for the R15 Morse ladder (Wang omega, QOU depth), Komasa levels v = 0..6.
- H2: delta from −0.453 to −0.186, spread 0.268 (rule < 0.10) FAIL; slope +0.044 per quantum, rising faster at high v.
- D2: spread 0.199 FAIL; slope +0.033.
- So R15 passes the one-number tests (x within 5 %) but its level spacing does not track the measured ladder level by level: the drift is the ~4.5 % omega error from the Wang curvature compounding plus a non-Morse shape at higher v. Information with Wang D_e in R19-output.txt.

## Addendum L: R20, Morse range a = 1/a0 from the Herring-Flicker exchange law, QOU depth (preregistered, Carl tap 20:50Z)
No Wang curve: range from the exact exchange decay e^(-2R), depth 4.50243 eV (Conditional), Morse family from the braid.
- (i) omega x = 1/(2 mu) E_h (depth-free): H2 119.53 vs 117.67 from Komasa levels (+1.6 %), D2 59.79 vs 59.56 (+0.4 %) PASS (contaminated: 1/(2 mu) known in advance).
- (ii) nu1: H2 3927.8 vs 4161.2 (−5.6 %), D2 2827.6 vs 2993.6 (−5.6 %) PASS.
- (iii) VQD spread H2 0.326, D2 0.257 FAIL (same drift as R15).
- Info: depth n = 1/x − 2 = 32.9 (H2), the same as R15's 32.5 reached through Wang. omega_e x_e/B_e not available (no r_e).
- Status: candidate, Selected inputs (Herring-Flicker is standard QM, matched by exponent only); not adopted.

## Addendum M: R21, defect drift diagnosis (preregistered; DIAGNOSTIC ONLY, no value feeds any derived route)
A Morse fixed exactly by the measured E0, E1, E2 (M3; interpolation, so data-built) inverts the measured H2 levels v = 0..6 to within 0.024 of a quantum (D2: 0.015). R15 and R20 drift by 0.54-0.60 (H2) and 0.43-0.49 (D2) in the same anchor-free test.
- Shape share 0.03-0.04 by the preregistered rule: the drift is mainly SCALE. The Morse family (the braid's claim) holds to a few hundredths of a quantum up to v = 6; the miss is in omega (Wang curvature, or QOU depth and a = 1/a0), which compounds level by level.
- Model-free: third differences D3/|D2(0)| = +0.021 ... −0.006 (H2), so a cubic Dunham term is small (wy 0.81 cm^-1 H2, 0.35 D2).

## Addendum N: R22, QOU depth read as D0 (preregistered, Carl tap 20:52Z)
The corpus compares E_cov,0 = 2 E_Ry/([3]_q0+3) = 4.50243 eV with D0(H2) = 4.478 eV (kutzelnigg-...-comparison.md), so it is a D0, not a well depth. R14-R20 used it as De: a reading error in this thread. Corrected: De = E_cov,0 + ZPE(H2), solved with the Morse ZPE (no new parameter); BO gives D2.
- Frame A (a = 1/a0): De 4.764 eV; nu1 −2.7 % (H2 and D2) PASS; D0(D2) +0.49 % PASS (new, mass-dependent test); VQD spread unchanged 0.33/0.26 FAIL. In frame A the VQD spread does not depend on the depth at all (depth only shifts delta by a constant), so the remaining drift is the range a = 1/a0.
- Frame B (Wang omega): De 4.760 eV; nu1 −4.5 %, omega x −2.1/−3.2 %, D0(D2) +0.46 % PASS; VQD 0.44/0.37 FAIL.
- Info: R15 Delta with the corrected De = 1.927 vs 1.994 (−3.4 %), still inside the band.

## Addendum O: R23, range correction from the Herring-Flicker prefactor: no-go (Carl tap 20:54Z)
Local matching gives a(R) = 1 - 5/(4R): it needs a matching point (r_e, unavailable in this frame) and is not a small correction at any bonding distance (0.11 at 1.4 a0, 0.58 at 3 a0). The exchange law fixes only a = 1/a0 asymptotically. See R23-no-go.md.

Note: UBER/Rydberg shape Lean for R14 is in qou PR 13657 (QOU.Core.RydbergBindingShape, QOU.Transcendental.Molecular.RydbergBindingCurve.rydberg_shape), written by the ingest thread.

## Addendum P: R24, signed wall from the p1p2 and e1e2 crossings (preregistered, Carl tap 21:01Z)
Each pair's marginal share of the quadratic S-polynomial reductions, signed + for attraction (d = −(q − 1/q)) and − for repulsion (d = 0, p1p2 and e1e2).
- Leading branch: signed W(s = 0, 1, 2) = 5, 0, 1. All branches: 28, 4, 13.
- T0 FAIL for both: the corpus ordering s = 1 is the MINIMUM of the signed weight, i.e. an energy maximum (a barrier, not a well). The repulsive crossings take their largest share exactly at s = 1 (p1p2 + e1e2 = 4 of 4 leading reductions vs 2 at s = 0).
- Reading: counting reductions, signed or not, does not give a bound minimum at the corpus H2 ordering. Strand-order separation (three points) is too coarse to carry a curve.

## Addendum Q: R25, depth n as the q^k tower resonance level (preregistered, Carl 21:09Z idea; heavily contaminated)
Reading: the vibrational mode sits n q-steps below the electronic resonance, q0^n = (mu/m_e)^(1/2) (mode rate q0) or q0^(2n) = (mu/m_e)^(1/2) (level rate q0^2); twist ladder x = 1/(n+2).
- (a) mode rate: H2 n = 32.69, x +4.6 % PASS; D2 +32.6 %, HD +15.3 % FAIL; isotope ratio (n+2) D2/H2 = 1.096 vs BO 1.414 FAIL.
- (b) level rate: all FAIL (+98 to +152 %).
- Reading: counting q-steps gives a depth that grows like ln(mu), but Born-Oppenheimer needs n + 2 proportional to mu^(1/2). The H2 match of (a) is a coincidence of one mass. A tower reading can only work if the number of steps itself scales as mu^(1/2), not the product of step rates.

## Addendum R: R26, continuous separation through the covalent ratio q0^(2t) (preregistered, Carl tap 21:09Z)
Production H2 Phi_1 with the covalent crossing's ratio q0^(2t), t continuous (t = 1 = production), min over orderings.
- (L) FAIL: E(t) does not approach two separated atoms as t -> infinity; it swings (t = 5: −2.33, t = 8: −5.12, t = 20: +1.58), because ln|V| grows with q0^t.
- (T0) FAIL: around the production point t = 1 the curve has a local maximum, not a well.
- Reading: the corpus remark's map (ratio 1 = zero length, ratio -> infinity = separated) is not realised by the production Phi_1; making the ratio continuous inside it gives no bond curve.

## Addendum S: R27, operator balance with two centres: H2+ (preregistered; Conditional on PressureGreenCoulomb)
The vertex-dispersion thread's balance in operator form (quantum pressure = graph Laplacian, Coulomb = its Green function, h -> 0) is the BO Schrodinger equation on QOU's a0, E_h. H2+ 1s sigma_g solved by prolate-spheroidal separation (own code; two discretisation bugs caught by the preregistered implementation check and fixed before the test was read). Exact since 2026-12-18: separation on finite exact bases, the BO curve an exact polynomial through 48 rational nodes on [0.7, 6] a0, nuclear levels the roots of an exact characteristic polynomial (the old spline read-off gave the Morse info line as 1.999).
- Implementation check: R_e 1.99719 a0, E(R_e) −0.6026346 E_h, D_e 0.1026346 E_h (literature BO −0.60263).
- TEST: Delta G_1/2(H2+) 2192.02 cm^-1 vs measured 2191.126614(17) (arXiv:2401.09194): +0.041 % PASS (BO leaves about 1 cm^-1 of adiabatic/nonadiabatic correction).
- Info: Morse read-off Delta = k R_e^2/(2 D_e) = 2.001 for H2+ (omega_harm 2324.35 cm^-1); S = D2(1)/D2(0) = 0.967.
- Status: the bond curve and r_e come out of QOU once the named hypothesis PressureGreenCoulomb is granted; for one electron that is exactly standard QM, so this is a consistency check. H2 itself needs the two-electron operator problem (correlation), not run.

## Addendum T: R28, operator balance with two electrons: H2 (preregistered; Conditional on PressureGreenCoulomb)
ECG basis (N = 250, stochastic variational, refined at R = 1.4 a0; centres scale with R, one fixed basis for the whole curve), BO curve R = 0.70-3.60 a0. The curve and the nuclear ladder are exact (exact polynomial through rational nodes, levels as roots of an exact characteristic polynomial); the electronic ECG energies are certified: each of the 49 node values is enclosed in a rigorous bracket of width 1e-25 E_h (ball arithmetic, Rayleigh quotient above, Sylvester inertia below; r28_ecg_certify.py, witness r28_ecg_certified.json), within 4.8e-14 E_h of the float64 solve. The ladder rebuilt from either end of the brackets prints the same table as before (R28-output-certified.txt), so the results below stand.
- Implementation check: E(1.4) = −1.1744582 vs BO −1.1744757 (diff 1.75e-5, inside 2e-5). R_e 1.4011 a0, D_e 0.17446 E_h.
- H2: nu1 4163.80 vs 4161.17 (+0.063 %), omega x 117.54 vs 117.67 (−0.11 %), D0 36108.7 vs 36118.1 (−0.026 %): all PASS. S = 0.977 (obs 0.979).
- D2: nu1 +0.032 %, omega x −0.009 %, D0 −0.017 %; ratio nu1(D2)/nu1(H2) −0.031 %: all PASS.
- Info: Morse read-off Delta = k R_e^2/(2 D_e) = 2.082 (R14's measured Sutherland Delta 2.078).
- Status: the whole H2 ladder, r_e and curve follow from the operator balance under the named hypothesis; for H2 this is standard BO QM on QOU's a0, E_h (consistency check). The remaining ~3 cm^-1 in nu1 is the BO approximation (adiabatic/nonadiabatic) plus basis error.
