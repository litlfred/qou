---
# qou-alds
title: 'GAP: step-8 convergence bounds vacuous or fitted'
status: todo
type: task
priority: normal
tags:
    - fitted-input
created_at: 2026-12-04T07:53:56Z
updated_at: 2026-12-04T22:20:00Z
parent: qou-myts
---

SkewSYT ConvergenceBound only instance refl, C_q sized to data (cite Feray-Meliot arXiv 1001.2180); jet-tower-uniform-delta-max instance delta=0 (retire needs consent); jet_convergence carrier free data. Report F.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (e27e386a4, PR #11213): coherent weights => f exact, no C_q; Kerov/Feray-Meliot weights coherent (Lean 3->4; probe k<=8; general k cited Feray-Meliot Def-Prop 2.1). SkewSYT weights incoherent: C_q~0.088 unsupported (scope a). c_k ladder tail bound: negative (no ladder on ruled base). OPEN: general-k Lean; SkewSYT §11 edit needs owner.

2026-12-04 21:54Z owner card "Label as fitted; derive later" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMWvVKrsigjEyH3E1bZvipCn): C_q ≈ 0.088 (SkewSYT ConvergenceBound) labelled as a fitted input in Lean and probe docstrings, KG (tag fitted-input) and owner-rulings; no number moved. PR litlfred/qou#11576. This bean now tracks the DERIVATION or retirement of C_q for the d_q²/[k]_q! weight, linked under epic qou-myts. Do not close on the label PR.
