---
# qou-qydm
$schema: bean/1.0.0
title: 'GAP: neutrino masses (3) — unknot carrier gives zero Vol; no mechanism for nonzero splittings'
status: todo
type: task
priority: normal
tags:
    - sm-26
    - reorg-2026-10-04
    - 8f-mass
created_at: 2026-07-31T20:15:08Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-8lxd
blocked_by:
    - qou-x4qm
targets:
    - 'def:strand-twist-datum'
---

## 🔥 Roast (2026-09-03, qou-bsu0)

(i) Needs a mass mechanism outside the volume–density chain, and a carrier that can carry lepton number.
(ii) Excluded: volume–density on any hyperbolic carrier — the minimum Vol(4₁) puts the scale ≥ ~260 MeV, ~10¹⁰ above 0.05 eV (scope-b, Cao–Meyerhoff; `neutrino-mass-volume-exclusion.witness.json`); the unknot gives Vol = CS = 0; and the unknot is amphichiral, so ν (L = +1) and ν̄ (L = −1) are the same knot — no function of unframed knot type reproduces the L table (scope-b, `LeptonNumberCarrierChirality.lean`, no axioms; `qou-kl39`). Exactly two repairs: a chiral carrier, or L on framed knots.
(iii) Trap: a seesaw with a hand-picked heavy scale; a satellite of the unknot chosen to hit Δm²; Dirac vs Majorana asserted.
(iv) Next: decide the carrier repair (framing = `def:strand-twist-datum`, the same object hypercharge wants); three masses then need three generations (`qou-x4qm`). Not near-term.
(v) Forecast: no splitting number without a new mechanism class; the carrier obstruction is the only tractable piece.
Tower status [reading: qou-ggdk]: ORDER-ZERO-ONLY — the exclusion is of the leading volume term on a Vol = 0 carrier; a tower-level correction (per-braid q-volume / Habiro tail of the unknot) is exactly the "mechanism outside the chain", and none is formulated.

## Implementation Note (PR #8232)
- Implemented in `folio/quantum-observable-universe/lean/QOU/Eightfold/HeavyQuarkDoubletObstructionFreezeOutTruncationWeinbergBlockNormCkmParameterCountAndNeutrinoZeroVolume.lean` and `computations/probes/heavy_quark_doublet_obstruction_freeze_out_truncation_weinberg_block_norm_ckm_parameter_count_and_neutrino_zero_volume_probe.py` (witness `computations/probes/heavy-quark-doublet-obstruction-freeze-out-truncation-weinberg-block-norm-ckm-parameter-count-and-neutrino-zero-volume.witness.json`, `5c9df8778eb7e1128541cebe1318fc29ba5b5b7e`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8232, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


2026-12-13 (session_0151ZZJwABRqvAvZrzDH2Ufz, PR #14081): ScaleLadderCoverage.lean proves any geometric ladder with step at most W^2 has a rung within factor W of any target. Sweedler single step 4.31 gives W=2.08, so k=14 near-matches are expected by coverage. k=14 first appears in the two-stage probe (bb585ff3c4); the 7-hop Lean file only has k=8,12. Scale stays a comparison, not a derivation. Next: derive hop count structurally.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a mass mechanism outside the volume chain, and a carrier that carries lepton number.
