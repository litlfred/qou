---
# qou-0iwj
$schema: bean/1.0.0
title: Add reference for 0405126v1.pdf at content/schema/references.ts (new id, e.g. murakami2004torus; …
status: completed
type: task
priority: normal
created_at: 2026-08-08T16:12:46Z
updated_at: 2026-08-21T17:03:13Z
---

No ref() entry, and it is the cited source of the torus-knot half of the parameterized volume conjecture paper (0603217v3) that this triage recommends registering as load-bearing; registering only the latter leaves a dangling internal citation.

Source: `library/arxiv-math-0405126v1/0405126v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-math-0405126v1/  ->  [murakami2004a]
  ASYMPTOTIC BEHAVIORS OF THE COLORED JONES POLYNOMIALS OF A TORUS KNOT

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
