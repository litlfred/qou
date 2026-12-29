---
# qou-lz8b
$schema: bean/1.0.0
title: 'GAP: volume of the modular canonical-lift complement S³ minus (K ∪ trefoil) for Lorenz words'
status: completed
type: task
priority: normal
tags:
    - lorenz-knots
    - canonical-lift
    - bring
created_at: 2026-12-28T00:00:00Z
updated_at: 2026-12-29T12:00:00Z
parent: qou-s028
---

Ghys: T¹(modular orbifold) = S³ minus the trefoil. The complement of the canonical lift of a modular geodesic is S³ minus (K ∪ trefoil), not S³ minus K. The probe for #21080 computed only Vol(S³ ∖ K), which is at most the volume of S³ ∖ (K ∪ trefoil) by Thurston's Dehn filling.

To do: build the two-component link from the Lorenz template, compute its volume, and compare with the Bergeron–Pinsky–Silberman and Rodríguez-Migueles bounds (arXiv 1711.10757) in terms of the word. This is the model case for Bring route 1 (bean qou-lz9c). Literature first: ingest the canonical-lift volume papers into library/ (arxiv.org access may be needed).

## 2026-12-29 done (commit c8a1bbc172, PR #21095)

410 Lorenz words, n = 2..11, Vol(S³ ∖ (K ∪ T)). V1 Whitehead anchor 3.66386237670888 passes (Pinsky–Purcell–Rodríguez-Migueles, arXiv 2307.09409); V1b reproduces their octahedral links (2 v_oct, 3 v_oct). Preregistered V0 (T has the Lorenz trefoil's writhe sign) FAILED; handedness fixed by V1 and stated in the audit doc. Q1 410/410 hyperbolic; Q2 47/47 strict Dehn filling; Q3 no Hui–Rodríguez-Migueles violation; Q5 Spearman 0.632 pass; Q4 (xᵃyᵇ < 7.33) failed, max 10.9485; Q6 no corpus volume match. Audit doc section 5b. Follow-up (link invariants of K ∪ T, where the volume lives) goes to qou-lz7k.
