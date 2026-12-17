---
# qou-hxv9
$schema: bean/1.0.0
title: 'Add reference for phys-rep09.pdf at prop:mi-sw-abelianisation'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:24Z
updated_at: 2026-08-21T17:03:40Z
---

No ref() entry and no Magnus/BCH/Chen-Fliess material anywhere in the corpus, despite the mass identity being defined through a nonabelian multiplicative integral.

**From the source**
- Sects. 2.7.2-2.7.3 — Existence of the Magnus exponent and convergence of the Magnus series, with an improved radius of convergence in terms of the integrated operator norm.
  Use here: A proved convergence criterion for the exponential representation of a path-ordered transport -- the kind of statement that could make a Lean-tractable sub-case of the MI machinery, in contrast to the current position that no instance is expected. What would need checking: whether the corpus's connection-curvature pair restricted to a path in the exceptional divisor satisfies the norm bound.

Source: `library/phys-rep09/phys-rep09.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/phys-rep09/  ->  [blanes-casas-oteo-ros2009]
  The Magnus expansion and some of its applications

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
