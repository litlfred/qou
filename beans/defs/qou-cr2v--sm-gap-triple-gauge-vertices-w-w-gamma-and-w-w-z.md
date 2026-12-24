---
# qou-cr2v
$schema: bean/1.0.0
title: 'SM gap: triple gauge vertices W W gamma and W W Z'
status: in-progress
type: task
priority: normal
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:41Z
updated_at: 2026-12-22T19:40:29Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
Non-abelian part of the SU(2)_L curvature (row 2); no vertex word, no su(2) structure-constant file.

## Lean class / file
none

## What would discharge it
Build su(2) structure constants on the weak doublet and a fused vertex word; prove the coupling g_WWgamma = e relation structurally. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14062 §1b, §3a row 2. Epic qou-4iop, milestone qou-htfv.


## 2026-12-13 claimed (thread 'Build gauge self-coupling vertex words')
Owner thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuMhbBpQT4t9xiNQUhPSrYkK . Issue #14090. Branch claude/project-thread-9559u2. Reading B (bracket of gauge words), preregistered; results in docs/audits/2026-12-13-gauge-self-coupling-brackets.md.

2026-12-13 results (branch claude/project-thread-9559u2 @907f09d402, issue #14090, audit docs/audits/2026-12-13-gauge-self-coupling-brackets.md). Reading B (vertex = trace of brackets), exact compute, 10/10 preregistered predictions held. WWgamma = phi01 * (-f4^2 [3]) != 0, order h^2. WWZ = 0 for a single-pair Z (same-pair words commute); nonzero (order h^3) when Z goes through a chirality sandwich. Quartics obey the sl2 identity; WWZZ same-pair = 0. ggg needs 4 strands: gluon words generate sl3 in the (3,1) block of H4. Lean GaugeSelfCouplingBracket.lean sorry-free (bracket_pow, wwgamma_reduces, wwz_vanish, sandwich_sq, sandwich_ad); generator triple value is compute-only. NOT derived: free factors y_(2,1), phi01, W placement; Z word still open (qou-faa1). Stays open.

2026-12-18: PR #14112 merged (probe, audit, sorry-free GaugeSelfCouplingBracket.lean). Bean stays open: weights y_(2,1), phi01 and W placement are free choices; Z word waits on qou-faa1.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed. qou-faa1 closed 2026-12-16, but its Z word is still the single-pair word σ₀⁶, so `wwz_vanish` applies unchanged. Working now: the generator triple "computed, not yet in Lean" in closed form for every cyclic trace, plus the quartic and sandwich values, ring-first.

## 2026-12-22T16:32:46Z ("Complete the Standard Model and isotope results", round-5 lane F5)
GaugeSelfCouplingValue.lean (branch claude/project-thread-khtbm3, commit a124211726) proves the values that were only computed: for every cyclic trace on the three-strand Hecke relations, WWgamma = f4^2 Theta, WWWW and gggg = 2 (f_m f_n)^2 Theta, WWZ sandwich = -f6 f4^2 (q+1/q)^3 Theta, with Theta = tau(st) - h tau(s) - tau(1), equal to -(q^2+1+q^-2) on the two-dimensional block. lean-direct clean, core axioms only. The PR waits on an owner card (posted 2026-12-22).

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** after the PR: a rule that turns the word value into the measured coupling, and the Z word still being the single-pair word.

## 2026-12-22T17:55:11Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Draft PR https://github.com/litlfred/qou/pull/17456 (issue #17455) carries the results at 81793316f7 (owner tapped "Open one PR", 2026-12-22T17:51Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
PR #17456 merged 2026-12-22 (eight Lean results). What this item still needs is unchanged from the previous note.
