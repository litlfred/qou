---
# qou-eifc
$schema: bean/1.0.0
title: 'Add reference for 1906.12122v2.pdf at rem:feynman-qou-comparison'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:35:52Z
updated_at: 2026-08-21T17:03:32Z
---

No ref() entry; three comparison blocks benchmark only against pre-EFT phenomenology.

**From the source**
- Abstract — The nuclear landscape is organised as a sequence of effective field theories (Chiral, Pionless, Halo/Cluster) connected to the Standard Model by symmetries and lattice QCD, each with its own scales and range of applicability in energy and nucleon number.
  Use here: Gives the comparison blocks a modern benchmark rather than only the semi-empirical mass formula and the shell model, and states the applicability ranges against which the folio's light-nuclei-only reach should be positioned.

Source: `library/arxiv-1906.12122v2/1906.12122v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-1906.12122v2/  ->  [hammer2019]
  Nuclear effective field theory: status and perspectives

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
