---
# qou-e1uf
$schema: bean/1.0.0
title: 'Constructive 6: moments and q-CLT as combinatorial identities'
status: completed
type: task
priority: low
tags:
    - constructive
created_at: 2026-11-27T14:50:13Z
updated_at: 2026-12-22T20:35:00Z
parent: qou-dk7p
---

Doc item 6. 26 files (QClt, Stieltjes, FrechetShohat, Plancherel asymptotics). Options 6.1 Touchard-Riordan pair-partition moments, RSK counts (recommended); 6.2 finite-n only; 6.3 leave.

2026-11-27 (qou#9747, 84dd6045d): exact probe — for tr_M(S_n^k) under convention D (U_q(sl2) quantum trace, product state), m4/m2^2 -> 3 exactly at q=11/10,3/2,2; pinned q-Gaussian 2+q fails for q != 1 (classical CLT by locality + Markov). Also: QCltCut.momentSequence is a FREE field, class trivially instantiable — must be tied to tr_M(S_n^k) before it means anything. Audit docs/audits/2026-11-27-qclt-fourth-moment-classical.md. Stays open.

2026-11-27: QCltCut restated on PR #9747 (commit 0714e7fb8): moments from a tracial state + sum; q_eq_one_of_fourth_limit proved (classical 4th moment forces q=1); ClassicalClt = q=1 member. Bridge from QCltNonCommutative removed. OPEN: ClassicalClt instance for tr_M (needs general-n Markov trace; proposed cumulant/formal-group route). Stays open.

2026-11-27: PR #9817 (Hecke thread) adds a general-n Markov trace = U_q(sl2) spin-chain quantum trace over any field; use it as the state for the tr_M ClassicalClt instance.

2026-11-27: step 1 landed (bcdc06363, QCltMarkovSecondMoment.lean): tau(S_n^2)=n(δε−ε²) for every MarkovTower; secondMoment_converges. Next: step 2 cluster factorisation (needs a shift map TL_k→TL_{k+m} or the concrete spin chain of PR #9817), step 3 pair count, step 4 remainder bound with [Archimedean K], step 5 instance.

## 2026-12-03 — triage (dk7p dispatch)
Class: formalize-first work, now unblocked; not done this session. The qc3e chain on main gives every ingredient for the ClassicalClt (QCltCut K A 1) instance for tr_M: kap_affine (κ_r(S_n) = n c_r + d_r), mom_two / the variance n(δε − ε²), and the moment–cumulant recursion kap. Remaining step (algebraic, over an ordered field): m_{2k}(S_n)/n^k → (2k−1)!!·v^k as a ConvergesTo cut. This holds because m_{2k} is eventually a polynomial in n of degree ≤ k whose leading coefficient comes only from pair partitions. Estimate: one Lean file of ~300–500 lines. Do not close until the instance exists. PR #10949 (qou-4r7y) gives the analytic counterpart: the log-mgf density.


2026-12-05: step 2 proved in Lean for every MarkovTower δ ε (tau_S_four, QOU/Observations/QCltMarkovFourthMoment.lean, PR 11728, commit a27f949c61d). Constant 2v at δε = 1. Next: k ≥ 3 moments, then the ClassicalClt instance over an Archimedean field.

_2026-12-22T14:26:24Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Steps 3 to 5 proved in Lean, not yet in a PR (patch: /mnt/project-files/open-conjectures-lane/markov-trace-clt.patch). `mom_convergesTo_gaussian`: for every Markov trace on the Temperley-Lieb tower over an Archimedean ordered field and every k, tau(S_n^(2k))/n^k tends, as a located cut, to v^k (2k-1)!!, v = delta*eps - eps^2. `markovClassicalClt` is the element of `ClassicalClt` on the colimit TL_infinity, for v nonzero. The algebra is in the new `QOU/Core/CumulantGaussianLimit.lean`, over an ordered commutative ring. Axioms propext, Classical.choice, Quot.sound; all 104 downstream modules rebuilt. Needs an owner card before a PR; it goes on the lane branch after #17306 merges.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:29:58Z 2026-12-22, DR-1843). PR #17444 is open and with the merge steward; complete this bean when it merges. The paper page itself is unchanged there, because PR #14979 had replaced the conjecture by prop:haploid-aether-q-system; the counterexample proposition follows in its own PR (card tap 17:55:13Z).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17444 merged to main (826917c19c, 2026-12-22). Done.
