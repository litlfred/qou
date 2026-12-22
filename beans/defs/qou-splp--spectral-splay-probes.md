---
# qou-splp
$schema: bean/1.0.0
title: 'Probes: splay after spectral transform (formal-group splay u = E^-1(J_k); character splay [2,1]*[2,1] in TL_6)'
status: completed
type: task
priority: normal
created_at: 2026-11-30T19:15:00Z
updated_at: 2026-12-22T16:06:47Z
parent: qou-mfx2
---

Source: owner evening paste 2026-11-30, claim register docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md (branch claude/mtower-paste-triage-2026-11-30), row P12. Two no-fitting probes: (A) u_k = E^{-1}(J~_k) and the splay defect x_XY vs x_X (+)_f x_Y as a binding measure, using F13's F_f = (E-1)^* Gm; (B) Zelevinsky / Temperley-Lieb character splay of two nucleons [2,1]*[2,1] -> [4,2] + [3,3] in TL_6(q) and 4N -> [6,6] in TL_12. Diagnostic AME only; nothing chosen by binding.

2026-11-30 (F9 open-flags sweep, owner directive "acknowledge inconsistencies or open questions ... make sure they are also work items"): binding work PAUSED with derived negatives: F10j fusion (#10537: full trace factorises, zero binding; channel selectors) and F10j(b) cable couplers (#10540: both topologies fail; adjacent-chain ratios 2 and 3 by construction, bean qou-nyo9). Acknowledged in rem:mass-tower-colour-fidelity-vs-endomorphism (PR #10538). Audit Q1.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: Splay probe A (formal-group splay) and its Lean identities on main (dfbd66a452); owner ruling fa036da524 (both couplers, skip |∏V̂_i|).
Still open: Probe B (character splay [2,1]*[2,1] in TL_6); binding work paused with derived negatives since 2026-11-30.



2026-12-20: claimed (drum/spectral lane, session_01Qmmkt5LeXbk4ouGh7HoCAR) for Probe B, the character splay.



2026-12-20: Probe B run, PR #16135. TL_6: [4,2]+[3,3] each once (claim holds). TL_12: [8,4]+3[7,5]+2[6,6], so [6,6] has multiplicity 2 and is not the only component. Complete on merge; binding stays paused.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 completed (thread "Clear stalled milestone items, part 2", https://claude.ai/code/session_01Qmmkt8g4fxNdSNvS5gDFek)
Probe A was already on main; Probe B, PR #16135, merged 2026-12-20T12:41Z (`computations/probes/tl_character_splay/`). Both probes this bean asked for are run. The paused binding work is not part of this bean.
