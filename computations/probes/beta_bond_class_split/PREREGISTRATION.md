# Bond-class split of the strong budget as a comparison column (preregistered 2026-12-12)

Scope: comparison column only. The committed model, B_pred and every witness are untouched; nothing is wired, nothing fitted. Exploratory note: the literature-constant check in beta_tail_drivers part 8 (liquid-drop a_C = 0.711 MeV) was declared after seeing the first result and is exploratory.

Question: the committed strong budget gains 7.73 MeV per Z step on average against 13.79 MeV needed on the corpus Coulomb reference (a 6.07 MeV shortfall; beta_tail_drivers part 8). The edge part of the budget is S_edge = s * (b_pair * n_pn + b_like * n_like) with the corpus share s = 1/2 at every contact (conj:bond-share-is-contact-count, no instance), n_pn the proton-neutron edges and n_like the like edges of the committed complex. Which bond-class share, taken from a corpus value and not tuned, recovers the shortfall?

Candidates (the only ones; each is a corpus-given share, none tuned): M0 committed (1/2, 1/2); M1 unlike share 1, like 1/2; M2 unlike 1, like 1; M3 unlike 1/2, like 1; M4 unlike 1/2, like 0; M5 unlike 0, like 1/2.
Reported for each: mean change of d(strong) per Z step, recovered fraction of the 6.07 MeV shortfall, composite beta median relative error over the 1009 transitions, parent binding error.
- P17: no single candidate recovers 80 to 120 % of the shortfall (so none closes the offset without a further parameter).
- P18: the candidate that comes closest changes the median beta error by less than 25 % of its current value.
Falsified if some candidate recovers 80-120 %, or the best one moves the median by more than 25 %. Diagnostic only.

## Result (run 2026-12-12)
Baseline reproduced: M0 median 1.22076, mean 3.81483 (the committed column). b_unlike = 2.2783 MeV, b_like = 1.7955 MeV (corpus).
| Candidate | mean d(strong) shift per Z step | fraction of the 6.07 MeV shortfall | beta median / mean |
|---|---|---|---|
| M1 unlike 1, like 1/2 | +3.41 | 0.56 | 1.014 / 3.458 |
| M4 unlike 1/2, like 0 | +2.69 | 0.44 | 1.089 / 3.407 |
| M2 unlike 1, like 1 | +0.72 | 0.12 | 1.112 / 3.602 |
| M3 unlike 1/2, like 1 | -2.69 | -0.44 | 1.746 / 5.640 |
| M5 unlike 0, like 1/2 | -3.41 | -0.56 | 1.909 / 6.285 |
P17 confirmed: none recovers 80-120 %; the closest, M1, recovers 56 %. P18 confirmed: M1 moves the median 1.221 -> 1.014 (-17 %). Reading (scope a): raising the unlike-bond (p-n) share from 1/2 to 1 is the right direction and the biggest single move (+3.41 MeV per Z step, median -17 %), but it closes about half of the shortfall; raising the like share works against it (M2 only +0.72). The remaining ~2.7 MeV is unexplained. The share values 1 and 0 are corpus-natural endpoints, not tuned, but choosing M1 because it scores best would be selection against the target; it is reported as a comparison column and not proposed.

## Part 2: derived-reason candidates for s_u = 1 vs s_l = 1/2 (preregistered 2026-12-12, before the run; relayed by coordinator)

Literature first: charge independence of the nuclear force and the isospin formalism (Heisenberg 1932; Wigner 1937 supermultiplet, SU(4) spin-isospin); in the pairing thread's reading (PR 13730/13739) the two-nucleon antisymmetric SU(4) irrep is the 6 = (S=1,T=0) x3 + (S=0,T=1) x3. Comparison column only, nothing wired, nothing fitted; shares come only from counting, never from the target.
Candidates (the only ones):
- (a1) ordered-pair counting applied to every edge: (s_u, s_l) = (1, 1) (= M2).
- (a2) ordered counting for the distinguishable p-n edge only, unordered for identical like pairs: (1, 1/2) (= M1). No derivation known: in the isospin formalism p and n are one nucleon, so the sum is over unordered pairs.
- (b) channel counting: p-n carries T=1 and T=0 (two channels at s=1/2 each), like only T=1: (1, 1/2). Expected caveat: b_like/b_pair = w_like_ratio already encodes the channel difference, so this double counts.
- (c1) SU(4) 6 state fractions: p-n 4 states of 6, each like type 1 of 6: (2/3, 1/6).
- (c2) same states with 1/2 per state: (2, 1/2).
Predictions: P19 (a2) and (b) coincide numerically with M1 and recover 56 % (not 80-120 %); P20 (c1) recovers about 48 % of the shortfall but cuts the like edge energy by 2/3, making parent binding error worse than committed; P21 (c2) overshoots (more than 120 %); P22 no counting-derived candidate both recovers 80-120 % and keeps the parent binding error no worse than committed. Falsified if one does.

### Part 2 result (run 2026-12-12; witness beta-bond-class-derived.witness.json)
| Candidate (s_u, s_l) | shift per Z step (MeV) | fraction of 6.07 | beta median | parent binding mean rel. err |
|---|---|---|---|---|
| M0 committed (1/2, 1/2) | 0 | 0 | 1.2208 | 5.84 % |
| a1 ordered all (1, 1) | +0.72 | 0.12 | 1.1122 | 49.8 % |
| a2/b (1, 1/2) | +3.41 | 0.56 | 1.0139 | 31.2 % |
| c1 SU(4) 6 fractions (2/3, 1/6) | +2.93 | 0.48 | 1.0633 | 5.95 % |
| c2 (2, 1/2) | +10.23 | 1.69 | 1.0118 | 103 % |
P19 confirmed (a2 and b are numerically M1, 56 %). P21 confirmed (c2 overshoots, 169 %). P22 confirmed: no counting-derived candidate recovers 80-120 %. P20 half falsified: c1 recovers 48 % as predicted, but its parent binding error is 5.95 % against 5.84 %, essentially unchanged, not clearly worse. Reading (scope a): c1 is the only non-committed candidate that moves the Z-step offset (48 %, median 1.22 to 1.06) without damaging absolute binding, because (2/3) n_pn b_u + (1/6) n_like b_l nearly conserves the total edge energy while moving weight from like to unlike edges. But the state-fraction weights are a state count, not an energy share (they ignore the spatial symmetry of the pair and the committed w_like_ratio), so c1 is not derived and is reported as a comparison column only. a2 and b are not derived: in the isospin formalism p and n are one nucleon (unordered pairs), and b double counts the channel difference already in w_like_ratio. Both M1-type candidates wreck absolute binding (31 %), so M1's 56 % is bought at the parent. About 3.1 MeV per step (c1) to 2.7 MeV (M1) stays unexplained.

