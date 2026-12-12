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
