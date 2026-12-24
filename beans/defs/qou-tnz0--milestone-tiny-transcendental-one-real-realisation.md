---
# qou-tnz0
$schema: bean/1.0.0
title: 'Milestone: tiny Transcendental — one real realisation, isolated bridges, everything else on cuts'
status: todo
type: epic
priority: high
tags:
    - transcendental
    - strangler
created_at: 2026-12-04T20:40:00Z
updated_at: 2026-12-22T09:31:06Z
parent: qou-stm0
---

Owner, 2026-12-04 (Carl, thread "Strangle each transcendental Lean proof"), verbatim: 20:11Z "i want transcendal results leaned up and their lean proofs strangled indicvudally. take \"alebgraic looking\" proofs."; 20:12Z "each thing in transcendal should reduce to one single transceltal staement... most should be restated in sureal/qou/q-tower alebraically/formally until archimedan functor."; 20:32Z "can we setup infra so trasnccental is super small"; card "Build the tiny-Transcendental layout: one R realisation, named bridges, everything else on cuts?" -> "Yes, build it with a swarm" (20:34Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQM5GoBhb9R72XEsXXm1abppW); 20:35Z bridges "keep in own (sub?)-oflder to isolate" "(sub KG)"; 20:36Z "make this part of srtanugaltion milestone sttategy. alsp update rpoof authoring... make sure QA and agentic tools to ehck".

Layout: QOU/Core/ArchimedeanStep.lean (AdelicStep: q-tower = finite places, one tail rate = real place, located with no Coev); QOU/Transcendental/Realisation/CutRealisation.lean (a located cut over Q has one real point); QOU/Transcendental/Bridges/ (one naming bridge per Mathlib function, own sub-KG); every other Transcendental module names one `Archimedean step: T1|T2|T3 <decl>`.

Ratchet: scripts/transcendental-per-theorem-audit.py --check (strict lean-qa row `transcendental-per-theorem`, merge-time warning; bridge-leak check). Baseline docs/audits/transcendental-per-theorem-baseline.json: debt 8754 at introduction (PR 11513). Authoring: skills/local/qou-lean-rules.md §7e, formalizer, strangler-guard.

Target: Transcendental shrinks from 955 modules to Realisation + Bridges + T3 citations + rate-free named conjectures (estimate 20–40 modules).

Children: qou-tnz1 … qou-tnzb. Sits under epic qou-dk7p.

2026-12-11 count (main 08df7223c55): per-theorem debt 5612 (baseline 6814, 216 drained); gate RED, grew 65 (first: Audit/OldVolumeCarriersRefuted 0→4, BraidKnotOctonion/BorromeanLevelCut 0→6, KashaevConstantCut 0→9). QOU/Transcendental holds 2974 .lean files, 35 in Bridges + Realisation (target 20–40 total). Children: 5 done, 3 in progress, 14 todo (tnz+sdx). Parent umbrella: qou-stm0.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-stm0; children unchanged.