## Part 3: energy per SU(4) state with spatial symmetry (preregistered 2026-12-12, before the run; coordinator request after part 2)

Literature first: Wigner supermultiplet theory (Wigner 1937, Phys. Rev. 51, 106; Hecht and Pang 1969, J. Math. Phys. 10, 1571), in which a spin-isospin SU(4) irrep is tied to a spatial symmetry by overall antisymmetry: two nucleons in the 6 = [1,1] are spatially symmetric (contact, s-wave), in the 10 = [2] spatially antisymmetric. Exploratory note: the SU(4) Casimir values below are standard group theory (C2 of [2] = (N-1)(N+2)/N = 9/2, of [1,1] = (N+1)(N-2)/N = 5/2, of the fundamental (N^2-1)/N = 15/4, N = 4), but their use as a pair energy is an assumption, not a corpus result.
Counting for fixed charges and free spins: a pn pair has 8 spin-isospin states, 4 in the 6 and 4 in the 10; a like pair has 4 spin states, 1 in the 6 (S=0) and 3 in the 10. So the fraction in the contact (6) channel is f6 = 1/2 for p-n and 1/4 for like pairs, a ratio 2:1, an exact count.
Candidates, all counting- or group-theory-given, none tuned (shares multiply the committed b_pair, b_like as in the committed budget):
- c3: contact-channel fraction on top of the committed b_like: (s_u, s_l) = (1/2, 1/4). Caveat: double counts the difference already in w_like_ratio = b_like/b_pair = 0.78809.
- c4: replace w_like_ratio by the counted ratio 1/2: s_l = (1/2)(1/2)/0.78809 = 0.31722, s_u = 1/2.
- c5: pair energy from the SU(4) Casimir, E_pair = f6*E6 + (1-f6)*E10 with E6 = 2 C2(fund) - C2[1,1] = 5, E10 = 2 C2(fund) - C2[2] = 3: pn 4, like 3.5, ratio 7/8; s_l = (1/2)(7/8)/0.78809 = 0.55518, s_u = 1/2.
Predictions: P23 none of c3, c4, c5 recovers 80-120 % of the 6.07 MeV shortfall (linear map shift = 6.8213 (s_u - 1/2) - 5.3758 (s_l - 1/2) predicts c3 22 %, c4 16 %, c5 -5 %). P24 the Casimir ratio 7/8 is within 12 % of the committed w_like_ratio 0.788 (a consistency check, not a derivation). P25 no candidate recovers 80-120 % while keeping parent binding error within 10 % of committed. Falsified if one does.

Erratum to part 3 (2026-12-12, before the results were read; correction from the SU(4) Casimir thread, checked): the Casimir values above mix normalisations (fund 15/4 is the doubled one, where [2] = 9 and [1,1] = 5; fund 15/8 pairs with 9/2 and 5/2), and a pair energy is T_i.T_j = (1/2)[C2(pair) - 2 C2(fund)], not C2(pair) - 2 C2(fund). In the doubled normalisation that is -5/4 on the 6 and +3/4 on the 10; the like/pn ratio of 7/8 depended on an additive constant the Casimir does not fix. With the true T.T the like pair is +1/4 and the p-n pair -1/4 (traceless over flavours), ratio -1, not 7/8. So c5 is withdrawn: it is run but not interpreted, and P24 is void. The state counts f6 = 1/2 (p-n), 1/4 (like) stand. The q-deformation of the pair [2], [1,1] content is trivial ([2] -> 1, [1,1] -> -1), so a q-deformed column equals the classical one for pairs.

### Part 3 result (run 2026-12-12; witness beta-bond-class-casimir.witness.json)
| Candidate (s_u, s_l) | shift per Z step (MeV) | fraction of 6.07 | beta median | parent binding mean rel. err |
|---|---|---|---|---|
| M0 committed | 0 | 0 | 1.2208 | 5.84 % |
| c3 contact fraction (1/2, 1/4) | +1.34 | 0.22 | 1.1032 | 14.5 % |
| c4 counted ratio 1/2 (1/2, 0.3172) | +0.98 | 0.16 | 1.1049 | 12.1 % |
| c5 (withdrawn, not interpreted) | -0.30 | -0.05 | 1.2667 | 4.3 % |
P23 confirmed (22 %, 16 %; matches the linear map prediction). P25 confirmed: none recovers 80-120 %. Both counted candidates worsen parent binding (to 14.5 % and 12.1 %), so the exact 2:1 contact-channel count of the free-spin p-n versus like pair does not by itself close the Z-step offset and costs absolute binding because the committed w_like_ratio is not the count. Reading (scope a): the SU(4) state count gives the right sign and an exact ratio but a third to a fifth of the needed size. Together with part 2, no counting- or group-theory-derived share recovers more than 56 %, and the 56 % one (M1) is not derived and damages parent binding (31 %). Nothing here supports a Conditional class: there is no derivation of s_u = 1. Remaining unexplained: about 4.7 to 5.1 MeV per Z step for the counted candidates, 2.7 MeV for M1.

## Part 4: does the corpus symmetry energy account for the 6.07 MeV per Z step? (preregistered 2026-12-12, before the run; coordinator request)

What the corpus supplies for the symmetry-energy coefficient (recorded first): ACCURACY.md line 355 (row A16) and computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py lines 1030-1034 carry E_sym = -[2 a_kin/(1 + kappa A^(-1/3))] D(D+2)/A, D = |N - Z|, with a_kin = (1/6)(3 pi^2/4)^(2/3) m_pi^2/m_p (= eps_F/3, PR 13387, 11.673 MeV at r0^FCC) and kappa = (9/4)/q0. The D^2 half is derived (kinetic Pauli filling, QOU/Nuclear/PauliKineticSymmetryShape.lean, PR 13413); the D(D+4) half and kappa are a Reading (virial), not derived (owner card 2026-12-11). The committed B_pred (strong_contact_budget_mev minus corpus Coulomb plus shell) carries no such term; the production Q_beta/Q_alpha arms and PR 13355 arms do. No fit: every constant is the corpus one, taken from that probe's definitions. Literature: Weizsaecker 1935 and Bethe-Bacher 1936 give the form a_sym (N-Z)^2/A; the literature value is not used.
Candidates: S1 the full corpus term; S2 the derived D^2 half only, -[a_kin/(1 + kappa A^(-1/3))] D^2/A. Both added to B_pred as a comparison column; model and witnesses untouched.
Predictions (rough estimate before the run: per Z step the term changes by about 4 a_eff D/A with a_eff of about 12 to 17 MeV and D/A near 0.15): P26 S1 overshoots, adding more than 120 % of the 6.07 MeV shortfall to the Z-step gain; P27 S2 adds between 50 % and 100 % of it; P28 neither lowers the composite beta median below 0.9 while also keeping the parent binding error within 10 % of the committed 5.84 %, because the committed edge budget already carries an isospin gain (7.73 MeV per step) and the added term double counts part of it. Falsified if S1 or S2 recovers 80-120 % and keeps the parent error within 10 %.

