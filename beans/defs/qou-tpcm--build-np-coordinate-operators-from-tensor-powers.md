---
# qou-tpcm
$schema: bean/1.0.0
title: Build the n-p coordinate operators from the braid generator on a tensor power (drain the admitted T4 files of PRs 15489, 15821)
status: completed
type: task
priority: low
created_at: 2026-12-19T10:30:00Z
updated_at: 2026-12-25T14:34:02Z
parent: qou-rtxm
---

Owner card tap 2026-12-19 10:22Z (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuYBpHHnTQcnGokqANT6KnPt, card cmsg_011bkBLBMGfXd4kzKFRJBWKu6T5KqnxLp14KRivUsj27rV), option "Admit the coordinate files".

ADMITTED (Strangler-admit lines in the PR bodies):
- PR 15489: QOU/MassTheory/NucleonAetherLink.lean, QOU/Nuclear/NPBoundElectronMarkovRatios.lean, QOU/Nuclear/NPChargeSymmetryTheta.lean, QOU/Nuclear/NPPremiseNTwoStrand.lean (T4: explicit 3x3/4x4/8x8 entries and weight-space traces); QOU/Nuclear/NPPremiseNSuperselection.lean (T3: linear functionals).
- PR 15821: QOU/MassTheory/FlipSymmetryGenInverse.lean (T4: concrete Hecke generator on Fin n -> Bool).

Bare-ring halves already split out: NPChargeSymmetryThetaMonoid (any monoid), NPSectorTracialState (any ring with matrix units).

DONE WHEN: each admitted operator is constructed from the braid generator on a tensor power (or the Markov traces are computed in a bare-ring Hecke algebra) and the file drops to T3 or below; or the owner retires the bean. Do not recode entries as plain functions to evade the matrix-use detector.



## 2026-12-24 06:35Z claimed
Claimed by 'Close mass, binding and spectra gaps' (06:30Z refill).

2026-12-24 07:20Z: PR #18750 (issue #18748). All six files were already at T3; the operators in four of them are now compressions of the braid generator genEnd on V^(tensor n) to lists of words (new file QOU/MassTheory/TensorPowerCompression.lean), coordinate lists are lemmas, and the bound-electron Markov values are traces on V^(tensor 4). NPPremiseNSuperselection and FlipSymmetryGenInverse already met the condition. Open: the merge checks.

2026-12-24 07:35Z: litlfred admitted the new file (card "Admit the file"); PR #18750 head 0d6fb2b4df06 passes all merge checks and is with the merge steward (session https://claude.ai/code/session_01Qmmkt6k3yH2fpEdS6Y95m3).

## 2026-12-25 — completed (thread "Drain work items on epics")
PR #18750 merged: the operators are compressions of the braid generator genEnd on V^(⊗n) (QOU/MassTheory/TensorPowerCompression.lean). On main 0efa0ec19c, scripts/pre-transcription-audit.py lists NucleonAetherLink.lean and NPBoundElectronMarkovRatios.lean at T3, and the other admitted files are not flagged above T3. Done when is met: each file is at T3 or below and is built from the braid generator.
