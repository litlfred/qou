---
# qou-ct15
$schema: bean/1.0.0
title: 'Crew et al., Corollary 1.5: the Costin-Garoufalidis conjecture for torus knots'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T12:25:00Z
updated_at: 2026-12-27T14:12:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim `arxiv-2304.07001v3#corollary:1.5`.

Plan, for every T(s,t) with 1 < s < t coprime (the source has T(2,2u+1) and T(3,2^k)), without strange identities:
1. Coloured Jones polynomial J_N by Morton's formula; the division by q^N - 1 is exact over Z.
2. J_N at a root of unity is the limit of the partial theta series (B_2 sum).
3. An element of the Habiro ring with these values has the Taylor series at q = 1 obtained by N = 0. Proof modulo each prime p at the roots of order p^r, with integer-valued polynomials.
4. The series at N = 0 is the series of L-values (Bernoulli polynomials). Checked exactly to order 4 for T(2,3), T(2,5), T(3,4), T(3,5).
5. Theorems 1.2 and 1.4 give the three clauses.

## Done when

- [ ] A Lean theorem states the three clauses, no `sorry`, no new axioms.
- [ ] The cited-result audit lists the claim as proved.
- 2026-12-27. Corollary 1.5 proved in Lean for all coprime 1 < s < t (`costin_garoufalidis_torus_knot`), standard axioms; the hypothesis is proved for the trefoil. 16 ratchets clean, preflight pass, KG pass. Owner card posted; patch saved in the project files (cited-results/crew-1-5/patch).
- 2026-12-27. Rebased on main 52879153e9 (branch head 1963758008, not pushed); 151 modules recompiled, 0 failures; KG pass. Next candidate for this lane: arxiv-2509.02354v2#theorem:4.5 and #theorem:4.7 (factorisation of the holonomy braiding at a root of unity).
- 2026-12-27. Owner card tapped "Open it, merge when checks pass" (DR-3388). Pull request #20757, head 15c8189efa, handed to the merge steward.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.
- 2026-12-27. Pull request #20757 merged. The audit lists the claim as proved.
