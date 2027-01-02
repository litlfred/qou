---
# qou-0fgy
$schema: bean/1.0.0
title: 'Least-action principle: every selection rule is the optimiser of the dequantised categorical action (conj:least-action-principle)'
status: todo
type: task
priority: normal
tags:
    - least-action
created_at: 2026-12-20T15:50:00Z
updated_at: 2027-01-02T11:52:00Z
parent: b9cj
targets:
    - 'conj:least-action-principle'
---

Tracking work item for `conj:least-action-principle` (owner card 2026-12-20, "Definition, lemma, conjecture"; issue #16232, PR #16259).

Done when: for each selection rule of families A (word ILPs), B (minimum-action selection) and F (shortest words) of the inventory (project file least-action-2026-12-20/minimisation-inventory.md), either a proof that its optimiser is the optimiser of deg ∘ tr on its feasible set, or a recorded counterexample.

Known: positive words, deg_q tr_M(T_w) = crossing count (511/511 words, length ≤ 8, H₃; not yet proved in general). Mixed words fail (PREREG/RESULTS in the same project folder). The ILP feasible sets (reading-3 positivity) still need rebuilding to test agreement of optimisers.

## 2026-12-23 — thread "Narrow the open N-table derivation gaps" (https://claude.ai/code/session_01Qmmkt5KtPtDigr7KY9h8VB)
Theorem on the photon vertex, thm:photon-vertex-least-action (PR for issue 18371; owner card tap 2026-12-23 "Theorem with the action"): on three strands with exponent sum 0 the dequantised action is -2 on the conjugates of sigma_0 sigma_1^-1 and at least 0 on every other braid. With exponent sum 3 the muon word has action 1 and the electron word 3, so word length and action order these two differently. The conjecture itself stays open.

## 2026-12-29 — no order needed; adelic form (PR #21642, issue #21641)
Owner card "A + B". (A) The degree lemma and max-plus composition now take a positive cone instead of an ordered ring. The order was only the no-cancellation hypothesis. Positive integers form a cone in any char-0 ring (Q_p, C, adeles of Q). (B) New conj:adelic-least-action: least action -v_P(tr) at every non-cancelling place P of Q(q). At infinity this is this conjecture. Untested at finite places. Next test: evaluate the selected positive words' traces at q=0, q^2+1 (Phi_4, a pole of z) and other Phi_n; the least-action-families "roots of unity" items are the natural cases.

## 2026-12-29 (later): finite-place tests and restatement (PRs #21642, #21648, merged)

- Original all-places form fails at q = 0 in the two `atom2 = ep` bond sets (sigma5^2 a0 = 0 vs -3).
- Mirrored q = 0 equals the infinity statement: tr(T_wbar)(q) = tr(T_w)(1/q), 505/505 words, proved by T2N32MarkovMirror.markov_param_mirror.
- Infinity and q^2+1 hold on a fresh H4 set; q^2+1 ties often; cone undetermined there (Q(i)).
- Owner card "Restate as proposed": conj:adelic-least-action is now infinity (bar-paired with 0) plus non-cancelling cyclotomic places; "one positive cone up to a common unit".
- Still OPEN: the conjecture itself. Next tests: the roots-of-unity families of rem:least-action-families at Phi_n; a feasible set where q^2+1 separates.

## 2026-12-29 (night): root-of-unity and q^2+1 tests (PRs #21650 merged, #21652)

- Volume family (positive 3-braids, L 9-11): V1 untested (no non-cancelling informative place); volume maximisers sit at MAX action at q^2+1 and Phi_8; every hyperbolic closure has a_Phi4 = 2. Stationarity family has no finite word set.
- q^2+1 separating family S(n,c): separates on 5/7 sets, selected attain min, but cancels under ANY cone (residues on one real line, both signs): no test available. Phi_8 goes against fewest crossings wherever it separates.
- Conjecture still OPEN; no non-cancelling informative finite place found yet.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Status note; the conjecture stays OPEN. New on main since the last note: commit 12b29c1b59 (2026-12-30) adds QOU/.../LeastAction/AdelicCyclotomicObstruction.lean plus an audit and a probe. They record a scope-(a) refutation of the adelic full-twist test at Φ₄ and Φ₈: those places do not decide the least-action selection. No family A, B or F is settled by it.

2027-01-02: prop:adelic-least-action is proved in Lean for both selection rules (least_action_at_every_place). conj:least-action-principle, the target of this bean, is not settled by it. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).
