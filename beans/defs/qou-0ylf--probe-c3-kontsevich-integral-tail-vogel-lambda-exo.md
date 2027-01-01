---
# qou-0ylf
$schema: bean/1.0.0
title: 'PROBE C3: Kontsevich-integral tail / Vogel Lambda exotic non-Lie weight system as the residue'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-07T17:20:59Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-b1je
---

res!=0 is beyond every finite Vassiliev order (PR #4511 sharpening). Attack the COMPLETION: the universal Vassiliev invariant (Kontsevich integral) lands in the graded completion of chord diagrams; Vogel's algebra Lambda has EXOTIC elements not realized by any Lie(super)algebra weight system = genuinely non-algebraic, non-trace, beyond-finite-order. If the QOU residue is an exotic non-Lie Vogel element it hits all three wall clauses at once. Concrete object to probe, not a re-encoding of hardness.


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: OPEN.** Not a c_3 bean. "C3" is a probe label in the P≠NP-wall series. Re-parent to qou-b1je beside qou-qd27. Untouched as an attack.

Evidence: Empty of evidence. No probe, witness or audit mentions Vogel/Kontsevich for this residue. **Misfiled:** "C3" is the third item of the PROBE C1–C4 series and has nothing to do with c_3. Its `res` is the P≠NP-wall HH₁ residue (`docs/audits/2026-08-07-probe-c4-bring-adjoint-torsion-framing.md` L10-13; #4511 `not_trace_of_separates_commutator`). Sibling `qou-qd27` (PROBE C4) is parented under `qou-b1je` (EPIC P≠NP-in-QOU).

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

## 2026-11-15 — moved to E7 (open-problem leftovers)

Re-parented `qou-avtq` → `qou-b1je` (EPIC P≠NP-in-QOU), as the 2026-10-10 re-check recommended, beside its sibling `qou-qd27` (PROBE C4). Status stays `todo`: the probe has never been run and it bears on an open conjecture (§13a).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Probe never run. Its `res` is the P!=NP-wall HH_1 residue (2026-10-10 re-check), not a mass or c_3, so no physics ruling bears on it.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qou-b1je` (P≠NP-in-QOU) per owner Option B (2027-01-01); key technical summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
