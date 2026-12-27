---
# qou-bs21
$schema: bean/1.0.0
title: 'Besser math/0006051 Proposition 2.1 and Corollary 2.2: p-adic polylogarithms reduce to finite polylogarithms'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T08:55:00Z
updated_at: 2026-12-24T08:55:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim ids
`arxiv-math-0006051v1#proposition:2.1` and `arxiv-math-0006051v1#corollary:2.2`, both cited by
`quantum-observable-universes/q-dilog-three-contexts.md`.

Plan: Coleman's Li_n enters through its two defining properties, the power series on the open unit disc and a rigid
analytic Li_n(z) - Li_n(z^p)/p^n (a power series in 1/(1-z) with coefficients tending to zero). Comparing coefficients
modulo p^m gives the formula with the measure mu_z, so Coleman's formula is proved too, not assumed. No scored value uses
the results.

## Done when

- [x] Proposition 2.1: values in W, and the reduction (1-z^p)^{-1} li_n(z)
- [x] Corollary 2.2: roots of unity
- [x] W = the Witt vectors as an instance
- [x] No sorry, standard axioms only, ratchets clean, merged

## Proved 2026-12-26

`besser_proposition_2_1`, `besser_corollary_2_2` in `QOU/Transcendental/MathlibExt/PadicPolylog/`, 25 new files, commit 15dd2a001c
(local branch `claude/besser-padic-polylog`, patch in the project folder `cited-results/patches/`). The values lie in any
complete ultrametric normed commutative Q_p-algebra; W is the ring of Witt vectors of any perfect field of characteristic p.
Coleman's formula is proved from the two defining properties by the Mahler basis, and `exists_isColemanPolylog` shows that
a function with these properties exists for n >= 1. For p = 2 the source's step "the order of alpha is prime to p" fails for
alpha = -zeta; the corollary is stated for odd p, and for every p when alpha^(p^r) = alpha. Pull request: needs the owner's answer.

2026-12-26: restated over every perfect commutative ring of characteristic p (field-free Witt algebra; hypothesis: the map W -> R detects divisibility by p, automatic for a field). Branch claude/besser-padic-polylog, local commit 9c5917ac98 on main 5eab06f5c2 (27 Lean files), not pushed; patch /mnt/project-files/cited-results/patches/. Audit: proposition 2.1 and corollary 2.2 proved. Waits for the owner's answer on opening the pull request.

2026-12-26: PR #20281 on main 8276dc3b61, all checks clean, labelled ready-to-merge; owner card 23:19Z 'Open and merge all three' (DR-2879).

2026-12-27: PR #20281 merged; both claims are on main with their `Cited result:` lines.
