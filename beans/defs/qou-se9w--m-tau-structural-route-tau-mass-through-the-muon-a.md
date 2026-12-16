---
# qou-se9w
$schema: bean/1.0.0
title: 'm_tau structural route: tau mass through the muon-anchored Hecke-energy chain (canonical_mass facade shape, F-factor dressing) instead of raw volume — the guardrail-preferred form for absolute masses'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-mass
    - compute-accuracy
created_at: 2026-08-01T10:35:59Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
---

## Progress (2026-11-16, PR #8200)
- [x] Formalized `anchoredMassResidual`, `ChargedLeptonCrossingCount`, `anchoredMassResidual_scale_invariance`, and `charged_lepton_crossing_progression` in `folio/quantum-observable-universe/lean/QOU/Eightfold/TauAnchoredRatioChiralBraidWritheAndSpectralCubicPowerSums.lean` + 50-dps mpmath witness (`qou_se9w_muon_anchored_tau_ratio_and_scale_invariance`) in PR #8200 (`ec7070e7f1b47f4548cd7f98fc2a7948b28854b0`).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8200, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-16 — Closed in PR #15289 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15289` under owner Option-1 approval.
