---
# qou-rs25
$schema: bean/1.0.0
title: 'Ramis-Sauloy Proposition 2.5: the unique summation of the formal gauge transformation in the direction c'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-26T22:55:00Z
updated_at: 2026-12-26T22:55:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0611521v1#proposition:2.5`. Theorem 3.8 of the same paper is proved already (qou-rs38).

Plan: Laurent expansion of a Banach-valued function holomorphic on C*; the equation G(qz) - M G(z) = V(z) has one holomorphic
solution when no power of q is in the spectrum of M; theta function with simple zeros exactly on -c q^Z; the triangular system by
descending induction on the block; F_ij = theta_c^(mu_i - mu_j) G_ij.

## Done when

- [x] Existence
- [x] Uniqueness
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-26: proved on branch `claude/ramis-sauloy-prop-2-5` (a9c299b47a, on main a526fdaa2e), not pushed: the PR waits for the owner's
card. Patch: project files `cited-results/patches/0004-*`. `MathlibExt.QDiffSummation.ramis_sauloy_proposition_2_5` states it over C
for finite-dimensional blocks and U holomorphic on C* (the source takes Laurent polynomials); `exists_summation` and
`IsSummation.unique` hold for Banach spaces; the rescaling identity `QDiffGauge.rescaled_iff` is over any commutative ring. Checks: 26
modules compile, axioms propext/Classical.choice/Quot.sound, citation audit "proved", 16 ratchets clean, KG-UPDATE PASS, deletion
guard OK, no duplicate names, preflight pass. Theorem 3.5 of the paper (the alien derivations lie in st(A)) stays open.

2026-12-26: PR #20284 on main 8276dc3b61, all local checks clean; owner card 23:19Z 'Open and merge all three' (DR-2879).

2026-12-27: PR #20284 merged; Proposition 2.5 is on main with its `Cited result:` line.
