---
# qou-694w
title: 'GAP: q0 proton pin carries factor 2, F_Bor normalisation and fitted -12'
status: todo
type: task
priority: high
created_at: 2026-12-04T07:53:55Z
updated_at: 2026-12-04T08:09:31Z
---

constants._solve_q_proton_f64 solves m_p/m_e = 2(Vol41/hbar^2)F_Bor - 12; 12 called fitted in partition-sum-proton-residual.md. Vol41/hbar^2 is postulated (CAL-2 def). AGENTS vs ACCURACY disagree on what CAL-2 is (owner card). Reports B, E.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).

2026-12-04: no derivation of 2, [3]_q!/q^3 or -12 (readings/ruled fit). Derived: muon word σ0^4σ1^-1 closes to T(2,4), not 4_1 (MuonWordFigureEightMismatch.lean). Sensitivity: derived replacements move q0 by 2.3e5-2.8e7 ppb. Audit docs/audits/2026-12-04-gg-gap-q0-pin.md. Open: CAL-2 meaning (owner card).


2026-12-04 owner card: option 1 chosen (label pin as asserted identity). Done in 56ab9edf2 (ACCURACY generator + owner-rulings row). Derivation of a, k, c stays open.
