---
# qou-b1k4
$schema: bean/1.0.0
title: 'GAP: m_b, m_t — no carrier for t; b = T(2,7)^σ has Vol=0; nothing derived at any order'
status: todo
type: task
priority: normal
tags:
    - sm-26
    - reorg-2026-10-04
    - 8f-mass
created_at: 2026-09-03T08:31:18Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-8lxd
blocked_by:
    - qou-qpj9
    - qou-x4qm
---

Per-term bean for the bottom and top masses (session qou-ggdk, bean qou-bsu0). The dictionary assigns b = T(2,7)^σ (`unmapped-torus-knots.md`) and reassigns the top's T_{3,4} slot to "Hopf² colour binding; 'top quark' label deprecated" (`knot-formula-table-table2-data.md:13`); `signedWrithe .top = 7` survives only in `MesonOperatorSelectionT3.lean`. Gate: qou-qpj9 (4-C) for b; for t additionally qou-x4qm (a carrier presupposes the generation structure). Sibling of the m_s/m_c bean.

## 🔥 Roast (2026-09-03)

(i) Needs a top carrier (none exists) and, for both, a mass map off a Vol = 0 torus carrier — the same content→hyperbolic-braid map as m_s/m_c.
(ii) Excluded: nothing b/t-specific has been tested. Inherited: composite-volume candidates miss the bottom by ~40 % (`charm-composite-volume.witness.json`, scope-a); torus carriers carry zero volume-density mass (#4589). The b↔μ, c↔τ pairing crosses SM doublets (c,s), (t,b) (`qou-ypl2`) — unresolved.
(iii) Trap: quarkonium-style "Vol ≈ 2 m_b" census matches; a winding-7 tower ratio tuned to m_b/m_c; any top number at all, since nothing exists to check it against.
(iv) Next: not near-term. In order: the 4-C braid map, the doublet-pairing ruling, then a top carrier.
(v) Forecast: the last two of the 26 to move.
Tower status [reading: qou-ggdk]: no attack of either kind exists; by construction any b/t mass must be a tower object (the order-zero volume term is identically zero on the carrier) — no full-tower formulation in the corpus.

## Implementation Note (PR #8232)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/HeavyQuarkDoubletObstructionFreezeOutTruncationWeinbergBlockNormCkmParameterCountAndNeutrinoZeroVolume.lean` and `computations/probes/heavy_quark_doublet_obstruction_freeze_out_truncation_weinberg_block_norm_ckm_parameter_count_and_neutrino_zero_volume_probe.py` (witness `computations/probes/heavy-quark-doublet-obstruction-freeze-out-truncation-weinberg-block-norm-ckm-parameter-count-and-neutrino-zero-volume.witness.json`, `5c9df8778eb7e1128541cebe1318fc29ba5b5b7e`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8232, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

2026-12-13 (qou-zjf8, PR #14074): the row this bean tracks is now scored Conditional in the scorecard witness; read the bean's 'Derived' wording as superseded. Status left unchanged.

2026-12-13 (session_0151ZZJwABRqvAvZrzDH2Ufz, PR #14081): ScaleLadderCoverage.lean proves any geometric ladder with step at most W^2 has a rung within factor W of any target. Sweedler single step 4.31 gives W=2.08, so k=14 near-matches are expected by coverage. k=14 first appears in the two-stage probe (bb585ff3c4); the 7-hop Lean file only has k=8,12. Scale stays a comparison, not a derivation. Next: derive hop count structurally.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:36:44Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Re-checked: both blockers of this item are now completed (b1k4: qpj9, x4qm; pj82: y7vg, x4qm), so nothing in the tracker blocks it any more. That does not supply a proof route: b1k4 still has no carrier for the top, and pj82 still has no flavour basis without the named choice of a point stabiliser (PR 14089). Open question, stays todo.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a carrier for the top quark, and a mass map off a zero-volume torus carrier.
