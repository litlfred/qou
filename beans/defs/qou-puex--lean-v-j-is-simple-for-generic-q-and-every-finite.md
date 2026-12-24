---
# qou-puex
$schema: bean/1.0.0
title: 'Lean: V_j is simple for generic q and every finite-rank type-1 simple U_q(sl2)-module is some V_j (closes prop:q-casimir-exists)'
status: completed
type: task
priority: low
tags:
    - lean
    - formalisation
    - braids-and-knots
created_at: 2026-12-11T20:24:19Z
updated_at: 2026-12-22T15:49:27Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BraidsAndKnots/QCasimirExistsRing.lean proves, over any CommRing with q and q-q^-1 invertible, that C_q (with its constant shift) is central in the presented U_q(sl2) and acts on the constructed module V_j (j=n/2, rank n+1) as [j]_q[j+1]_q (q_casimir_exists). Remaining gap: simplicity of V_j for generic q (all [k]_q, k<=n, units) and the classification of simple modules (Kassel GTM 155, VI.3-VI.4). Related: qou-n2un.



2026-12-22 correction (milestone drain, from the drum thread's check): QOU/BraidsAndKnots/QCasimirExistsRing.lean is NOT on main or in any open PR. The block's lean.ref is now Uq.casimir_central in QOU/LiftingDescent/UqSl2Bialgebra.lean, and nothing on main constructs V_j. Closing this bean means building V_j, its simplicity for generic q and the Kassel VI.3–VI.4 classification from scratch, in QOU/LiftingDescent.


- 2026-12-22: claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR). Increments: V_j, then simplicity, then classification.


- 2026-12-22 drum thread: steps 1–2 are done on branch claude/qou-puex-uqsl2-simple. They are added to QOU/LiftingDescent/UqSl2Bialgebra.lean; a new file under QOU/ would trip the pre-transcription ratchet. `rep q c n hc` is V_n over a commutative ring with c(q − q⁻¹) = 1. `rep_surjective` gives Uq ↠ End(V_n) when [1..n] are units. Axioms are standard and the strangler diff is clean. Owner card posted. Step 3 (classification) needs field-level arguments (weight vectors, nilpotence of E). The base-ring and pre-transcription ratchets constrain where it can go. Note: the block's lean.ref Uq.casimir_central is not on main.


- 2026-12-22 drum thread: done on branch claude/qou-puex-uqsl2-simple (head 1d7731b9ddc), awaiting owner card. (1) V_n plus rep_surjective. (2) The Kassel VI.3 classification is already on main as MathlibExt/UqSl2Classification.lean (QRep.exists_iso_of_isSimple, isSimple_V, field form), so I did not reprove it. I added a ring-form bridge: qrepEquiv (Uq-modules ≃ QRep), stable_iff, toQRep_rep (V_n = V_{1,n}). (3) Uq.casimir_central in ring form, so the block's lean.ref QOU.UqSl2.Uq.casimir_central now resolves. Strangler clean, KG PASS, preflight pass.

## Closed 2026-12-22

Done. The U_q(sl2) Lean results (rep, rep_surjective, Uq.casimir_central, qrepEquiv, stable_iff, toQRep_rep) landed on main via litlfred/qou#17449 (merged 2026-12-22T20:47Z, owner approved on a card at 20:12Z). Checks at the head: strangler clean, KG PASS, paper preflight pass.
