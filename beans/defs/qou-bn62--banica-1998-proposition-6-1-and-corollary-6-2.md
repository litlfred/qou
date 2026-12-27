---
# qou-bn62
$schema: bean/1.0.0
title: 'Banica 1998, Corollary 6.2: amenability of C(G_q), from Proposition 6.1'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T09:10:00Z
updated_at: 2026-12-27T11:58:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-9804015v2#corollary:6.2`, cited by `QOU/Transcendental/MathlibExt/Kesten/Banica.lean`.

## Done when

- [x] Proposition 6.1: an isomorphism of fusion rings with u to v; dim f(r) >= dim r, and the three equivalent conditions
- [x] A commutative Woronowicz algebra is amenable
- [x] Corollary 6.2 from these, with the isomorphism R+(C(G_q)) = R+(C(G)) of the paper's references [22], [23] as an explicit hypothesis, labelled as such
- [x] No sorry, standard axioms only, ratchets clean, merged

- 2026-12-27: Banica, Proposition 6.1 proved: `banica_proposition_6_1` over an archimedean ordered commutative ring, `CompactQuantumGroup.dim_le_and_amenable_iff_of_fusion` over ℂ with the reduced C*-algebra; `coamenable_of_comm` (commutative implies amenable, by polynomial growth); `coamenable_of_fusion_comm` is Corollary 6.2 with R+(C(G_q)) = R+(C(G)) as hypothesis. Commit 9fb9ec2e88 on ca1b1d8a31 (local; patch in /mnt/project-files/cited-results/banica-6-1). Axioms propext, Classical.choice, Quot.sound; 16 of 16 ratchets clean, paper-preflight pass, KG-UPDATE PASS, audit rung of proposition:6.1 proved. corollary:6.2 stays at rung extracted on purpose: for SU(n), Sp(2n), Spin(n) the isomorphism of fusion rules (Rosso; Levendorskii-Soibelman) is not in Lean. Waiting for the owner's card.
- 2026-12-27. Owner card tap 10:56Z "Open it, merge when checks pass". PR 20565 opened, head 13f2f5af624eb6484bc159e0e86858b4373a9304 (DR-3385).
- 2026-12-27: PR #20565 merged (df8851c746); head 13f2f5af62 is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-math-9804015v2#proposition:6.1` as proved. Corollary 6.2 is proved conditionally: the fusion-ring isomorphism of the paper's references [22], [23] stays an explicit hypothesis, so its claim is not listed as proved. Closed.
