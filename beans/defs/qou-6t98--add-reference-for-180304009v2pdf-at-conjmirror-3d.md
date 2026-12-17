---
# qou-6t98
$schema: bean/1.0.0
title: 'Add reference for 1803.04009v2.pdf at conj:mirror-3d-3d-correspondence'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:07Z
updated_at: 2026-08-21T17:03:22Z
---

No ref() entry; the paper qualifies a claim conj:mirror-3d-3d-correspondence makes without qualification and answers its Open Question 1.

**From the source**
- Sect. 2.3 — T^DGG[M,K] realises only some subset of the irreducible flat SL(2,C) connections on the knot complement as its vacua, unlike the 6d theory T^6d[M,K]; the proposed relation T^6d -> T_irred -> T^DGG explains why T^DGG generically carries only a U(1) flavour symmetry.
  Use here: Qualifies conj:mirror-3d-3d-correspondence's stated equality between the squashed-sphere partition function and the state-integral invariant, and qualifies its Open Question 1: identifying T[B_3] by the DGG recipe does not by itself deliver the 6d object the conjecture's dictionary assumes.
- Sect. 3 + Table 1 — A topological criterion on the knot complement for when the U(1)_{X_A} flavour symmetry of T^DGG enhances to SU(2)/SO(3).
  Use here: The precondition the corpus would have to check before applying any closing/filling operation to the Borromean complement; note the criterion is stated for a single torus boundary, and B_3 has three cusps, so transporting it is exactly the thing that would need checking.
- Sect. 4.1 — Identification of the field-theoretic operation on T^DGG corresponding to Dehn filling, giving a construction of theories attached to closed 3-manifolds and predicting infinitely many 3d dualities from surgery calculus.
  Use here: The concrete route for Open Question 1 (identify T[B_3]); the corpus currently has only 'DGG 2014 provides the construction' with no closing procedure.

Source: `library/arxiv-1803.04009v2/1803.04009v2.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-1803.04009v2/  ->  [arxiv-1803.04009v2]
  Symmetry enhancement and closing of knots in 3d/3d correspondence

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
