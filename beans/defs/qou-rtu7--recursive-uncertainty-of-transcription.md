---
# qou-rtu7
$schema: bean/1.0.0
title: 'Recursive uncertainty of a transcription, from the central leftover'
status: in-progress
type: task
priority: normal
created_at: 2026-12-28T05:12:00Z
updated_at: 2026-12-28T05:12:00Z
parent: qou-qilp
---

litlfred, 2026-12-28 04:35Z: *"we cant expect perfect tiling at center ... that should help tighten recrursion on DEFINTION of uncerintiyt in an transcrition process."* Issue #21200. Lean and note approved by card 05:08:38Z, "Lean and note only"; the paper does not change.

Done in Lean (`QOU.LiftingDescent.RecursiveUncertainty`): the leftover is central and unseen; E_0 = eps, E_(n+1) = L_n E_n + delta_n with closed form and bounds; order of two costs is safe when the uncertainties are smaller than their difference.

Open, do not close: the size of delta_n (delta_n = D hbar^n is a choice), the value of L_n, and a crossed module for the paper's own transcription at each level.

## Done when
delta_n and L_n are derived from the paper's transcription or shown to be free, and litlfred has decided whether the definition enters the paper.


## 2026-12-28: observation defined in the category

Draft PR #21350 (issue #21349) defines intention and observation by cup, wrapping and cap, and renames the old pair to def:probe-increment. Not merged; merging needs litlfred's approval. Still open: deriving psi -> e^w psi e^(-w) from the new definition, and the step size of the recursive uncertainty.
