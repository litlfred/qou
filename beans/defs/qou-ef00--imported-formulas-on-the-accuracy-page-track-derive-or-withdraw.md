---
# qou-ef00
$schema: bean/1.0.0
title: 'Imported formulas on the accuracy page: track each, derive it from the model or withdraw the row'
status: in-progress
type: epic
priority: high
tags:
    - accuracy
    - external-formula
    - fit-reduction
parent: qou-10v9
created_at: 2026-12-31T15:45:00Z
updated_at: 2027-01-01T05:05:00Z
---

Owner, 2026-12-30, verbatim: *"imported formulas need to be tracked and derived."* Owner card tap 2026-12-30: *"1 External formula (Recommended)"* (status word for these rows).

Ledger: `docs/audits/2026-12-30-imported-formula-ledger-bridge-rows.md` (PR #21758, not merged at the time of writing). 80 rows of ACCURACY.md cite a Lean "Bridge" module and evaluate a literature formula at model values; they are grouped by module into the 78 child items qou-ef01 to qou-ef78.

Rules for every child: no new fitted or selected quantity; preregister any probe; measured values stay out of proofs; a famous external conjecture stays external.

Not covered yet: rows of the 2026-12-24 to 12-26 wave that cite no Bridge module; the 26 bridges reviewed in PR #21761 that the scorecard does not cite.

2026-12-31: created by the scorecard-audit session (session_01EucfRoPjLK5N2ghvXT4GRo) on the swarm manager's assignment (qou-sw31). The children are script-made from the ledger; only 20 of the 80 rows were read by hand.

2026-12-31 16:05Z (session_01EucfRoPjLK5N2ghvXT4GRo): children qou-ef79 to qou-ef86 added for 12 further rows (8 modules), owner tap "A Same treatment (Recommended)"; follow-up PR #22224 (draft, stacked on #21758). PR #21758 owner-approved for the merge queue at head 49bc6ae556 (tap "Approve both (Recommended)", relayed). Note: the first push of ef00..ef78 at 15:37Z was rejected and went unnoticed; they reached the branch at about 16:03Z.

## Sub-Epic Organization (2027-01-01)

Per owner approval (`2027-01-01`, Option 2), all `88` items `qou-ef01`–`qou-ef88` remain `status: todo` with exact IDs intact (for `qou-sw31`, `#21758`, `#22224`) and are grouped under 6 domain sub-epics:

| Sub-Epic | Open Children | Domain |
|---|---:|---|
| `qou-efd1` | 17 | Imported formulas: Electroweak, Higgs, Neutrinos & BSM |
| `qou-efd2` | 14 | Imported formulas: QCD, DIS & Hadron Spectroscopy |
| `qou-efd3` | 13 | Imported formulas: Flavour Physics, CKM & Rare Decays |
| `qou-efd4` | 18 | Imported formulas: Nuclear Structure, Beta Decay & Nucleon Mass Split |
| `qou-efd5` | 15 | Imported formulas: QED, Lepton g-2, Atomic, Molecular & Condensed Matter |
| `qou-efd6` | 11 | Imported formulas: Gravity, Black Holes, Astrophysics & Cosmology |
