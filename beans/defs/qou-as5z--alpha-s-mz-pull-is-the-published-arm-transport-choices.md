---
# qou-as5z
$schema: bean/1.0.0
title: "α_s(M_Z) −2.37σ comes from the published arm's thresholds and its 2L/4L averaging, not from Λ^(3)"
status: completed
type: task
priority: high
tags: [accuracy, alpha_s, qcd, scorecard]
created_at: 2026-12-27T18:25:00Z
updated_at: 2026-12-29T19:18:34Z
---
## What
Scored row "Strong coupling α_s(M_Z)" (Selected, ACCURACY.md [18]): 0.115863, −2.37σ. The producer is `computations/standard_model/strong_coupling_upward_rg_probe.py`, arm `dressed_pure_q0_thresholds`.

## Finding (preregistered 775fe848d8, result 7d8dc1c867, `computations/probes/alpha_s/PREREGISTRATION.md`)
- Λ^(3) = 327.34 MeV is −0.27σ against FLAG, so the pull is not in the anchor.
- Thresholds at m_τ and [3]m_τ stand in for m̄_c(m̄_c) and m̄_b(m̄_b). The corpus gives 1275.7 and 4175.79 MeV, both Selected. This choice accounts for −1.68σ.
- Averaging the 2-loop and 4-loop values accounts for −0.96σ. The literature runs at the highest order available.
- Same Λ^(3), corpus thresholds, 4 loops: **0.118243, +0.27σ**. Insensitive to the quark masses (−2.5e-5 per 10 MeV in m̄_c).

## Open / done when
- The owner decides on a card whether the published arm moves to corpus thresholds at 4 loops. The row stays Selected either way.
- Coupled system: m̄_b's running uses an α_s mid value, so iterate to a fixed point if the arm moves.
- 5-loop β is not implemented (≲1e-4).

## 2026-12-29 — owner ruled option 1; wired in PR #21496
The owner replied "go" on the card and the reply was read as option 1, "Corpus thresholds, 4 loops". PR https://github.com/litlfred/qou/pull/21496 (issue #21495) makes `dressed_corpus_quark_thresholds` the published arm:
- thresholds: m̄_c 1275.709 MeV, m̄_b 4175.793 MeV, read from their witnesses;
- 4-loop result: α_s(M_Z) = 0.118243 (+0.27σ) and α_s(m_τ) = 0.3230.

Six downstream readers were re-run. Only the strong-coupling row and the note [14] B-test moved, from 0.2302 to 0.2297. The row stays Selected. Close this bean when the PR merges. The coupled m_b/α_s system is still one pass, not iterated.

## 2026-12-29 — PR 21496 merged (18:27Z). Published arm is the corpus-threshold 4L value 0.1182427 (+0.27σ). Done.
