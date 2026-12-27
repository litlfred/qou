---
# qou-mu14
$schema: bean/1.0.0
title: 'Murakami, Theorem 1.4: the asymptotics of the colored Jones polynomial of the figure-eight knot at exp((u + 2 pi i)/N)'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T16:00:00Z
updated_at: 2026-12-27T16:00:00Z
parent: qou-sfms
---

Claim `arxiv-1102.3530v1#theorem:1.4`, real u with 0 < u < log((3 + sqrt 5)/2). Lane R5-N1, session_01Qmmkt7GhxfXaiusooQkKNJ.

Route (new, with no Faddeev integral): J_N = sum over 0 <= k < N of P(k), P(z) = e^{uz} (e^{w-u}; p) / ((1 - e^{-u}) (e^{-w-u} p; p)), w = z h, h = (u + 2 pi i)/N, p = e^{-h}. Since Re h > 0, the logarithm of (x; p) has the elementary expansion -Li2(x)/h + log(1-x)/2 + O(1/N) in the disc |x| <= r < 1. The sum is an integral over the rectangle 0 <= Re w <= 2u, 0 <= Im w <= 2 pi (shifted by half a step) with the kernel 1/(1 - e^{2 pi i z}). On the left side w = iy the exponent is i G(y) N/(u + 2 pi i) with G real, G'(y) = log(2 cosh u - 2 cos y), so Laplace's method applies at y = 2 pi - theta, cos theta = cosh u - 1/2. On the other sides the exponent is strictly smaller; for |x| > 1 this uses the inversion of the theta function.

2026-12-27: Fully proved, 114 files, standard axioms only; branch claude/cited-results-murakami-1-4 (local) and patch in project files; checks running, then a decision card.

2026-12-27: Opened as PR 20894 (head 7d0545798f), handed to the merge thread.

2026-12-27: PR 20894 merged into main (merge commit 9a6808a5c8). The cited-result audit on main bc5eac3444 reports theorem 1.4 as proved.
