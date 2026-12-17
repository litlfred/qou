---
# qou-bto5
$schema: bean/1.0.0
title: 'Cite 2211.08164v2.pdf at ex:chi-minus-six-derivation'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:21Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

Step 7 of ex:chi-minus-six-derivation asserts Bring is the unique maximally symmetric genus-4 curve with no citation; Thm 2 gives a precise version of that uniqueness.

**From the source**
- Thm 2 (Sec 4, p. 6-7); intro item (3), p. 1 — For g > 2 with simple Weierstrass points, Aut(X) acts transitively on the Weierstrass points iff g = 4 and X is Bring's curve, or g = 3 and X is C_t for some t != 0, 3; and Bring's curve is listed with Klein's quartic and Macbeath's curve among the classically known transitive examples.
  Use here: Supplies the missing source for Step 7 of ex:chi-minus-six-derivation ('the unique maximally symmetric genus-4 curve is Bring's surface') in a precise, checkable form, and simultaneously fixes the orbit structure Step 5 appeals to: transitive + simple means one orbit of 60, not an S_3-orbit decomposition of 6.
- Sec 4, remark following Thm 2 (p. 7) citing Edge, J. London Math. Soc. 18 (1978) 539-545, and Braden-Disney-Hogg arXiv:2208.13692 Sec 3.1 — The Weierstrass points of Bring's curve were determined by Edge; see also Braden-Disney-Hogg Sec 3.1.
  Use here: Names the primary source (Edge 1978) for the Bring Weierstrass-point set, which is the datum ex:chi-minus-six-derivation Step 5 is implicitly using; Braden-Disney-Hogg is already digested in the 2026-07-18 audit, so the two independently agree.

Source: `library/arxiv-2211.08164v2/2211.08164v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-2211.08164v2/  ->  [reyescarocca2022]
  INFINITELY MANY RIEMANN SURFACES WITH A TRANSITIVE ACTION ON THE WEIERSTRASS POINTS

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [reyescarocca2022] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
