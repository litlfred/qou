---
# qou-jq13
$schema: bean/1.0.0
title: 'Issue #7550: Mass endomorphism: consolidate beans, rerun bad-data results, attack "mass = fibre trace"'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-27T14:50:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/7550 (no bean was named in it).
Merged PRs that reference it: #8523.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Tracking issue for the 2026-10-10 mass-endomorphism tranche (owner-requested).

**Scope.** 156 beans touch `mass-endomorphism/`; 82 are open, and 44 of those are about the mathematics. They are consolidated into six thread epics:
- T1 `qou-thkm`: what mass is (the fibre trace)
- T2 `qou-9bxg`: vacuous carriers
- T3 `qou-moj0`: nucleon word and ordering
- T4 `qou-6lx4`: atom object and tower
- T5 `qou-slz5`: full-tower mass weight
- T6 `qou-5knn`: the J^• bridge

**Work items**
- [x] Close stale beans: 4 closed. 8 kept open with reasons (residuals, an owner decision, rule 13a, or an axiom standing in for a proof).
- [x] Merge into T1–T6.
- [x] Rerun bad-data suspects on clean data. Grouped word order caused the `vtlj` exact zeros and the `zf9n` cancellation / 10A−5 pattern. `2tuv`'s −18.9 % is real.
- [x] T1 step D: five fabricated global instances removed.
- [x] T1 step B: answered on main (see the 2026-12-27 note); the remaining identification is the convention-D ruling.
- [x] Regenerate the two stale `zf9n` witnesses on interleaved words (PR #20805).
- [x] T5: superseded by the Molien ruling (owner card 2026-12-27).

Session: https://claude.ai/code/session_01ST9RpvTF7JHNdUNafrjf9J

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. Open items in the issue: T1 step B blocked (MassTraceIsFibreCategorical is trace-agnostic); regenerate the two stale zf9n witnesses on interleaved words; T5 Molien vs Plancherel full-tower weights side by side. The epic beans qou-thkm, 9bxg, moj0, 6lx4, slz5, 5knn are no longer in beans/defs, so this issue is the only tracker.

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.

## 2026-12-23 — claimed by thread "Restate five open investigations in Lean"
Owner card tap 07:13:53Z (card cmsg_01H9cBvdoT3vcjHkS7QAyTqg9UWaMwftwoz9JT4EaQuQ9m), option verbatim *"Restate as Lean statements"*: each open question becomes a precise Lean statement, plainly labelled open; parts that cannot be stated go to fsh-guts. Branch claude/project-thread-qwibc2. No PR without the owner's OK.

## 2026-12-23 — result, thread "Restate five open investigations in Lean"
Lean `BraidKnotOctonion/MarkovTraceIsJimboTrace.lean`, sorry-free, over a commutative ring with q and q²+1 units: every Markov trace with z = q³/(q²+1) is the K-weighted trace of the Jimbo action, for every strand number. It follows from the existing uniqueness theorem. Still open here: regenerate the two stale zf9n witnesses and the side-by-side run of the two full-tower weights (compute work).
Branch claude/project-thread-qwibc2, commit c534adc1dd (no PR yet: needs the owner's OK). Parts with no Lean statement are in fsh-guts/deprecated/docs/2026-12-23-unstatable-parts-of-five-investigations.md.

2026-12-23 11:36Z: merged as PR #18223 (issue #18222). Claim released (in-progress → todo); the open parts are in the result note above.

## 2026-12-27 14:15Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" (unparented qou-5vkl beans, third fifth by id), session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-27 result (thread "Drain stability beans, slice 3 of 5")
Item "regenerate the two stale zf9n witnesses": done in PR #20805, on `delta-lambda-canonical-residual` and `delta-lambda-z-coefficient-and-slope`, re-run on `binding-canonical.witness.json` of 2026-12-22. The 10A−5 near-match now fails for every nucleus (deviations +11.45 to +23.82; before +0.63 to −32.56). Mirror penalties −2.22 (A=3), −3.04 (A=7); sign unchanged. Still open: T5 (Molien vs Plancherel side by side; note the owner's 2026-09-05 ruling makes Molien the canonical Φ_k weight with d_q²/D² a comparison arm, so T5 may only need the comparison run) and T1 step B. Stays in-progress until #20805 merges.

## 2026-12-27 14:44Z PR #20805 merged; claim released
The two zf9n witness regenerations are on main. T5 and T1 step B are still open, so the bean goes back to todo.

## 2026-12-27 14:47Z re-claimed (thread "Drain stability beans, slice 3 of 5") for T5 and T1 step B.

## 2026-12-27 T1 step B and T5 (thread "Drain stability beans, slice 3 of 5")
**T1 step B is answered on main; nothing to build.** The blocker was that `MassTraceIsFibreCategorical` does not say which trace. Three sorry-free results now close the gap. First, `MarkovTraceIsJimboTrace.tr_eq_weighted_jimbo_trace`: every Markov trace family with z = q³/(q²+1) equals the normalised K-weighted trace of the Jimbo action, at every strand number, over any commutative ring with q and q²+1 units. Second, `FibreQuantumDimensionTrace.fibreQuantumDimensionTrace`: an instance of the class built from quantum dimensions, with `_markov` giving the z_D Markov equations. Third, `FibreQuantumTraceOnV3.exists_unique_fibreTrace_categorical`: the V^⊗3 quantum trace instantiates the class with unique weights. What is not a theorem is that the mass channel uses the z_D Markov trace; that is the owner's 2026-08-15 convention-D ruling, which is a ruling rather than an open conjecture (bean qou-n1dj, completed).
**T5 cannot be run as written.** Its spec lived in epic bean qou-slz5, which no longer exists on the beans branch, and no doc defines which mass quantity the two weights act on. The owner's 2026-09-05/09-08 ruling (Molien canonical for Φ_k, d_q²/D² kept as a labelled comparison arm, "do the two arm reporting") already decides the weight choice that "adopting neither" left open. Put to the owner on a card in this thread.

## 2026-12-27T14:48Z owner ruling: T5 superseded
On a decision card in thread "Drain stability beans, slice 3 of 5", the owner chose "Superseded by Molien ruling". T5 (Molien vs Plancherel full-tower side by side) is closed as superseded by the 2026-09-05/09-08 ruling: Molien is canonical for Φ_k, and d_q²/D² is kept as a labelled comparison arm. No run will be made.

All work items done; bean completed 2026-12-27. Issue #7550 closed with a pointer here.
