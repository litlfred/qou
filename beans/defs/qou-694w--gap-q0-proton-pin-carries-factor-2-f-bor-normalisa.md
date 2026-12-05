---
# qou-694w
title: 'GAP: q0 proton pin carries factor 2, F_Bor normalisation and fitted -12'
status: todo
type: task
priority: high
tags:
    - fitted-input
created_at: 2026-12-04T07:53:55Z
updated_at: 2026-12-04T22:20:00Z
parent: qou-myts
---

constants._solve_q_proton_f64 solves m_p/m_e = 2(Vol41/hbar^2)F_Bor - 12; 12 called fitted in partition-sum-proton-residual.md. Vol41/hbar^2 is postulated (CAL-2 def). AGENTS vs ACCURACY disagree on what CAL-2 is (owner card). Reports B, E.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).

2026-12-04: no derivation of 2, [3]_q!/q^3 or -12 (readings/ruled fit). Derived: muon word σ0^4σ1^-1 closes to T(2,4), not 4_1 (MuonWordFigureEightMismatch.lean). Sensitivity: derived replacements move q0 by 2.3e5-2.8e7 ppb. Audit docs/audits/2026-12-04-gg-gap-q0-pin.md. Open: CAL-2 meaning (owner card).


2026-12-04 owner card: option 1 chosen (label pin as asserted identity). Done in 56ab9edf2 (ACCURACY generator + owner-rulings row). Derivation of a, k, c stays open.

2026-12-04 21:54Z owner card "Label as fitted; derive later" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMWvVKrsigjEyH3E1bZvipCn): the proton-pin offset 12 labelled as a fitted input in code, paper prose, KG (tag fitted-input) and owner-rulings; no number moved. PR litlfred/qou#11576. This bean now tracks the DERIVATION of 12 (and of the asserted 2 and q^-3), linked under epic qou-myts. q0 is a master parameter: any derived replacement that moves q0 needs Carl's own tap. Do not close on the label PR.

2026-12-05 (thread "Derive one radius law and q0 pin factor"): no new route; nothing run. The dressing directions on 6 and F_Bor are covered by PR #11735 (μ–p no-go); left to that thread. Stays open.
