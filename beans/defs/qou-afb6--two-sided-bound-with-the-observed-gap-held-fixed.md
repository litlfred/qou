---
# qou-afb6
$schema: bean/1.0.0
title: 'Two-sided bound uniform in volume, with the observed gap held fixed instead of the bare gap'
status: in-progress
type: task
priority: high
created_at: 2026-12-29T21:10:00Z
updated_at: 2026-12-29T21:50:00Z
parent: qou-afb0
---

Branch claude/fine-structure-remainder-bound-2026-12-29. Thread "Bound the fine-structure constant's correction series". Notes: /mnt/project-files/fine-structure-bound-2026-12-29/.

## 2026-12-29
By hand (Brascamp-Lieb): P >= X - tB/2 - t g^2/(1 - t g) when t g < 1. Useless at q0 with the bare gap: loops are about 120 links long and the photon shifts the gap.

## 2026-12-29 (from the afb6 thread, appended by the afb4 thread)

PR 21622. Proved: dressed ceiling and lower-side algebra. By hand: Mecke loop-soup identity and remainder bound R_ν. Negative at q0: the e^{tQ/2} factor makes the lower side useless for long loops, and it is not uniform in volume. Open conjecture (grid-observed): P ≥ X̂ − t<K̂,CK̂> with X̂ = Σ wβ² e^{−tQ/2}, K̂ = Σ wβ e^{−tQ/2} J. Audit: docs/audits/2026-12-29-fine-structure-two-sided-bound.md.

## 2026-12-29 (PR https://github.com/litlfred/qou/pull/21618, uniform-bound audit, sections 3a and 3b)
Spinless, d >= 4: M <= M_obs <= U(M), a ceiling from Jensen with a free reference gap (corrected after an independent check; the first version was empty), and from it a two-sided bound on the response with the observed gap, uniform in the volume, width of order t. By hand. It is empty when the observed m² is below about 0.465 t; at q0 it is (0.0218 against 0.0427). Open: a bound that works when the photon makes most of the gap; spin 1/2.
For a spinless strand a negative bare m² does not exist in large boxes (Z is infinite). Open: a positive lower bound for the observed gap at bare m² = 0. See also https://github.com/litlfred/qou/pull/21622.
