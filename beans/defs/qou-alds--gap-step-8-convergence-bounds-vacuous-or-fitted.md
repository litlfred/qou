---
# qou-alds
$schema: bean/1.0.0
title: 'GAP: step-8 convergence bounds vacuous or fitted'
status: todo
type: task
priority: normal
tags:
    - fitted-input
created_at: 2026-12-04T07:53:56Z
updated_at: 2026-12-05T11:12:00Z
parent: qou-myts
---

SkewSYT ConvergenceBound only instance refl, C_q sized to data (cite Feray-Meliot arXiv 1001.2180); jet-tower-uniform-delta-max instance delta=0 (retire needs consent); jet_convergence carrier free data. Report F.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (e27e386a4, PR #11213): coherent weights => f exact, no C_q; Kerov/Feray-Meliot weights coherent (Lean 3->4; probe k<=8; general k cited Feray-Meliot Def-Prop 2.1). SkewSYT weights incoherent: C_q~0.088 unsupported (scope a). c_k ladder tail bound: negative (no ladder on ruled base). OPEN: general-k Lean; SkewSYT §11 edit needs owner.

2026-12-04 21:54Z owner card "Label as fitted; derive later" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMWvVKrsigjEyH3E1bZvipCn): C_q ≈ 0.088 (SkewSYT ConvergenceBound) labelled as a fitted input in Lean and probe docstrings, KG (tag fitted-input) and owner-rulings; no number moved. PR litlfred/qou#11576. This bean now tracks the DERIVATION or retirement of C_q for the d_q²/[k]_q! weight, linked under epic qou-myts. Do not close on the label PR.

2026-12-05 (thread "Prove mass is |tr_M| and step-8 convergence"): measured on main 0a74aa44e: SkewSYT.ConvergenceBound has no Lean consumer outside docstrings (universal-braid-branching.lean:394, CoherentBranchingFraction.lean:8). So once #11638 (C_q = 0 for trace weights, outside sibling) merges, the fitted d_q²/[k]_q! weight carries nothing downstream; retiring it to fsh-guts would need the owner's consent. Not duplicating #11638. Keep open until it merges.

2026-12-05 11:10Z: #11638 landed via merge train #11812 (C_q = 0 for Markov-trace weights). Correction to the note above: SkewSYT.ConvergenceBound IS now consumed (OcneanuCoherentTowerBounds.lean), so it was NOT retired. Owner card (2026-12-05 10:57Z, "Keep class, drop fitted wording"): PR #11854 relabels the 0.088 value historical/unused in the docstring; nothing moved to fsh-guts. OPEN: general-k Lean for Kerov/Feray-Meliot weights; the jet_convergence carrier and the delta=0 jet-tower instance (retire needs consent). Bean stays open.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
