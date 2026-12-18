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
