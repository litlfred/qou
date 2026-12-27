---
# qou-nt00
$schema: bean/1.0.0
title: 'Milestone: N-table to zero — strangle the named-choice register'
status: todo
type: epic
priority: high
tags:
    - named-choices
    - strangler
created_at: 2026-12-04T16:00:00Z
updated_at: 2026-12-27T13:28:02Z
parent: qou-0uga
---

Owner, 2026-12-04 15:52Z (msg cmsg_01CLiYvjTLE97k3bqmy2GDQM9hnUueyp8VBtbJWs9miYp7), verbatim: "make that a milestone-- Ntable to strangle". Goal: the register of named choices (folio/quantum-observable-universe/introduction/intro-named-choices.md) drains to zero: every choice is derived, merged, or moved to a cited premise. Ratchet: scripts/named-choices-ratchet.py --check (baseline scripts/named-choices-baseline.json, strict gate `named-choices` in scripts/lean-qa.py); the active count only goes down. Changing or retiring a choice needs the owner's card.

Count history: 27 (Dec 3) → 23 (Dec 4, owner card "All three": N27 from N28, N10 into N9, N6/N7 into N5; PR #11326).  → 24 counted after N30–N45 were registered (Dec 5–7) → 22 (Dec 7, owner card option A: N3 derived from N1/N2, N40 relabelled a fit; PR #12869).  → 20 (Dec 7, owner card option A: N32 derived under Route A, N11 into N35/N36; PR #12910).

One epic per group: qou-nt01 Orientation (N29), qou-nt02 Neutral words (N1–N3), qou-nt03 Lepton words (N5, N8), qou-nt04 Quark and hadron words (N4, N9, N11, N26), qou-nt05 States and electroweak (N12, N13, N15), qou-nt06 Mass tower (N16–N21, N23–N25), qou-nt07 Gravity (N28; research child qou-nt09 Clifford route).

Claimed 2026-12-07 13:50Z by thread 'Drain the N-table to zero' (session_01Qmmkt7prEDPE37qVLf7vm3): ratchet fix PR #12869 (issue #12868); triage of the 24 counted choices and a closure card to the owner.

## 2026-12-07 — staffing census (thread "Staff every remaining open gap")
The thread that claimed this milestone ('Drain the N-table to zero') has finished its pass with PRs #12869 and #12910 open (24 → 20 once both merge; main still shows 29 rows against a stated 24, which #12869 fixes). The remaining 20 choices have no live owner; a dedicated thread is requested. Gravity N28 (qou-nt07) is worked by 'Derive the Standard Model scope' (qou-5fdx).

Released 2026-12-07 16:20Z by thread "Drain the N-table to zero": PRs #12869 and #12910 merged; register at 20 (N3, N40, N32, N11 off). Left open: N15 layer call (−0.54 % electroweak), N2 exchange restatement, N24 sign, N44 few-cell end, N26 minimality.

- 2026-12-09T08:17Z (merge-steward): Landed Domain 1 N-Table Post-Landing Mega-Closure (counted named choices `19 -> 15` [`-4`], active IDs `23 -> 17` [`-6`]: `N2<=N1, N8, N15, N30->N34, N33->N13, N42->N12+N34, N48, N49->N47` retired; `12/12` strangler ratchets clean) and landed on `origin/main` via PR #13288 (`d1042911073955ddbc33ea21a8fc04e22c7d3377` -> `0ad6682ac1f3b172cf5533c1b91f0bebd33cf679`).

- 2026-12-13T19:00Z (thread "Close the N-table choices"): regrouped by root on the owner's "y" (cmsg_011bkBLBMGfXd4kzKFRJBWKuNesaQUmEBvf5awDyzjwLL5). Six root epics added: qou-nr26, qou-nr46, qou-nr18 (N18 and N20), qou-nr43, qou-nr64, qou-nr67; qou-nk50 moved under qou-nr46. The older group epics qou-nt01 to nt07 stay as history and are not deleted; count is 19 (N1 a Reading, N51 a selected constant), seven roots.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Milestone demoted to an epic under qou-0uga; children unchanged.

## 2026-12-23 — thread "Narrow the open N-table derivation gaps" (https://claude.ai/code/session_01Qmmkt5KtPtDigr7KY9h8VB)
Top level of the register worked through: PR 18345 (N20 and the dependency links of N64, N69) and the PR for issue 18371 (N18, N26, N28, N34, N43, N47, N64, N69 narrowed; N70 becomes a definition). After both: 15 active, seven at the top level (N18, N20, N26, N28, N34, N43, N47). Follow-up not started: the massless Green function on the A4* lattice (N64) from LatticeGreen.existsUnique_green, now on main.

- 2026-12-26T16:22Z (thread "Narrow the open N-table derivation gaps"): PR #18345 (N20) merged 2026-12-24. PR #20033 (draft, issue #18371) carries the proofs for the top-level rows and one narrowing sentence per row; no count changes. Open owner card: N70 as a definition or a choice. Draft text for the definition: /mnt/project-files/n-table-gaps-2026-12-23/n70-definition/.

- 2026-12-26T22:26Z (thread "Narrow the open N-table derivation gaps"): owner tapped "Merge it" for PR #20033 (ready, waits for the merge manager), "Add clause, retire N63" and "Make it a definition" (N70). Issue #20191 carries both; count 15 to 13. Patch on top of #20033: /mnt/project-files/n-table-gaps-2026-12-23/n63-n70-pr/.

- 2026-12-27T11:50Z: PR #20033 merged. PR #20613 (issue #20191) opened: N63 into N64, N70 a definition, count 15 to 13. It also corrects the n = 10 colour weight (owner tap 2026-12-27 10:59:48Z "Correct text, add proofs"): the Bring resolvent is not a normalised colour weight for q > 1. Open: a derivation of the coefficient 1/2 - delta/4.

- 2026-12-27T13:28Z: PR #20613 merged (N63 into N64, N70 a definition, 13 counted).
