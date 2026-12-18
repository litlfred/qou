---
# qou-mib7
$schema: bean/1.0.0
title: 'Diatomic bond length and spectroscopic constants: derivation leads (issue 13793)'
status: todo
type: epic
parent: qou-0uga
priority: normal
created_at: 2026-12-12T17:13:49Z
updated_at: 2026-12-15T16:00:00Z
---

Epic for issue #13793 / #13867. PRs 13794 (merged), 13851, 13868. Scope (a), Conditional at most. Open class BondLengthIsPressure (BondLengthFromPressure.lean), BoundStateZeroPressure, DiatomicWeightIsChannelSum. Audits: docs/audits/diatomic/.

Unit erratum: bond rule unit is lambda_C/alpha^2 = hbar c/E_h (Hartree length), not lambda_C. No conclusion changes. docs/audits/diatomic/2026-12-12-unit-label-erratum.md

Unit erratum: rule unit is lambda_C/alpha^2 = hbar c/E_h; no conclusion changes. See docs/audits/diatomic/.


## 2026-12-13 — Unit erratum
Bond rule unit is lambda_C/alpha^2 = hbar c/E_h; no conclusion changes. Two-channel W and GS count notes as in qou-m6pc / qou-80vo.

## Filed 2026-12-15

Filed under milestone qou-0uga (Physics scope (SM / eightfold way)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").
