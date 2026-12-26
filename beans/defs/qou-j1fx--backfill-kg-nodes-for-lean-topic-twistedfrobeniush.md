---
# qou-j1fx
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic TwistedFrobeniusHopf (18 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:31Z
updated_at: 2026-12-26T07:45:00Z
parent: qou-qm2d
---

Library modules in topic `TwistedFrobeniusHopf` with no block in the paper: 18 need a block, 6 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic TwistedFrobeniusHopf`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-25 18:00Z — claimed (thread "Drain work items on epics")
Re-measured on main a9764db2c5: 4 covered, 24 needs-block, 1 empty. Triage first (internal dispositions, ledger only), then the blocks go on a card for the owner.

## 2026-12-25 18:15Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/twisted-frobenius-hopf-triage.md. 0 internal. 2 are copies of Lean that blocks name elsewhere: prop:frobenius-positivity-filter has a broken lean.ref (QOU.Nuclear.FrobeniusPositivityFilter is missing on main). 1 is c3 (left to the merge-management thread). 21 need blocks. Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMUfeyNpPPR7bNhMtjrgbRvz.

## 2026-12-25 18:20Z
Owner tap 18:04Z: "Write all 21, plus fix the 2 copies". Draft PR #19454 (branch claude/kg-backfill-tfh-sweedler-2026-12-25); batch 1 (4 Sweedler blocks) is in and reviewed. Next: the jet/bialgebra companions, Tangent Hopf, Frobenius/Nakayama, pairings, then the relink and the retirement.

## 2026-12-25 20:30Z
All 21 blocks are in PR #19454, in 6 batches, each independently reviewed against the Lean with every finding applied. prop:frobenius-positivity-filter now points at QOU.ParticleInteractions.frobenius_positivity_filter; TwistedFrobeniusHopf/frobenius_gram_matrix.lean is retired to fsh-guts (retired-lean/TwistedFrobeniusHopf/, commit 6a33fa6e4c). Five blocks first named a def or instance, which the proved-result axiom audit flags; five one-line theorems were added (jetMap_bijective, antipode_laws, frobLinearMap_bijective, twistedAmbidextrous_bijective, twistedCenterTrace_bijective), compiled with lean-direct, axioms propext/Classical.choice/Quot.sound only. KG check PASS. Coverage now leaves 5 modules: HopfCubicOddCarrier (c3, other thread), and TangentHopf, TangentHopfNoIntegral, SplayBialgebra, NakayamaGradingObstruction, which back results already in the paper; owner card cmsg_01CLiYvjTLE97k3bqmy2GDQM4Bx9xj8TAz9kgk1Xh4ja4E. Done when #19454 merges and the card is answered.

## 2026-12-25 19:45Z
#19454 merged 19:43Z. Only the owner card on the last 4 modules (cmsg_01CLiYvjTLE97k3bqmy2GDQM4Bx9xj8TAz9kgk1Xh4ja4E) remains.

## 2026-12-26 07:45Z — completed
Owner tap 07:42Z on card cmsg_01CLiYvjTLE97k3bqmy2GDQM4Bx9xj8TAz9kgk1Xh4ja4E: "Mark them as helpers, no blocks". TangentHopf and TangentHopfNoIntegral back prop:jet-prolongation, SplayBialgebra backs prop:skew-poisson-integration, NakayamaGradingObstruction is a bare parity lemma: helpers, no block. HopfCubicOddCarrier (c3) stays with the thread that holds the c3 probes. All 21 blocks and both copy fixes merged in #19454.
