---
# qou-33tf
$schema: bean/1.0.0
title: 'Reading (b) of prop:confinement-universality: universality over the photon states that produce the nucleon flavours'
status: scrapped
type: task
tags:
    - quark-state
created_at: 2026-11-15T08:50:21Z
updated_at: 2026-11-20T16:06:50Z
parent: qou-qs0e
---

Owner E1 = (a), 2026-11-15: prop:confinement-universality is now stated definitionally (flavours as input, true by construction). Reading (b) is kept here and is OPEN. Statement: let F be the flavour map from photon coefficients to quark flavours, Phi_N = F^-1(nucleon flavours); universality over Phi_N. Once N = G o F, constancy on Phi_N is automatic, so the content is non-emptiness / geometry of Phi_N. Conditional on F. Sibling 6a (main 137038b94, qou-qs1d/usxh) reports the uud/udd set is EMPTY for sigma-letter photons (net flavour 0; per-letter readout not possible from a sum). If that stands, reading (b) is vacuous for sigma-letter photons. Analysis: docs/audits/2026-11-15-confinement-universality-readings-and-polarization-real-structure.md section 1.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8439, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), narrowed
The block now uses the 4-term photon (1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1), and reading (a) holds by construction. Reading (b) still cannot be stated: it needs a flavour extraction map F from the gamma-gamma pair NF to quark flavours, and no corpus block defines one. qou-usxh was closed by PR 15227 without defining F, and the 2026-11-15 audit section 1 shows that once F exists, constancy on Phi_N is automatic, so all the content is in choosing F. So (b) is a new named choice (F), not an open proof. Asked the owner on a card in the Bohr thread whether to retire (b) to fsh-guts or keep it open as a choice.

## 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), retired
Owner card 18:02Z: "Retire (b) to fsh-guts". Text moved to fsh-guts/retired-readings/knots-particles-confinement/ (bin commit a21058e0266); block note and owner-rulings row on PR 17511 (issue 17510).
