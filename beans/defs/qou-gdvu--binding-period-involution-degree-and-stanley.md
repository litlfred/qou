---
# qou-gdvu
$schema: bean/1.0.0
title: 'Formalise the binding-period involution statistic: Stanley citation, degree n²−H_min(n), small-n values'
status: completed
type: task
parent: qou-rtxm
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-15T16:00:00Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/mass-endomorphism/binding-period-involution-statistic is proved elsewhere (provedIn stanley1999 Ch. 7, q-hook-length formula for major index; RSK on involutions). The degree n² − H_min(n), closed form of H_min(n), staircase value and n^{3/2} asymptotic are in rem binding-period-involution-statistic-degree; the n = 3,4,5 values in -small-n. The Stanley locator was changed from an unverified 'Cor. 7.21.5' to 'Ch. 7'; verify the exact locator.

## Done when

Lean formalises the cited result and the degree statements; exact Stanley locator verified.

## Progress

- 2026-12-11: exact Stanley locator verified (qou branch claude/vol-i-ii-follow-ups-2026-12-11): EC2 Cor. 7.21.5 (q-hook-length formula for maj over SYT(λ)), §7.13 (RSK symmetry, P = Q on involutions), Lemma 7.23.1 (Des(w) = Des(Q(w))). provedIn locator and the proof's citations updated. Remaining: the Lean formalisation of the general identity and the degree statements.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Done: H_min(n) closed form, minimiser, hook = level identity, staircase value, n^2 - H_min = 1,4,8,14 (prop:binding-period-involution-statistic-hook-minimum). Left: general q-hook-length identity, degree = n^2 - H_min for general n, n^{3/2} asymptotic.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Lean-formalisation group: card "Scrap the five cited-only Lean beans and keep eight real gaps?" posted in the thread (rec. B).


## 2026-12-15 — scrapped (owner card, round 3 slice 01, tapped "B. Scrap 5 cited, keep 8 gaps")
The result block already cites its proof from the literature. Under the three-status rule (proved, conjecture with beans, or citation), the citation is a complete status, so a Lean formalisation is optional. Nothing is deleted, and the block and its citation stay as they are. Reopen this bean if a Lean version is wanted later.


## 2026-12-22 — reopened, claimed by thread "Work the backlog, lane 1 of 3 (evening)"
Owner, project chat 2026-12-22T15:07:12Z, verbatim: "make sure they do all follow-on work, lean proofs of citations, etc.    we need this 100% compete". The 2026-12-15 note says to reopen if a Lean version is wanted. Plan: the q-hook-length formula for maj is already in Lean (BraidKnotOctonion/MajFormula.lean); missing are the symmetry of Robinson-Schensted (P(w^-1) = Q(w)) and Des(w) = Des(Q(w)). Prove both, then the identity for every n.
- 2026-12-22: draft PR https://github.com/litlfred/qou/pull/17474 (issue #17472), opened on owner card "Both PRs, mark block proved"; prop:binding-period-involution-statistic now carries lean.ref binding_period_involution_statistic_general. With the merge steward; close on merge.

## 2026-12-22 18:55Z
Lean and text finished and pushed; owner card posted (cmsg_01H9cBvdoT3vcjHkS7QAyTqgUv4EXvjX9p8xV4VXZkqtaY) for opening the PR.

## 2026-12-22 21:12Z
The statement for every n landed first through PR 17474 (bean qou-anpu), so PR 17611 no longer carries this proof. Left over, optional: branch claude/involution-statistic-every-n proves the same identity without assuming the hook product is a unit (it constructs the Laurent polynomials D_lambda); it can be restated on top of main's SchenstedSymmetry.
- 2026-12-22: DONE. prop:binding-period-involution-statistic marked proved, lean ref QOU.Mass.InvolutionStatisticGeneral.binding_period_involution_statistic_general; merged in https://github.com/litlfred/qou/pull/17474 (20:45Z).
