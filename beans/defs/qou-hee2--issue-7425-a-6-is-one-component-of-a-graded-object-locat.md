---
# qou-hee2
$schema: bean/1.0.0
title: 'Issue #7425: χ(A) = −6 is one component of a graded object — locate the implicit scalar assumption, and add the HH / HKR / Chern / trace exposition the chain needs'
status: completed
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T18:30:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/7425 (no bean was named in it).
Merged PRs that reference it: #7426, #7429, #7430.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner ask, 2026-09-15, picking up the stalled χ / tr(id_A) session (#7414, #7421, #7422, #7423) and the antipode session (#7420, #7424).

## The mathematical question

`χ(A) = −6` is derived from the axioms as a **scalar** (#7414 records the chain: observability kills `HH⁰`, Frobenius–Hopf self-duality + Van den Bergh/Yekutieli + Drinfeld rigidity give `HH² ≅ k`, then Riemann–Roch). The owner's concern is that the scalar is probably **one component of a larger graded object** — the Chern character `ch(A) ∈ HH_0(X) ≅ ⊕_i H^i(X, Ω^i)` (HKR), or the class `[A] ∈ K_0` with `χ: K_0 → ℤ` as its descent — whose other components may or may not vanish, and that the corpus may have assumed the vanishing implicitly or explicitly.

The only two consequences of `−6` the framework actually needs are (i) the **genus** `g = 4` (to reach Bring's surface) and (ii) **dimension counts** such as the knot-operator space. So the question is whether either of those can be read off the larger object without first collapsing it to a number.

## Scope of this tranche

1. Survey where the corpus defines / assumes / uses: Hochschild homology and cohomology, HKR, distinguished triangles, Chern character (explicit `\mathrm{ch}` notation) and its relation to χ, the categorical trace into `HH_0` as a generalised trace, χ as an alternating sum vs χ as the functional `K_0(X) → ℤ`, `HH_n(X) ≅ ⊕_i H^i(X, Ω^{i+n})`, the non-abelian Stokes / Yekutieli setting (DG categories, non-abelian Čech–de Rham), Fourier–Muka

[... truncated; see the issue]

2026-12-04 triage (thread "Fix repo hygiene beans from watch batch 1"): Settled: the chi(A) = -6 graded-object exposition and the implicit scalar assumption landed in #7426, with follow-ups #7429, #7430.
