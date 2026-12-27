---
# qou-fu12
$schema: bean/1.0.0
title: 'Fulman math/0305423 Theorem 1.2: Berry-Esseen bound for Kerov central limit theorem under Plancherel measure'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T08:07:00Z
updated_at: 2026-12-24T08:07:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-math-0305423v3#theorem:1.2`, cited by `mass-archimedean-realisation/jet-convergence-classical-limit.md`.

Plan (not Fulman's route by Stein's method): the content sum of the Plancherel growth process is a martingale whose
conditional variances are constants (Kerov's transition moments 0 and q). A recursion for the characteristic function,
then Esseen's smoothing inequality, which is already proved in the corpus. Frobenius' formula links the content sum to the
character ratio. No scored value uses the theorem.

## Done when

- [x] First, second and averaged fourth moments of the transition measure
- [x] Bound for the characteristic function
- [x] The theorem with the cited constant, for the character of the Specht module
- [x] No sorry, standard axioms only, ratchets clean, merged

2026-12-26: proved (`fulman_theorem_1_2`, `kerov_clt_rate`), rebased onto main 5eab06f5c2, repository checks running. The pull
request needs a new owner answer, because the window for proof-only pull requests ended on 2026-12-24 at 15:59 UTC.

2026-12-26: PR #20235 open on main f29045c232, all checks clean, labelled ready-to-merge (owner card 22:12Z, 'Open this one only').

2026-12-27: closed. PR https://github.com/litlfred/qou/pull/20235 is merged on main; the cited-result audit listed the claim as proved at its head 68d989a960.
