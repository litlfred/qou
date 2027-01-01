---
# qou-ii93
$schema: bean/1.0.0
title: 'Settle conj:site-packed-charge: Nuclear charge sits on packed sites one bond apart'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:45:08Z
updated_at: 2027-01-01T18:00:00Z
parent: qou-dtg2
targets:
    - 'conj:site-packed-charge'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/site-packed-charge.ts` (conj:site-packed-charge, "Nuclear charge sits on packed sites one bond apart"). Lean carrier: `QOU.Nuclear.CoulombSiteSum.SitePackedCharge`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math. Verdict: open; card M. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2026-12-23 results (thread "Derive the nuclear charge distribution")

Branch claude/project-thread-z2s5g1, audit docs/audits/2026-12-23-nuclear-charge-distribution.md. No PR yet: the owner is asked first. Bean stays open.

ChargePlacementMirrorLaw.lean, SiteCentredThreeFour.lean: the mirror law needs only equal one-site proton occupation, and for all symmetric pair potentials on 3 or more sites this is exact (iff). On mutually touching sites it holds for every state. It is independent of the sites, the potential and Z. At A = 3, 4 the site-centred ball differs from the triangle and tetrahedron. Missing: spacing (N47), charge on the sites, equal occupation.

2026-12-23: these results are in PR https://github.com/litlfred/qou/pull/18432 (issue #18431).

Claimed 2027-01-01 17:05Z by thread "Settle the Coulomb lattice conjectures" (epic qou-dtg2: af5p, ii93, jzsq, nkm8, x5zq). Plan: prove or refute, then sort under the one-rule ruling of 2027-01-01; no page change without the owner's card.

Result 2027-01-01 (branch claude/coulomb-lattice-conjectures-2027-01-01, not merged): a choice of the model, so `def:site-packed-charge`; the mirror law is the proved `prop:equal-occupation-mirror-law`. Waits for the owner's card.

2027-01-01 18:00Z: the owner tapped "Open it, all 14 rows Selected" (17:50:28Z). PR https://github.com/litlfred/qou/pull/22529 is open and ready; the Lean was split into smaller modules for the strangler checks, statements unchanged. Close this bean when it merges.

2027-01-01 18:58Z: settled; PR 22529 merged 18:49Z. Closed by thread "Settle the Coulomb lattice conjectures".
