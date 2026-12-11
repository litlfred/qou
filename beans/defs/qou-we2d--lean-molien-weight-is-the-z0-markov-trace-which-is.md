---
# qou-we2d
$schema: bean/1.0.0
title: 'Lean: Molien weight is the z=0 Markov trace, which is the symmetrising trace'
status: completed
type: task
priority: normal
created_at: 2026-10-10T07:40:38Z
updated_at: 2026-10-10T08:01:23Z
parent: qou-d8c7
---

Owner request 2026-10-10 (thread: mass-endomorphism attack vectors): Lean proof that Molien = symmetrising trace.
Plan: (1) any MarkovTraceFamily with z=0 vanishes on every non-identity coset-family element (= symmetrising trace tau(T_w)=delta_{w,1}); (2) ocneanuWeight q 0 = Molien hook form = a->0 limit of the normalised Wenzl weight; (3) interpolation from the proved level-r Wenzl identities (a=Q^r, infinitely many) to a=0 gives normalisation, branching and the Markov corner for Molien at z=0; (4) package via markovTraceOfWeight. Branch claude/molien-symmetrising-trace-2026-10-10.

Done: SymmetrisingTraceZeroParam.lean + MolienSymmetrisingTrace.lean, sorry-free, lean-direct exit 0 against source-rebuilt shadow. Mechanical task (proof landed); qou-oots stays open.
