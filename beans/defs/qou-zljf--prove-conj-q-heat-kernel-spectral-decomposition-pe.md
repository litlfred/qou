---
# qou-zljf
$schema: bean/1.0.0
title: Prove conj:q-heat-kernel-spectral-decomposition (Peter-Weyl decomposition of the q-heat kernel)
status: completed
type: task
priority: normal
created_at: 2026-12-07T19:52:04Z
updated_at: 2026-12-27T16:01:29Z
parent: b9cj
---

Split out of prop:q-heat-kernel-peter-weyl by owner card 2026-12-07 19:18Z (Apply all 18; PR #13096). Missing ingredients named in the statement: the categorical Fourier transform on the Hecke tower, convergence of the Wedderburn sum, and the q-Gaussian identification. Lean: part 2 is QOU.reeb_weight_summand_eq_symInt.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: q-fluid conjectures (card G2).



2026-12-20 (drum thread): finite part proved, uncited, on branch claude/qou-zljf-functional-calculus (b822608dcb5): lean/QOU/Core/IdempotentFunctionalCalculus.lean — mul_idem_of_eq_sum, aeval_eq_sum_of_eq_sum (via twist_projector), truncated_series_eq_sum (divided-power-ready truncated heat series acts blockwise). Next: owner card to split the conjecture into a finite Hecke part (provable now) and an archimedean part.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

2026-12-22: finite part becomes prop:blockwise-functional-calculus (issue #17476). Still open: the archimedean part of the conjecture.

## 2026-12-22 slice merged, claim released
PR #17502 is on main: the finite Hecke part is prop:blockwise-functional-calculus, with proof.
Still open: the archimedean part of the conjecture.



## 2026-12-27 08:18Z claimed
Claimed by 'Derive shell closures and magic numbers': the archimedean part (convergence, the q-Gaussian identification, the Fourier transform).



## 2026-12-27 08:42Z settled: false as written; a corrected form is proved in Lean
1. Weights: at t = 0 the sum with d_λ(q) does not return u₀. Without the weights it solves the heat equation on every H_n(q), uniquely. For fixed n the sum is finite.
2. Convergence: over all partitions of all sizes, for real q > 1 and t > 0, the sum converges absolutely in any Banach space, for blocks up to D^(n²). At t = 0 the blocks of u₀ must themselves be summable. The rate bounds are over ordered commutative rings; only the series use the reals.
3. q-Gaussian: a finite block sum is never C·t^(−n/2). The infinite-tower case is not in Lean.
4. Fourier transform: the empty partition and (2,2) both have spin 0 but different rates, so Rep SU_q(2) is the wrong index.
Two sentences of the interpretation remark are also wrong: the polynomial growth of d_λ, and (1,1) and (2) giving the Gaussian. Paper text is unchanged; the proposed wording (section 5 of docs/audits/2026-12-27-q-heat-kernel-tower.md) goes on the text-fix owner card. Files: QOU/Core/HeckeTowerRates.lean and six modules in QOU/Transcendental/Core/HeckeTowerHeat/. Local commit 21efac3a03; bundle /mnt/project-files/heat-kernel-tower-2026-12-27/batch2.bundle.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
