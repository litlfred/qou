---
# qou-sd9s
$schema: bean/1.0.0
title: 'Settle conj:muon-lepton-relation: Lepton relation for the muon mass'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:40:14Z
updated_at: 2027-01-01T19:22:00Z
parent: qou-dtg4
targets:
    - 'conj:muon-lepton-relation'
    - 'rem:vol41-from-connector'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/muon-lepton-relation.ts` (conj:muon-lepton-relation, "Lepton relation for the muon mass"). Lean carrier: `QOU.MassTheory.MuonRelation.MuonLeptonRelation`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-14 — leading order derived, exactness is the calibration (thread "Derive the muon mass relation")
Owner card 19:37Z "Label as derived leading order". Vol(4_1) comes from the connector g = mu e^-1 (bundle = 4_1 complement, rem:vol41-from-connector); 1/hbar_q^2 is the derivative readout of the leading exponent Vol/hbar. Next orders are nonzero (one loop +7.3 %, Ohtsuki 2-3 loops 2.4e-5), so the exact identity at q0 is a truncation. A Q(q)-valued ring mass can match Vol/hbar^2 for all q only if Vol(4_1) is rational (open). Block reworded; stays a conjecture. Report /mnt/project-files/muon-relation-2026-12-14/report.md.

## 2027-01-01 — claimed (thread "Explain the muon–proton 211 ppb gap")
Claimed 16:55Z at the coordinator's request; no earlier claim found in open PRs or on this bean. Working branch `claude/settle-muon-lepton-relation`. Plan: sort the block under the relabelling rule of 2027-01-01 (proved part as a proposition with Lean, the rest as a choice or a reading). PR #22468 left this block out. Page and status changes wait for the owner's card.

2027-01-01 17:26Z: owner tapped "Split it, mark the row Selected"; 17:50Z "Yes, mark the tau Selected". PR #22524 (on top of #22503). The target is now def:muon-lepton-relation with prop:muon-law-and-its-unit. Close when it merges.

## 2027-01-01: closed

PR #22524 merged 19:20Z. The muon relation is a definition (a choice), with what is proved about it in prop:muon-law-and-its-unit. The 211 ppb residual and the three underived parts of the choice stay open; thread "Resolve the muon's mass choice" works on them. Closed as settled by definition, not as derived.
