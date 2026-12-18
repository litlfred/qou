---
# qou-3xsv
$schema: bean/1.0.0
title: 'Cite 0806.3105v3.pdf at conj:sm-hypercharge-invariant'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:12:55Z
updated_at: 2026-12-14T23:48:24Z
parent: qou-6t49
---

The block records the ribbon-framing twist as the sole candidate second datum, citing bilson-thompson2005 as literature precedent. Finkelstein's rotation number r is a second, independent published candidate for the same slot and belongs in the same sentence — recorded without endorsement, with the fitted-ordering caveat stated.

**From the source**
- eq. (2.7), §2 — The SLq(2) irrep labels are identified with knot-diagram invariants by j = N/2, m = w/2, m' = (r+1)/2, where N = crossing number, w = writhe, r = rotation (Whitney degree).
  Use here: Supplies the rotation number r as a published second crossing-diagram invariant, independent of the writhe — a concrete alternative to the ribbon-framing twist currently recorded (without endorsement) as the candidate second datum in conj:sm-hypercharge-invariant. Feeds bean qou-q377 (twist-vs-writhe as candidate second crossing invariant).
- eq. (2.15)-(2.16), §2, p.5 — t = N/6, t_3 = -w/6, t_0 = -(r+1)/6, Q_e = -(e/6)(w + r + 1), consistent with the Standard-Model relation Q_e = e(t_3 + t_0).
  Use here: A published writhe+rotation -> (I_3, Y, Q) assignment that can be run directly through the two batteries conj:sm-hypercharge-invariant demands — Gell-Mann-Nishijima consistency on the nucleon doublet, and the first-generation hypercharge spectrum with its Z_6 relations. Its failure or success on the p/n doublet (which share Y = +1 but differ in writhe) is a cheap, decisive test.

Source: `library/arxiv-0806.3105v3/0806.3105v3.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-0806.3105v3/  ->  [finkelstein2008]
  Knots and preons

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [finkelstein2008] as the citation key when you do it.

## Progress (2026-11-16, PR #8216)
- [x] Non-vacuous Lean 4 theorem proved (`0` `sorry`, `0` vacuity advisories) in `folio/quantum-observable-universe/lean/QOU/Eightfold/HyperchargeWritheRotationJordanGlobalGroupOctonionAndShellFilling.lean`
- [x] 50-dps `mpmath` probe and witness stamped (`4e815f9543024d961ef648f5d19347ad79739059`, `scriptHash: 34801c11045c`)
- [ ] Awaiting Merge Manager merge of `litlfred/qou#8216`



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. folio/quantum-observable-universe/appendix-standard-model/sm-hypercharge-invariant.md now cites finkelstein2008 (the library entry for arXiv 0806.3105v3) at §2 for the rotation (Whitney degree) candidate invariant.