### Part 4 result (run 2026-12-12; witness beta-symmetry-energy.witness.json)
Corpus constants as computed in the probe: a_kin = 13.143 MeV (the corpus formula with m_pi 139.57039 and the proton-pinned m_p_pred of the mass-table witness; the 11.673 MeV in ACCURACY A16 is the value at r0^FCC with its own m_p), kappa = 2.0271.
| Candidate | mean Z-step gain added (MeV) | fraction of the 6.07 shortfall | beta median | parent binding mean rel. err (committed 5.84 %) |
|---|---|---|---|---|
| S0 committed | 0 | 0 | 1.2208 | 5.84 % |
| S1 full corpus term | +15.41 | 2.54 | 2.1353 | 17.9 % |
| S2 derived D^2 half | +7.22 | 1.19 | 0.4417 | 10.5 % |
P26 confirmed (S1 adds 254 %, overshoots). P27 FALSIFIED: S2 adds 119 %, not 50 to 100 %; my rough estimate used an a_eff that was too low. P28 as worded holds (the only candidate that lowers the median below 0.9, S2, has parent error 10.5 % against 5.84 %, 80 % worse). The not-falsified condition of the part requires the parent error within 10 % of committed; S2 fails it, so the preregistered falsification does not fire, but S2 is the first lever that closes the Z-step offset (7.73 + 7.22 = 14.95 against the 13.79 needed, a 1.2 MeV overshoot) with no fitted parameter and moves the composite beta median from 1.22 to 0.44.
Reading (scope a, comparison column only): the corpus-derived D^2 half of the symmetry energy supplies the missing Z-step gain, consistent with ACCURACY.md's remark that the corpus Coulomb table exposes a strong-part deficit of about half the asymmetry. It cannot simply be added: the parent binding error worsens from 5.84 % to 10.5 %, so the term overbinds or underbinds the isospin-asymmetric parents on its own and the committed budget's own isospin dependence (the 7.73 MeV, from edge counts) must be partly the same physics. The honest next question is not whether to add S2, but how much of the committed edge budget's asymmetry gain is already the D^2 kinetic term (double counting), which would require splitting the 7.73 MeV; not attempted. The D(D+4) half and kappa are a Reading (owner card 2026-12-11), and S1 shows the full term is far too large here. Remaining after S2: -1.2 MeV (overshoot), 0.44 median.

## Part 5: how much of the committed strong budget's Z-step gain is already symmetry-energy physics? (preregistered 2026-12-12, before the run; coordinator request after part 4)

