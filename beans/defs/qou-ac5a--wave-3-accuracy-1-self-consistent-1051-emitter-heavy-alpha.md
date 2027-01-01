---
# qou-ac5a
$schema: bean/1.0.0
title: 'Wave-3 Accuracy 1 — Self-consistent 1,051-emitter heavy α-decay Q_α on #13272 radial-star B★(Z,N) & Fröman quadrupole-deformed prolate actinide WKB barrier thinning (222Rn, 226Ra, 238U)'
status: completed
type: task
priority: high
created_at: 2026-12-09T00:40:04Z
updated_at: 2027-01-01T23:25:00Z
parent: qou-10v9
---

Owner-approved Wave-3 Accuracy 1 under `qou-10v9` (assigned to `Slot 04` `ws17`): derive and evaluate self-consistent `1,051`-emitter heavy $\alpha$-decay $Q_\alpha$ on `#13272` radial-star $B^\star(Z,N)$ together with Fröman quadrupole-deformed prolate actinide WKB barrier thinning (${}^{222}\mathrm{Rn}, {}^{226}\mathrm{Ra}, {}^{238}\mathrm{U}$), addressing `ACCURACY.md` Table 3.5a–b (`192.4% / 320.3%` median $Q_\alpha$ & `seniority_cannot_close_barrier_excess`), strictly zero-fit.

- 2026-12-09T01:45Z (merge-steward): Completed Wave-3 Accuracy 1 (QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean + 1,051-emitter exothermic Q_alpha*: 274/1,051 -> 1,047/1,051 [99.62%], 208Pb alpha-stable, 212Po -2.84%, |delta Delta B| 7.88 -> 3.073 MeV; zero-fit Lambda_FCC quadrupole + closed-form 1F1 Froman prolate WKB unblocking 222Rn, 226Ra, 238U and cutting 24-order-of-magnitude cohort 0.3421 / 0.3090 dex -> 0.1248 mean / 0.1400 median dex, 238U -0.0261 dex = 6.2%; 12/12 strangler ratchets clean) and landed on origin/main via PR #13275 (ee3b94f8b11fdb3ee9b530e5fa626f5b5bcb8a47 -> a7aef8ad3653ea7803241fd23ec9b586e8699f4e).

2027-01-01 (thread "Settle the Coulomb lattice conjectures"), branch claude/nuclear-geometry-choices-2027-01-01, no PR until the owner taps: the polar placement needs a distance bound (prop:polar-placement-needs-bound, Lean). The code has the bound 135, which the page did not state; beta_2 at A = 234 is 0.154 at bound 99, 0.289 at 135 and 1.218 with no bound. Deriving the bound is open.

2027-01-01: merged in https://github.com/litlfred/qou/pull/22614. The open questions moved to qou-pb35 and qou-li6s.
