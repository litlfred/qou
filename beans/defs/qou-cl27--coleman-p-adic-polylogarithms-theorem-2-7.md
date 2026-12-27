---
# qou-cl27
$schema: bean/1.0.0
title: 'Besser-de Jeu Theorem 2.7 (Coleman): existence and uniqueness of the p-adic polylogarithms on P1(C_p) minus 1 and infinity'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-26T21:25:00Z
updated_at: 2026-12-26T21:25:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`s0025-5718-07-02027-3#theorem:2.7`. Builds on the unmerged branch of qou-bs21.

Plan: rigid functions as convergent power series (composition, primitives); Li_n^(p) as a power series in 1/(1-z) of
radius p^(1/(p-1)) by recursion, its value at z = 0 from the Mahler expansion of x^(-n) on Z_p^x; constants on residue discs from
h - p^(-n) h(z^p) = f; near 1 the form -log(1-z) log(z)^(n-1)/(n-1)! + rigid, near infinity the inversion formula;
independence of log from Laurent series by averaging over roots of unity. No scored value uses it.

## Done when

- [x] Existence
- [x] Uniqueness, and Li_n^(p) independent of the branch
- [x] C_p as the stated case
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-26: proved on branch `claude/coleman-polylog` (12eba759c7, on top of the qou-bs21 commit 9c5917ac98), not pushed: the PR
waits for the owner's card. Patch: project files `cited-results/patches/0003-*`. `MathlibExt.ColemanPolylog.coleman_padicComplex`
states the theorem over C_p, with the existence of a branch; `coleman_polylog` is the version over any complete ultrametric field
over Q_p with roots of unity, dense value group and residues algebraic over the prime field. A field is needed: Li_0 = z/(1-z) at
every z != 1. Checks against main 5eab06f5c2: 118 modules compile, axioms propext/Classical.choice/Quot.sound, citation audit
"proved", 16 ratchets clean, KG-UPDATE PASS, deletion guard OK, no duplicate names, preflight pass. Rebase before the PR.

2026-12-26: PR #20282, stacked on #20281, all checks clean, labelled ready-to-merge; owner card 23:19Z 'Open and merge all three' (DR-2879).

2026-12-27: PR #20282 merged; Theorem 2.7 is on main with its `Cited result:` line.
