---
# qou-lh8o
$schema: bean/1.0.0
title: "Conjecture conj:lamb-higher-order-terms: derive (or replace) the cited closed-form and tabulated higher-order Lamb coefficients"
status: completed
type: task
priority: normal
tags:
    - lamb-shift
    - compute-accuracy
    - conjecture-tracking
created_at: 2026-12-27T17:05:00Z
updated_at: 2027-01-02T12:06:00Z
parent: b9cj
---

Tracks the open conjecture `conj:lamb-higher-order-terms`
(Lean classes `QOU.StandardModel.LambHigherOrderTerms.CitedClosedFormCoefficients` and
`TabulatedLambCoefficients`, no instance). Do not close while either class is unproved
(AGENTS rule 13a).

Owner: card 2026-12-27 16:51Z, "A. Full math PR" (thread "Close the Lamb shift and Balmer
accuracy gap"). Row: "H Lamb shift, all orders", 1057.838 MHz vs 1057.845(9), -0.77 sigma.

Contributions beyond alpha(Z alpha)^5 (MHz): closed-form +0.212 (Salpeter recoil +0.358,
A62/A61 self-energy logs -0.232, B40 +0.101), tabulated -0.200 (G_SE -0.163, B50 -0.037),
model proton size +0.138 (Cloudy Bag r_E^p = 0.8414 fm), empirical -0.0004.

Open items, largest first:
1. G_SE(2S) - G_SE(2P1/2) = -30.21165 (all-order self energy constant): no derivation in the model.
2. Salpeter recoil and the A62/A61 logs: closed forms are cited, not derived.
3. B50 = -21.55447 and B40: two-loop, cited.
Producer: computations/standard_model/lamb_higher_order_terms_probe.py.

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: relabelled as a remark with citations. Close this bean when the PR merges.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). Done.
