---
name: markov-integrability-lens
description: 2026-12-04 Markov/integrability/transfer-matrix lens for QOU gaps; results on PR 11253 (E0 negative, C1 twist = Bernoulli(rho_D))
metadata:
  type: project
---
Thread "Find Markov and integrability tools for QOU gaps" (2026-12-04). Survey /mnt/project-files/markov-integrability-lens/survey.md; PR #11253 (branch claude/project-thread-nokpmx), issue #11249, audit docs/audits/2026-12-04-markov-lens-probes.md, Lean QOU/Nuclear/MarkovLensBernoulliTwist.lean.
- Proved: K^{⊗3}/[2]³ twist in C1 = Bernoulli(rho_D) stationary measure; [E,F] is the isospin sign on nucleon weights (open C1 sentence = why restrict to |T3|=1/2); p-p crossing transfer matrix Doob-transforms to chain with stationary Bernoulli(rho_D); n-n/mixed cannot (negative diagonal).
- Negatives (scope a): E0 via currents, spectral gap; C1 susceptibility/flux; gap vs nu_q.
- R4 (r−1)! removal was ALREADY on main (970d06ba8, QCltMarkovTreeGraph); survey missed it. Grep QClt* files, not just one.
- Open bean qou-m1js (W_lambda bond matrix Doob gap → binding connected part, Conditional). See [[strand-tracking-survey]], [[y3-markov-positivity-gap]].
