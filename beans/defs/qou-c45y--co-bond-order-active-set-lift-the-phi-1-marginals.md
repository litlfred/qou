---
# qou-c45y
$schema: bean/1.0.0
title: 'co_bond_order_active_set: lift the Phi_1 marginals off float64 (math.log chain)'
status: in-progress
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T16:40:00Z
updated_at: 2026-12-11T18:45:00Z
parent: qou-n72n
---

Follow-up from qou-ysqm (2026-12-11, session_01VQDpPg2RGjqg4fd6gi7hFe). The bond-order LP is now solved exactly in Q, but its inputs m_k come from `covalent_channel_phi1` / `isolated_phi1`, which run on float64 `Q`, `HA` and `math.log`. Lift them to mpmath (`Q_MP`, `HA_MP`, `mp.log`) at the working precision.

Blast radius to check first: `sigma_channel_eV` is read numerically by `folio/values/registry.ts` (rendered in `co-lp-dual-orthogonal-channels.md` at precision 4) and by `computations/embeddable_knot_operator.py` (`float(...)`), so the re-stamp moves a drift-tracked consumer chain. `E_MOL = E_HARTREE_EV / [2]_q^2` is float64 as well.

Done when: no float64 enters `marginals_phi1` / `sigma_channel_eV`, and the consumers are re-stamped.

Claimed 2026-12-11T18:45Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977` (joins PR #13529). Owner picked it on a card the same day.
