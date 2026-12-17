---
# qou-vshq
$schema: bean/1.0.0
title: 'Add reference for 9408099v1.pdf at prop:sw-period-residue-sum'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:36Z
updated_at: 2026-08-21T17:04:00Z
---

No ref() entry for the matter-multiplet paper, which is distinct from seiberg1994 (the pure-gauge one). Add it if the corpus wants the with-matter/spectral-curve case that its colour-bundle picture resembles.

**From the source**
- abstract + sec. 3-4 (exact moduli-space metric and BPS spectrum for SU(2) with matter) — For SU(2) N=2 gauge theory with matter hypermultiplets the exact quantum moduli space, its metric via the periods (a, a_D), and the exact stable massive spectrum are determined, with electric-magnetic duality manifest when conformal invariance is broken only by masses.
  Use here: The literature home of the lambda_SW / a_D period formalism that prop:mi-sw-abelianisation and prop:sw-period-residue-sum use without citation; the matter case is the one with branch points and a spectral curve, matching the corpus's colour spectral-curve setting.

Source: `library/arxiv-hep-th-9408099v1/9408099v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-hep-th-9408099v1/  ->  [seiberg-witten1994b]
  Monopoles, duality and chiral symmetry breaking in N=2 supersymmetric QCD

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
