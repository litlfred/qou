---
# qou-pj82
$schema: bean/1.0.0
title: 'GAP: CKM sector (4) — categorical flavour basis unposed; no mixing-matrix object'
status: todo
type: task
priority: normal
tags:
    - sm-26
    - reorg-2026-10-04
    - 8f-ew
created_at: 2026-07-31T20:15:07Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-20sx
blocked_by:
    - qou-y7vg
    - qou-x4qm
---

## 🔥 Roast (2026-09-03, qou-bsu0)

(i) Needs a flavour basis — three generations as distinct objects of one category — and a mixing operator between mass and weak eigenstates. The corpus has neither; CKM is unposed (`sm-params-ckm.md`).
(ii) Excluded: nothing CKM-specific has been tested. Upstream: N = 2 cannot host the flavour multiplets (scope-b, `RowCapObstruction.lean`); eight N = 3 routes excluded with named invariants (`eightfold-n3-surface.md`, `OctonionicSu3RankObstruction.lean`); the H¹(base, Aut^⊗)/band formulation imports symmetric Tannakian duality the braiding provably lacks (`double_braiding_eq_one_iff`); the generation count is open (`qou-x4qm`).
(iii) Trap: a 3×3 unitary built from q-brackets or cos/sin(ln q₀) landing θ₁₂ = 13.0° — four targets against free integer slots is a fit; amphicheiral ⇒ δ_CP = 0 (`cp-violation-spectral-form.md`) is a constraint, not a derivation.
(iv) Next: not near-term; blocked on 4-A (`qou-y7vg`, stalled at "name the base") and generations.
(v) Forecast: nothing before an N = 3 construction; a refutation of 4-A would honestly move CKM to "imported".
Tower status [reading: qou-ggdk]: no attack at any order; under the ruling a mixing matrix is an operator on the flavour Wedderburn blocks of the full tower, not a number at q₀ — no formulation exists.

## 2026-10-10 — reparented under qou-20sx

Owner decision 7b (ofri, 2026-10-10): the electroweak (`8f-ew`) beans are grouped under `qou-20sx`, the electroweak front's node, instead of directly under the epic `qou-8lxd`. Only the parent changed. Status, scope and body are untouched.

## Implementation Note (PR #8232)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/HeavyQuarkDoubletObstructionFreezeOutTruncationWeinbergBlockNormCkmParameterCountAndNeutrinoZeroVolume.lean` and `computations/probes/heavy_quark_doublet_obstruction_freeze_out_truncation_weinberg_block_norm_ckm_parameter_count_and_neutrino_zero_volume_probe.py` (witness `computations/probes/heavy-quark-doublet-obstruction-freeze-out-truncation-weinberg-block-norm-ckm-parameter-count-and-neutrino-zero-volume.witness.json`, `5c9df8778eb7e1128541cebe1318fc29ba5b5b7e`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8232, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-13 — claimed (thread "Close three generations and V-A", session_0151ZZJzmcxryWV5VFeBpZU2)
Taking S4 after S3. Finding from PR 14057 (colour-invariant H1 classes vanish): H1(Sigma_4) carries no generation information in the lepton sector, so a flavour basis cannot come from H1; it must come from the even-ladder / torus-link objects T(2,2k), k=1..3. Blocked-by qou-y7vg and qou-x4qm unchanged; no CKM probe will be run before a flavour basis is posed (a 3x3 unitary landing 13.0 degrees is a fit). First step: pose the flavour basis as three objects of one category from T(2,2k), formalize-first.

2026-12-13 (qou-zjf8, PR #14074): the row this bean tracks is now scored Conditional in the scorecard witness; read the bean's 'Derived' wording as superseded. Status left unchanged.


2026-12-13 (relayed from the generations thread, PR 14057 audit addendum, commit effea2010a): H^0(K) of Bring's curve is V4 (x) sign, irreducible on A5; a 3-dim generation summand needs the named premise of choosing a point stabiliser S4 (PR 14089).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:36:44Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Re-checked: both blockers of this item are now completed (b1k4: qpj9, x4qm; pj82: y7vg, x4qm), so nothing in the tracker blocks it any more. That does not supply a proof route: b1k4 still has no carrier for the top, and pj82 still has no flavour basis without the named choice of a point stabiliser (PR 14089). Open question, stays todo.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a flavour basis: three objects of one category, without the named choice of a point stabiliser.