Diagnostic of the committed model only; no experimental value enters the regression (the target is the model's own Delta strong per Z step against the corpus D^2-half symmetry step), so the fraction measured is a property of the model, not a fit to AME. Model and witnesses untouched; nothing wired.
Method: for every beta- transition (A, Z -> Z+1) of the 1009, compute the committed strong budget S(Z, N, s) = s E_edge + cells with TetrahedralSimplicialEvaluator.strong_contact_budget_mev (linear in the bond share s: E_edge = S(s=1) - S(s=0), cells = S(s=0)); the committed edge part is E_edge/2. Z-step gains: dS_total, dS_edge (s = 1/2), dS_cells. Corpus D^2-half symmetry step x = E_sym2(Z+1) - E_sym2(Z) (part 4's S2, positive). For each of total, edge, cells report mean, Spearman against x, and the through-origin slope beta = sum(x y)/sum(x^2).
Predictions: P29 Spearman(dS_total, x) > 0.5 (the committed gain follows the isospin asymmetry D/A at all); P30 the total slope beta is between 0.5 and 1.5 (the same order as the D^2 half, because the two means are 7.73 and 7.22 MeV); P31 the edge part is above 70 % of the mean dS_total. Then the double-count fraction is f = min(beta, 1) and the model-structure candidate is B_pred + (1 - f) S2; its parent binding error and composite median are reported as one more comparison column. Falsified: P29 if the Spearman is below 0.5, P30 if beta is outside 0.5-1.5, P31 if the edge part is below 70 %.

### Part 5 result (run 2026-12-12; witness beta-strong-isospin-split.witness.json)
1009 transitions. Corpus D^2-half symmetry step x: mean 7.224 MeV.
| Component of the committed Z-step gain | mean (MeV) | Spearman vs x | slope through origin |
|---|---|---|---|
| total | 7.727 | 0.140 | 1.02 |
| edge part (s = 1/2) | 0.723 | 0.166 | 0.096 |
| cells (face, tet, hinge) | 7.004 | 0.131 | 0.928 |
P29 FALSIFIED (Spearman 0.14, below 0.5). P30 holds numerically (slope 1.02) but only through the equality of means, not through tracking. P31 FALSIFIED: the edge part is 9.4 % of the gain, the cells 90.6 %, not above 70 % edge.
Reading (scope a): the committed strong budget's Z-step gain of 7.73 MeV is nearly constant per step and does not follow the asymmetry D/A (rank correlation 0.14 with the symmetry step). It comes mostly (91 %) from the face, tetrahedron and hinge cells, which gain a roughly fixed amount per proton added, and only 9 % from edges. So the hypothesis that the committed budget already contains a fraction of the D^2 kinetic term is not supported: there is no fixed fraction f to remove (the through-origin slope of 1.02 is an artefact of the two means being close; with a correlation of 0.14 it is not a double-count fraction), and the candidate B_pred + (1 - f) S2 with f = 1 is the committed model unchanged. The part-4 worsening of parent binding (5.84 to 10.5 %) is therefore not a double count of the committed isospin dependence; it reflects that the committed absolute binding is already near AME on average (5.84 %) while S2 adds a large negative D^2/A level term. The scale-g thread (PR 13745 addendum 4) finds that whether S2 helps absolute binding depends on the edge-share rule (it hurts the production share 1/2, helps the z_D^(n_t/n_e) rule that overbinds neutron-rich heavy nuclei), consistent with this. What the committed budget lacks for beta is a gain that tracks D/A: the constant 7.7 MeV per step against a needed 13.8 MeV that rises with D/A. No model-structure change is proposed; nothing wired.

## Part 6: D/A-tracking gain with a level-correct budget, lambda map (preregistered 2026-12-12, before the run; coordinator "option 1 as probes only")

Comparison columns only; nothing wired, nothing fitted. Candidates: B_pred + lambda * S2 with lambda in {1/4, 1/2, 3/4, 1} (simple fractions fixed in advance, not tuned; S2 is the corpus-derived D^2 half symmetry term of part 4, a_kin = 13.143 MeV, kappa = 2.0271). Reported: mean Z-step gain, fraction of the 6.07 MeV shortfall, composite beta median, parent binding mean relative error, and the same parent error on nuclides with A >= 91 (870 in PR 13745's population).
Predictions (linearity of the Z-step gain in lambda is exact): P32 the Z-step gain is lambda * 7.22 MeV, so lambda = 1/2 and 3/4 give 3.61 and 5.42 MeV (60 % and 89 % of the shortfall); P33 the parent binding mean error is monotone increasing in lambda from the committed 5.84 % (parent error at lambda = 1/2 above 7 %); P34 no lambda gives both a composite beta median below 0.9 and a parent binding error within 10 % of committed (6.4 %). Falsified if some lambda does.

Backup (i), preregistered with part 6: M1 (unlike share 1, like 1/2) combined with lambda S2, lambda in {1/4, 1/2}; the two shifts add on the Z step (M1 +3.41 MeV, S2 +7.22 lambda MeV). P35: the combinations that reach 80-120 % of the shortfall (M1 + 1/4 S2 about 85 %, M1 + 1/2 S2 about 116 %) have parent binding error above 20 % because M1 alone costs 31 %. Backup (ii), S2 on the z_D^(n_t/n_e) edge-share route, is PR 13745's addendum 4 (2.13 to 1.44 and 4.61 to 1.34 percent at A >= 91); I do not have that route's per-nuclide code, so it is cited, not re-run.

### Part 6 result (run 2026-12-12; witnesses beta-symmetry-lambda-map.witness.json and beta-symmetry-lambda-map-m1.witness.json)
| Candidate | Z-step gain (MeV) | fraction of 6.07 | beta median | parent binding err (committed 5.84 %) | parent err, A >= 91 (643 transitions' parents) |
|---|---|---|---|---|---|
| committed | 0 | 0 | 1.2208 | 5.84 % | n/a |
| 1/4 S2 | 1.81 | 0.30 | 0.951 | 6.83 % | 5.32 % |
| 1/2 S2 | 3.61 | 0.60 | 0.757 | 7.93 % | 6.65 % |
| 3/4 S2 | 5.42 | 0.89 | 0.530 | 9.15 % | 7.99 % |
| 1 S2 | 7.22 | 1.19 | 0.442 | 10.53 % | 9.33 % |
| M1 + 1/4 S2 | 5.22 | 0.86 | 0.846 | 29.7 % | not computed |
| M1 + 1/2 S2 | 7.02 | 1.16 | 0.653 | 28.3 % | not computed |
P32 confirmed (gain is lambda times 7.22 MeV). P33 confirmed (parent error monotone in lambda, 7.93 % at 1/2). P34 confirmed: no lambda has both a median below 0.9 and a parent error within 10 % of committed (6.42 %): 1/4 has parent 6.83 % and median 0.951; 1/2 has median 0.757 and parent 7.93 %. P35 confirmed: the M1 combinations reach 86 % and 116 % of the shortfall but carry a parent error near 29 %.
Reading (scope a): the trade-off is smooth and monotone. Every 1/4 of the derived D^2 term buys about 1.8 MeV of Z-step gain and a drop of the composite median by 0.17 to 0.31, and costs about 1.0 to 1.4 percentage points of parent binding error (about 1.0 at A >= 91; the part below 91 drives the rest). The cost on heavy nuclei is the smaller one (5.3 % at lambda 1/4 is below the committed total; the A >= 91 committed figure was not measured here, so I do not claim an improvement). No simple fraction of S2 closes the offset without a level penalty, so a level-correct D/A-tracking gain still needs a structural change in the budget (the cells' constant per-step gain), not an added term. Backup (ii) is PR 13745's addendum 4 and was not re-run. Nothing wired.

## Part 7: level re-anchor, options (a), (b), (c) for the model-structure card (preregistered 2026-12-12, before the run; coordinator request)

Option (c) (carry S2 as a Conditional comparison column, model untouched) is parts 4 and 6 as measured. Option (b) (keep the budget, add lambda S2, re-anchor the level) is probed here: the per-nucleon level constant c is the one thing that needs an anchor; I take it as the mean signed parent error per nucleon over the 1009 parents, which is a ONE-PARAMETER FIT to AME and is reported only to show the best level the term could reach, not as a candidate (a derived volume coefficient would replace it). Subtracting c*A at fixed A cancels in Q, so the Z-step gain and the beta median equal part 6 exactly; only the parent binding error changes. Option (a) (change the cells' per-step gain so the sum tracks D/A) has the same Z-step and beta columns as (b) by construction if it reproduces lambda S2, and differs in blast radius (it changes the committed strong budget for all 2542 nuclides, not an added term); I did not invent a cell-level rule, because any such rule not derived from the cell geometry is a new fit, so (a) is costed qualitatively only.
Predictions: P36 the re-anchored parent error at lambda = 1 is below the committed 5.84 % (the cost of S2 is mostly a level shift); P37 the re-anchored parent error at A >= 91 at lambda = 1 is below 5 %; P38 the signed mean parent error per nucleon of the committed model is below 0.5 MeV in absolute value. Falsified if P36 or P37 fails.

### Part 7 result (run 2026-12-12; witness beta-symmetry-reanchor.witness.json)
Committed signed mean parent error is -0.419 MeV per nucleon (B_pred below AME on average). Level constant c is the one-parameter fit described above (labelled FIT, not a candidate). Parent binding mean relative error after re-anchoring by c:
| lambda | c (MeV per nucleon) | parent err, all 1009 parents | parent err, A >= 91 |
|---|---|---|---|
| 0 (committed, re-anchored) | -0.419 | 3.33 % | 2.02 % |
| 1/4 | -0.527 | 2.91 % | 1.81 % |
| 1/2 | -0.636 | 2.51 % | 1.62 % |
| 3/4 | -0.745 | 2.17 % | 1.49 % |
| 1 | -0.853 | 1.94 % | 1.42 % |
P36, P37 and P38 confirmed (P36 against the un-anchored 5.84 %; the fair comparison is the re-anchored committed model, 3.33 %, which S2 also beats at every lambda). Reading (scope a): once the level is allowed one free constant, adding the derived D^2 term improves BOTH the Z-step gain (119 % of the shortfall, median 1.22 to 0.44) and the parent binding error (3.33 % to 1.94 %), so the shape, not just the Z step, favours the term; its un-anchored cost (10.5 %) is a level constant of 0.85 MeV per nucleon versus the committed 0.42. That constant is a volume-coefficient-sized quantity; a derived volume anchor would remove the fit, and none is on record in this probe. Nothing wired.

## Part 8: a derived level anchor for option (b) (preregistered 2026-12-12, before the run; coordinator request)

Literature first: the liquid-drop expansion separates a volume term a_V A from the symmetry term a_sym (N-Z)^2/A (Weizsaecker 1935; Bethe and Bacher 1936); in that expansion the volume coefficient is defined at N = Z with no symmetry term, so adding a symmetry term and keeping the same volume term lowers the mean level by the mean of the term. Corpus side: the committed strong budget is a derived volume-plus-surface-like budget with a measured signed mean error of -0.419 MeV per nucleon; part 7 showed the fitted level constant for lambda S2 equals -0.419 - lambda * 0.434, i.e. the committed level plus exactly the mean per-nucleon value of lambda S2 over the parents (an identity: c_lambda = c_0 + lambda mean(S2/A)).
Hence a level-neutral construction needs no AME fit: LN(lambda) = lambda (S2 - A mean_pop(S2/A)), where mean_pop is the arithmetic mean of S2/A over a population fixed by the chart, not by the target. Two populations, fixed in advance: all nuclides with a B_pred row and A >= 2 (chart mean), and the 1009 beta parents.
Predictions: P39 the level-neutral lambda = 1 term has a parent binding error below the committed 5.84 % (it equals the part 7 re-anchored 1.94 % plus the committed offset: roughly the committed error with its own level kept, not the re-anchored one); P40 the Z-step gain and beta median are exactly those of part 6 (the level cancels in Q). Falsified if P39 fails. Caveat stated in advance: the construction is population-dependent (a chart mean), so it is a re-anchor on the chart, not a derived volume coefficient; a derived coefficient would be a closed form in the cells, which I do not have.

### Part 8 result (run 2026-12-12; witness beta-symmetry-level-neutral.witness.json)
| Level-neutral lambda S2 | mean mu (MeV per nucleon) | parent err | parent err A >= 91 |
|---|---|---|---|
| chart mean, lambda 1/2 | -0.331 | 5.99 % | 4.62 % |
| chart mean, lambda 1 | -0.331 | 6.44 % | 5.26 % |
| parents mean, lambda 1/2 | -0.434 | 5.40 % | 4.00 % |
| parents mean, lambda 1 | -0.434 | 5.18 % | 4.00 % |
(committed 5.84 %.) P39 holds only under the parents-mean population (5.18 %, 5.40 %) and FAILS under the chart mean (6.44 %, 5.99 %): the anchor depends on which population defines the level, so the construction is a re-anchor on a chosen set, not a derived volume coefficient, exactly the caveat stated beforehand. P40 holds by construction. No derived volume anchor was found; a closed form in the cell geometry for the level is what is missing.

## Part 9: derivation attempt for option (a): does a charge-independent (random-mixing) placement make the cells' gain track D/A? (preregistered 2026-12-12, before the run)

Geometry: a face (triangle) counts if it holds one or two protons, so for protons placed at random with fraction p = min(Z,N)/A the mixed-face fraction is 1 - p^3 - (1-p)^3 = 3p(1-p) = (3/4)(1 - D^2/A^2): quadratic in D/A, and its Z step is proportional to 3D/A^2, i.e. it tracks D/A. Tetrahedra with exactly two protons: 6 p^2 (1-p)^2, again a function of p(1-p). So a random-mixing placement would give cells(A,Z) ~ cells(A, N=Z) * 4p(1-p) to first order in the faces. The committed placement is not random: protons fill the p_pref ordering (clustered), so the mixed-face count is a cluster boundary.
Test (even A only; N = Z cell value computed by the same evaluator at Z = A/2): compare the committed cells' Z step with cref * Delta[4 p(1-p)] by mean, Spearman and through-origin slope. P41: the committed cells step has Spearman below 0.5 against the random-mixing form (the clustered placement, not the geometry of the cells, is what removes the D/A tracking). P42: the random-mixing form's mean step is within a factor 2 of the committed 7.0 MeV (the order of magnitude is right). Falsified if P41 fails. If P41 holds, the rule for (a) is not a cell-rule change but a placement-convention change (charge-independent mixing), a different decision for the owner; it is only a diagnostic here.

### Part 9 result (run 2026-12-12; witness beta-cells-random-mixing.witness.json)
508 even-A transitions. Committed cells Z step: mean 6.97 MeV. Random-mixing form cref * Delta[4 p (1-p)]: mean 4.44 MeV, Spearman against the committed step 0.183, through-origin slope 1.50.
P41 confirmed (0.18 < 0.5); P42 confirmed (4.44 vs 6.97 MeV, a factor 1.57).
Reading (scope a, derivation attempt, not a derivation): the geometry does supply a D/A-tracking rule for the cells: with charge-independent mixing the mixed-face and two-proton-tetrahedron counts are functions of p(1-p), quadratic in D/A, with the right order of magnitude (4.4 vs 7.0 MeV per step). The committed model does not follow it because of its placement convention (protons fill the p_pref ordering, so the mixed faces are a cluster boundary), not because of the cell weights. So option (a) reduces to a placement-convention question (clustered p_pref ordering versus charge-independent mixing), which is a different and smaller decision than rewriting the cell rule; it is not tested as a model here (it would need the committed evaluator re-run with a mixed placement, a model change). Nothing wired.

## Part 10: charge-independent mixed placement as a comparison column (preregistered 2026-12-12, before the run; coordinator request)

Probe only: the committed evaluator, model and witnesses are untouched. The strong contact budget (share 1/2, mirror rule z_lab = min(Z,N), same edge/face/tetrahedron/hinge counting and weights) is re-evaluated with the z_lab protons placed charge-independently instead of on the p_pref sublattice ordering. Coulomb and shell are NOT re-placed (they keep the committed values), so only the strong part changes; this is stated so the parent binding column reads as a strong-placement test, not a full model.
Placements (zero fit, fixed now): primary = equidistributed: proton k sits at site index floor((k + 1/2) A / z_lab) in the committed FCC shell ordering (deterministic, no random draw). Robustness arm = one seeded random permutation (seed 12345). A sanity check re-derives the committed clustered value with the same code path and must equal strong_contact_budget_mev exactly.
Columns for clustered vs mixed: mean strong Z-step gain (MeV), share of the 6.07 MeV shortfall, composite beta median and mean over the 1009 transitions, parent binding mean relative error (all, and A >= 91), Spearman of the strong Z step against the D^2 step.
Predictions: P43 the mixed placement does NOT close the shortfall: its mean strong Z-step gain is below the committed 7.73 MeV (part 9's random-mixing form gave 4.44 MeV for the cells against 6.97). P44 mixed parent binding error is worse than the committed 5.84 % (many more mixed faces at every Z, so a different level, not a tuned one). P45 the Spearman of the mixed strong Z step against the D^2 step is above 0.5 (the geometry does track D/A once the clustering is removed). Falsified if P43 fails (then mixing is a lead) or P45 fails (then the p(1-p) argument of part 9 does not carry to the lattice). A level constant is not applied anywhere; the question asked is whether the shortfall closes without one.

### Part 10 result (run 2026-12-12 after the preregistration commit ff721e3; witnesses beta-mixed-placement-equi.witness.json and beta-mixed-placement-rand.witness.json)
The clustered replica equals strong_contact_budget_mev exactly (sanity assertions passed). The "share_of_shortfall" field in the witnesses is mean step / 6.07 and is NOT the closure fraction; the meaningful comparison is the strong Z-step gain against the 13.79 MeV needed.
| Placement | Strong Z-step gain (MeV) | of 13.79 needed | Beta median | Beta mean | Parent err (all) | Parent err A >= 91 | Spearman vs D^2 step |
|---|---|---|---|---|---|---|---|
| clustered p_pref (committed) | 7.73 | 56 % | 1.221 | 3.81 | 5.84 % | 4.02 % | 0.14 |
| mixed, equidistributed | 5.05 | 37 % | 4.844 | 27.3 | 22.2 % | 22.7 % | 0.10 |
| mixed, seeded random | 3.56 | 26 % | 2.050 | 7.83 | 25.0 % | 25.6 % | 0.14 |
P43 confirmed (5.05 and 3.56 are below 7.73); P44 confirmed (22 to 25 % against 5.84 %); P45 FALSIFIED (Spearman 0.10 and 0.14, not above 0.5).
Reading (scope a, one placement family tested, no level constant): a charge-independent mixed placement does not close the shortfall; it lowers the Z-step gain, raises the beta median from 1.22 to 2.05 to 4.84 and the parent error from 5.84 % to 22 to 25 % (a large overbinding level from many more mixed faces). The part 9 p(1-p) argument predicted the right form on an idealised random mixture but does not carry to the actual lattice: the discrete face and tetrahedron counts at fixed A do not give a Z step that tracks D^2 under either mixed placement. Option (a) as a placement-convention change is therefore a negative, not a lead; that closes the part 9 question. Nothing wired.

## Part 11: correct the a_kin constant in parts 4 to 7 and rerun at the production value (preregistered 2026-12-12, before the run; coordinator request)

Finding before any run: parts 4 to 7 used a_kin = (1/6)(3 pi^2/4)^(2/3) m_pi^2/m_p = 13.1426 MeV (the lambdabar_pi Weyl arm). ACCURACY A16 and the Lean file PauliKineticSymmetryShape name 11.6732 MeV (eps_F/3 at r0^FCC, witness tf-cg-half-twist-k2-ladder-unification) as the production prefactor. The two differ by 12.8 %. The probes' S2 amplitude is linear in a_kin, so the Z-step gain scales exactly by 11.6732/13.1426 = 0.8882.
Rerun: the lambda probe (lambda = 1 and 1/2), the reanchor probe and the level-neutral probe with a_kin = 11.6732 MeV (read from the corpus witness if present, otherwise the value in the Lean file), nothing else changed. The old 13.1426 numbers stay in their witnesses and are labelled as the Weyl-arm values.
Predictions: P46 the lambda = 1 Z-step gain at 11.6732 is 6.41 MeV (+/- 0.02), 105.6 % of the 6.07 MeV shortfall (7.22 x 0.8882). P47 the beta median at lambda = 1 is within 0.05 of the 13.1426 value in absolute terms (0.44). P48 the parent error with the anchored level constant stays below 2.5 %.

### Part 11 result (run 2026-12-12 after preregistration commit 4c324f8; witnesses *-akin11p6732.witness.json, probes *_akin_probe.py, which differ from the originals only in the a_kin line and the witness name)
Production prefactor a_kin = 11.6732 MeV (ACCURACY A16). Parts 4 to 7 used 13.1426 MeV (Weyl arm); those witnesses stay as written and are labelled Weyl-arm.
| Quantity | 13.1426 (Weyl arm, parts 4-7) | 11.6732 (A16 production) |
|---|---|---|
| S2 lambda = 1: Z-step gain, of 6.07 shortfall | 7.22 MeV, 119 % | 6.416 MeV, 105.7 % |
| S2 lambda = 1: beta median | 0.44 | 0.456 |
| S2 lambda = 1: parent error un-anchored (all / A >= 91) | 10.5 % / 9.3 % | 9.91 % / 8.73 % |
| S2 lambda = 1: parent error with fitted level constant (all / A >= 91) | 1.94 % / 1.42 % | 2.03 % / 1.44 % (constant -0.805 MeV per nucleon) |
| S2 lambda = 1/2: Z-step gain, beta median | 3.61 MeV, 0.757 | 3.21 MeV, 0.810 |
| level-neutral, parents-mean anchor lambda = 1 (parent error) | 5.18 % | 5.20 % (mu -0.386 MeV per nucleon) |
P46 confirmed (6.416 MeV, 105.7 %); P47 confirmed (0.456 against 0.44); P48 confirmed (2.03 %). Reading (scope a): the constant only rescales the amplitude, the conclusions of parts 4 to 7 are unchanged, and at the production a_kin the derived D^2 half supplies about the whole 6.07 MeV shortfall (106 %) rather than 119 %. Part 7 remains a labelled one-parameter fit.

## Part 12: option (b) combined with the screened corpus replacement R7 of PR 13722 (preregistered 2026-12-12, before the run; coordinator request)
Input: the per-nuclide table data.per_nuclide_R7.rows of PR 13722 (witness su4-casimir-cusp-replacement.witness.json, 1336 nuclides, signed change dB_R7 of the model parent binding, a_kin 11.673213, zero where the A chain has fewer than 4 members). Comparison columns only; nothing wired; the level constant is the same labelled one-parameter fit as part 7 (mean signed residual per nucleon over the beta parents), and stays out of any scored column.
Parent binding error (mean relative, all and A >= 91) for: committed; committed + level constant (3.33 % in part 7); R7; R7 + level constant. The beta median is level-independent (parent and daughter share A, so the constant cancels in Q) and stays at the R7 value, which I check by recomputing it from the table.
Predictions: P49 R7 alone raises the parent error above the committed 5.84 % (the 13722 report: binding median 4.33 % to 5.08 %). P50 R7 plus the level constant brings the parent error below 3.33 % (the committed-plus-constant value). P51 the beta median recomputed from the table with the committed dqn matches the 13722 value 0.433 within 0.01.

### Part 12 result (run 2026-12-12 after preregistration commit 6f9ef5d; probe beta_r7_level_probe.py, witness beta-r7-level.witness.json; R7 table read from PR 13722 at 87ab8e1)
Mean relative parent binding error over the beta parents (the committed and the committed-plus-constant rows reproduce parts 1 and 7):
| Column | all | A >= 91 | level constant (MeV per nucleon) |
|---|---|---|---|
| committed | 5.84 % | 4.02 % | none |
| committed + level constant (part 7) | 3.33 % | 2.02 % | -0.419 |
| R7 | 7.67 % | 5.26 % | none |
| R7 + level constant | 3.09 % | 2.36 % | -0.600 |
Beta median: committed 1.221, R7 0.433 (matches 13722). The level constant cancels in Q (parent and daughter share A), so combining it with R7 leaves the beta median at 0.433.
P49, P50, P51 confirmed. Note the 13722 report quotes the binding MEDIAN (4.33 % to 5.08 %); the mean error here is higher (7.67 %) because the R7 tail is longer. Reading (scope a): with a level constant R7 reaches 3.09 % parent error against 3.33 % for the committed model, so the replacement keeps the beta gain (122 % to 43 %) and does not cost parent binding once the level is anchored, but A >= 91 gets worse (2.36 % against 2.02 %) and the constant remains a one-parameter fit. A derived volume anchor is still the missing step. Nothing wired.

## Part 13: where does the per-nucleon level come from, and how does part 12 scale with A (preregistered 2026-12-12, before the run; coordinator request)
Literature first: docs/audits/2026-12-04-binding-error-anatomy.md already records the liquid-drop decomposition (Weizsacker 1935 and Bethe-Bacher 1936: volume a_V about 15.8, surface a_S about 18.3, Coulomb a_C about 0.71, asymmetry, pairing; in the Bethe-Weizsacker form a per-nucleon level offset is the volume coefficient, and a term varying as A^(-1/3) per nucleon is the surface coefficient), and that the production Coulomb is about 10x too weak, masked by a strong part that is also short. library/arxiv-nucl-th-0507033v2 discusses the mass-formula composition. So a constant per-nucleon residual is, in liquid-drop language, a volume-coefficient mismatch, and an A^(-1/3) trend in the residual per nucleon is a surface-coefficient mismatch.
Identity (exact, checked in the run): the R7 level constant equals the committed constant plus the mean of dB_R7/A over the beta parents, because R7 shifts each parent by dB_R7. So the replaced isospin part changes the level by a known amount; what needs deriving is the committed model's own bulk offset (-0.419 MeV per nucleon).
Run (no model change, zero fit in any scored column): (i) A-band table of the part 12 columns (committed, committed + constant, R7, R7 + constant): parent mean relative error and mean signed residual per nucleon (MeV), bands A < 40, 40-90, 91-150, 151-220, > 220, with counts. (ii) A labelled DIAGNOSTIC two-term decomposition of the signed residual per nucleon over the parents, r(A) = alpha + beta A^(-1/3), for the committed and R7 columns (ordinary least squares, reported as a diagnostic of what kind of mismatch the level is, never as a candidate anchor, never in a scored column). (iii) Whether alpha, beta have a closed form from corpus quantities is NOT tested by a search; I only compare them to the corpus numbers already published (a_kin, kappa, the liquid-drop magnitudes above) and say whether any agreement is within 10 %.
Predictions: P52 the signed residual per nucleon of the R7 column varies across bands by more than 0.3 MeV (the level is not a constant). P53 the heavy cost of part 12 is explicit: R7 + constant has a larger parent error than committed + constant in the A > 150 bands. P54 beta (the A^(-1/3) coefficient) is positive and significant: the residual per nucleon is more negative at small A (the committed model overbinds light nuclei per nucleon more), i.e. surface-like. If P52 fails the level is a pure volume offset and the derivation target is a single number.

### Part 13 result (run 2026-12-12 after preregistration commit e4fabda; probe beta_level_anatomy_probe.py, witness beta-level-anatomy.witness.json)
Identity holds exactly: R7 level constant -0.59994 = committed -0.41888 + mean(dB_R7/A) = -0.18106 MeV per nucleon.
| A band (n) | committed err | committed + const | R7 err | R7 + const | committed signed per nucleon | R7 signed per nucleon |
|---|---|---|---|---|---|---|
| < 40 (127) | 9.68 % | 9.07 % | 15.7 % | 6.88 % | -0.255 | -0.988 |
| 40-90 (239) | 8.68 % | 3.82 % | 9.88 % | 3.03 % | -0.742 | -0.840 |
| 91-150 (350) | 5.10 % | 1.37 % | 6.50 % | 1.13 % | -0.430 | -0.546 |
| 151-220 (204) | 3.57 % | 1.86 % | 4.29 % | 3.20 % | -0.287 | -0.344 |
| > 220 (89) | 0.84 % | 4.95 % | 2.62 % | 5.29 % | -0.043 | -0.199 |
Labelled diagnostic two-term decomposition of the signed residual per nucleon, alpha + beta A^(-1/3): committed alpha -0.350, beta -0.308 (parent error 3.29 %); R7 alpha +0.320, beta -4.093 (parent error 1.64 %), against 3.09 % for the one-constant fit.
P52 confirmed (R7 band spread 0.79 MeV per nucleon). P53 confirmed (R7 + constant worse than committed + constant in 151-220: 3.20 % against 1.86 %, and > 220: 5.29 % against 4.95 %). P54 as numerically stated (beta positive) is FALSIFIED: beta is negative. My preregistration sentence contradicted itself (the prose said "more negative at small A", which is a negative beta); the prose reading holds, the stated sign did not, and I record the failure as the number.
Reading (scope a, diagnostic fits, not a derivation): the "level" is not a volume offset. The R7 residual per nucleon is a surface-like term, -4.09 A^(-1/3) per nucleon (-4.09 A^(2/3) MeV in total, about 22 % of the liquid-drop surface coefficient 18.3 MeV in the audit above) plus a small volume offset +0.32 MeV per nucleon (2 % of a_V = 15.8). Neither is within 10 % of a corpus number I compared (a_kin, kappa, a_V, a_S), so no closed form for the anchor is found here. A single constant also cannot be a model change: it makes the heaviest band worse (committed alone 0.84 % at A > 220, 4.95 % with the constant). The derivation target is therefore a surface-coefficient mismatch of the strong cells (the model's surface cost is too large by about 4 MeV per A^(2/3) after R7), which the bulk cell counts cannot supply by themselves. Nothing wired.

## Part 14: do the committed cells' boundary counts carry the A^(-1/3) surface term, and how large is it against the part 13 mismatch (preregistered 2026-12-12, before the run; coordinator request)
Data: edge-counts-per-nuclide.json (committed FCC complex, n_pn and n_like edge counts for 1336 parents and daughters, b_unlike 2.2783 and b_like in the file). This tests the EDGES only; faces, tetrahedra and hinges (91 % of the Z-step gain) have no per-nuclide counts in any witness, so a negative or partial result here does not speak for them, and I say so in the result. Strong edge energy: E_edge = (1/2)(b_unlike n_pn + b_like n_like) (committed share 1/2).
Run (all arithmetic, zero fit in scored columns; the regressions are labelled diagnostics): over nuclides with A >= 20, ordinary least squares of (i) total edges per nucleon, and (ii) E_edge per nucleon, on [1, A^(-1/3)], giving bulk c0, e0 and surface c1, e1 (MeV per nucleon times A^(1/3)). Then r = 4.09 / |e1|, the part 13 R7 surface mismatch as a fraction of the edge surface term. Also report the same fit on A bands to see whether the form is stable.
Corpus numbers for comparison (not fitted): liquid-drop surface coefficient a_S about 18.3 MeV and volume a_V about 15.8 MeV (docs/audits/2026-12-04-binding-error-anatomy.md); the strong-deficit thread's declining strong-part ratio 1.093 to 1.026 (PR 13745), compared only by form.
Predictions: P55 edges per nucleon follow bulk plus surface: R^2 of (i) above 0.95. P56 the edge energy surface coefficient e1 is negative and |e1| is within a factor 2 of a_S (9.2 to 36.6 MeV). P57 r = 4.09/|e1| is below 0.5 (the part 13 mismatch is a partial correction to a surface term the cells do carry, not the whole surface term).

### Part 14 result (run 2026-12-12 after preregistration commit 8464763; probe beta_edge_surface_probe.py, witness beta-edge-surface.witness.json)
1285 nuclides with A >= 20. Edges per nucleon = 5.94 - 7.62 A^(-1/3) (R^2 0.992): the bulk is 5.94, close to the FCC value 6 (coordination 12, two ends per edge). Strong edge energy per nucleon (share 1/2) = 6.19 - 7.91 A^(-1/3) MeV (R^2 0.991). By band the surface coefficient is -7.89 (A 20-90), -8.87 (91-150), -7.04 (>150), R^2 0.98, 0.88, 0.89.
P55 confirmed (0.992). P56 FALSIFIED: |e1| = 7.91 MeV, below the window 9.15 to 36.6 (a factor 2.3 below a_S = 18.3). P57 FALSIFIED narrowly: r = 4.09 / 7.91 = 0.518, not below 0.5.
Reading (scope a; edges only, the faces, tetrahedra and hinges have no per-nucleon counts in any witness, so they are not tested and the cells give 91 % of the Z-step gain): the committed edge counts DO carry the A^(-1/3) surface form with the right bulk (6 edges per nucleon), and the part 13 residual's surface term (-4.09, same sign convention as the edge deficit) is about half (0.52) of the edge surface deficit itself. So the mismatch is plausibly the model's boundary deficit being about 50 % too large, not an absent term. This is a correlation of two fitted coefficients, not a derivation, and the cells' own boundary counts could take the ratio anywhere. A derivation needs the boundary (surface-missing neighbour) counts of faces, tetrahedra and hinges per nuclide, which the evaluator can emit; that is the next computation, not done here. Nothing wired.

## Part 15: do the face, tetrahedron and hinge boundary counts carry the surface term, and how big is the total strong surface term against the part 13 mismatch (preregistered 2026-12-12; emission committed first in a separate commit, analysis values not yet looked at)
Emission (dump_cell_counts.py, cell-counts-per-nuclide.json): cap sums of the committed complex's faces, tetrahedra and hinges per A, and the mixed-class cap sums per nuclide with the committed mirror rule, same counting as strong_contact_budget_mev. Check run before the commit: the edges from edge-counts-per-nuclide.json at share 1/2 plus the emitted cells reproduce strong_contact_budget_mev at six nuclides (16,8; 20,9; 56,26; 120,50; 150,60; 208,82) to 2e-22 MeV (inline check, not committed; the analysis probe below repeats it as an assertion).
Analysis (diagnostic regressions, no scored column): over the 1285 nuclides with A >= 20, ordinary least squares of each piece of the strong budget per nucleon, edges (share 1/2), faces, tetrahedra, hinges, and their sum, on [1, A^(-1/3)], reporting bulk x0 and surface x1 (MeV per nucleon times A^(1/3)); then r = 4.0928 / |x1_total| with the part 13 residual surface coefficient.
Predictions (stated before any value is seen): P58 each of the four pieces and the total follows bulk plus surface with R^2 above 0.95. P59 the total strong surface coefficient |x1_total| lies within a factor 2 of a_S = 18.3 MeV (9.15 to 36.6), now that the cells are included. P60 r = 4.09 / |x1_total| is below 0.3, i.e. the part 13 mismatch is a minor fraction of the full strong surface term (the edges alone gave 0.52). P61 the cells' surface coefficients are negative like the edges' (a boundary deficit), and the sign of the sum is negative.
Scope: counts are of the committed complex; no model change. A closed form for the surface mismatch is not claimed; this only decides whether the boundary counts of all four cell types carry the A^(-1/3) form and how large it is.

### Part 15 result (run 2026-12-12 after preregistration commit dc5389e; emission cc08379; probe beta_cell_surface_probe.py, witness beta-cell-surface.witness.json)
The probe reproduces strong_contact_budget_mev from edges plus the emitted cells (max difference 2e-22 MeV, asserted at six nuclides). 1285 nuclides with A >= 20. Strong budget per nucleon, bulk + surface x A^(-1/3), with R^2:
| Piece | bulk (MeV per nucleon) | surface (MeV x A^(1/3)) | R^2 |
|---|---|---|---|
| edges (share 1/2) | 6.193 | -7.907 | 0.991 |
| faces (mixed) | 4.947 | -4.305 | 0.746 |
| tetrahedra (2 protons) | 1.308 | -1.660 | 0.598 |
| hinges | 0.389 | -0.861 | 0.880 |
| total strong | 12.838 | -14.732 | 0.921 |
r = 4.0928 / 14.732 = 0.278.
P58 FALSIFIED (R^2 0.75, 0.60, 0.88 for faces, tetrahedra, hinges; total 0.92): the mixed-class cell counts depend on Z through the proton placement, not only on A, so a one-variable A^(-1/3) form leaves composition scatter. P59 confirmed (|x1| 14.73 inside 9.15 to 36.6). P60 confirmed (0.278 below 0.3, marginal). P61 confirmed (all four surface coefficients and the total are negative).
Reading (scope a; diagnostic regressions, no derivation): the full strong budget carries a boundary deficit of -14.7 A^(2/3) MeV against a bulk of 12.8 A MeV, ratio 1.15, the same ratio as the liquid-drop a_S / a_V = 18.3 / 15.8 = 1.16. That is a descriptive coincidence of two numbers, not evidence of a derivation (the strong part excludes Coulomb and the asymmetry, and the fit form has R^2 0.92). The part 13 residual surface mismatch is about 28 % of this surface term (52 % of the edge part alone), so the committed strong surface term is plausibly too large by a quarter to a half, with the exact fraction unsettled because the cells' Z dependence blurs the A form. Which cell type carries the excess is not separable here: the pieces' surface coefficients are -7.9, -4.3, -1.7, -0.9 and the mismatch 4.1 is below the edge term alone. Nothing wired.
