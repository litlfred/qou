---
# qou-c45y
$schema: bean/1.0.0
title: 'co_bond_order_active_set: lift the Phi_1 marginals off float64 (math.log chain)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T16:40:00Z
updated_at: 2026-12-22T16:46:04Z
parent: qou-n72n
---

Follow-up from qou-ysqm (2026-12-11, session_01VQDpPg2RGjqg4fd6gi7hFe). The bond-order LP is now solved exactly in Q, but its inputs m_k come from `covalent_channel_phi1` / `isolated_phi1`, which run on float64 `Q`, `HA` and `math.log`. Lift them to mpmath (`Q_MP`, `HA_MP`, `mp.log`) at the working precision.

Blast radius to check first: `sigma_channel_eV` is read numerically by `folio/values/registry.ts` (rendered in `co-lp-dual-orthogonal-channels.md` at precision 4) and by `computations/embeddable_knot_operator.py` (`float(...)`), so the re-stamp moves a drift-tracked consumer chain. `E_MOL = E_HARTREE_EV / [2]_q^2` is float64 as well.

Done when: no float64 enters `marginals_phi1` / `sigma_channel_eV`, and the consumers are re-stamped.

Claimed 2026-12-11T18:45Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977` (joins PR #13529). Owner picked it on a card the same day.

- 2026-12-11T19:05:00Z (thread 'Drain the strangulation milestones'): done on PR #13529 (merge head 218f0b8c10), re-ported onto main's exact_lp.box_lp_max with mpf tolerance 10^-(dps-10). No float64 enters the Phi_1 chain. sigma_channel_eV = 0.864534682436944199857818451789…; active sets O2/N2/CO = 2/3/2 unchanged. The embeddable-knot-operator consumer is re-stamped. Owner ruling 'Re-stamp + fix text (Recommended)': the model underbinds (3 b_sigma = 0.265 D0(N2)), and two block sentences are rewritten to say the energy is open. Checks: KG PASS, strangler clean, deletion guard OK. The two blocks' .qa.json need an independent re-review. Close when #13529 lands.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 closed: re-checked on main 63191e01e9
PR #13529 is merged; computations/co_bond_order_active_set.py on main imports Q_MP and has no float() or math. call. Its witness has allPassed true.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
