---
# qou-gdvu
$schema: bean/1.0.0
title: 'Formalise the binding-period involution statistic: Stanley citation, degree n²−H_min(n), small-n values'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T15:50:00Z
updated_at: 2026-12-11T22:31:31Z
related: [qou-h0v1]
---

Filed by the Vol I–II result-completeness drain (owner standing rule 2026-12-11; qou PR #13484). Block: folio/quantum-observable-universe/mass-endomorphism/binding-period-involution-statistic is proved elsewhere (provedIn stanley1999 Ch. 7, q-hook-length formula for major index; RSK on involutions). The degree n² − H_min(n), closed form of H_min(n), staircase value and n^{3/2} asymptotic are in rem binding-period-involution-statistic-degree; the n = 3,4,5 values in -small-n. The Stanley locator was changed from an unverified 'Cor. 7.21.5' to 'Ch. 7'; verify the exact locator.

## Done when

Lean formalises the cited result and the degree statements; exact Stanley locator verified.

## Progress

- 2026-12-11: exact Stanley locator verified (qou branch claude/vol-i-ii-follow-ups-2026-12-11): EC2 Cor. 7.21.5 (q-hook-length formula for maj over SYT(λ)), §7.13 (RSK symmetry, P = Q on involutions), Lemma 7.23.1 (Des(w) = Des(Q(w))). provedIn locator and the proof's citations updated. Remaining: the Lean formalisation of the general identity and the degree statements.

## Fill-lean 2026-12-11 (qou PR #13695, branch claude/fill-lean-F2-2026-12-11)

Done: H_min(n) closed form, minimiser, hook = level identity, staircase value, n^2 - H_min = 1,4,8,14 (prop:binding-period-involution-statistic-hook-minimum). Left: general q-hook-length identity, degree = n^2 - H_min for general n, n^{3/2} asymptotic.
