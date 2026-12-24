---
# qou-6pq2
$schema: bean/1.0.0
title: 'SM gap: Higgs self-coupling vertex words H H H and H H H H'
status: todo
type: task
priority: normal
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:43Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
Couplings are Conditional via the Higgs class; no vertex word.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean

## What would discharge it
Build the words after c-higgs. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14062 §1c. Epic qou-4iop, milestone qou-htfv.

## Claim 2026-12-13T12:40:53Z
Claimed by thread "Derive Higgs prefactor and weak-scale integer" (https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuSwbMJWhDu8KNgGDJ2kt443), branch claude/project-thread-nn3e2i. Scope: HHH, HHHH, HWW, HZZ, HHWW, HHZZ vertex words. Prerequisite (issue #14072): the Higgs prefactor 1/6 rests on two premises (channel V1 and classical m_H = v/2), class HiggsPrefactorPremises; vertex words are built conditional on it, never Derived. Yukawa candidate Pi_L(s0) s1^8 Pi_R(s0) from the Yukawa/D thread is coordinated via the coordinator.

## Result 2026-12-13T12:44:15Z (PR #14095, commit bdd9365af)
Six words built under the chain Reading (k-leg vertex = leg words on consecutive crossings of H_(k+1)); connected order = legs; leading coefficient h^k * prod k_i; one extra Higgs leg multiplies by 4 universally (follows from placement, not derived). Scope-(a) negative: strength proportional to the leading coefficient gives g_HWW/g_HZZ = 4/9 vs m_W^2/m_Z^2 0.77679 (-42.8 %); the square-root reading gives -14.2 %. Coupling values still only from the Higgs class (Conditional). Bean stays open: no rule from word to coupling number. Lean HiggsVertexWordLeadingOrder.lean sorry-free. Audit docs/audits/2026-12-13-higgs-self-coupling-vertex-words.md.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a rule that turns a vertex word into a coupling number, and a derivation of the two premises behind the Higgs prefactor 1/6.
