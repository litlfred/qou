---
$schema: folio-memory/v1
id: one-tolerance-cannot-serve-anchor-separations-four-orders-apart
label: trap
summary: "one tolerance cannot serve anchor separations four orders apart"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Writing that audit, my first draft used a single 1e-6 relative window. The
proton/muon gap is 1.16e-8, so the window was ~100x too wide — and it did NOT
blur the answer, it **silently returned the first candidate**: the retired
MUON pin was reported `proton` on 21 lines of one file.

There are FOUR anchors, not two — three different numbers are all called "the
muon q0" (retired self-certified pin; lepton-tower at CODATA 2018; at CODATA
2022), diverging at the 13th significant digit. The separations:

    proton vs any muon            1.16e-8
    muon-retired vs -codata2022   7.7e-11
    muon-retired vs -codata2018   2.8e-12

Hence three windows, and an explicit `ambiguous` verdict when a value matches
more than one. A pin truncated to 8 significant digits is `1.1099785...`,
which is a prefix of every anchor and is genuinely unattributable — say so
rather than assigning it to the nearest.

General form, worth more than the instance: **a tolerance looser than the
separation it is meant to resolve does not produce an uncertain answer, it
produces a confident wrong one.**

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
