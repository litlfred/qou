---
# qou-9ds4
$schema: bean/1.0.0
title: 'Add reference for 1504.07260v3.pdf at def:bar-involution'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:46Z
updated_at: 2026-08-21T17:03:24Z
---

The corpus's Fricke-involution work has no bibliographic anchor for the involution's role as a strong-weak duality; the entry would also let the two distinct 'Fricke' objects be disambiguated in one place.

**From the source**
- Sec. 3, 'Fricke S-duality and N-modularity' (also Sec. 4.3) — A CHL model is self-dual under the Fricke involution S -> -1/(NS) if and only if its lattice of purely electric charges is N-modular, i.e. isometric to its dual after rescaling the quadratic form by N.
  Use here: Supplies the form a structural selection principle for the corpus's bar <-> Fricke identification would take -- a lattice condition rather than a numerical gate -- which is what the enumerated-and-failed candidate class currently lacks.

Source: `library/arxiv-1504.07260v3/1504.07260v3.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-1504.07260v3/  ->  [arxiv-1504.07260v3]
  Fricke S-duality in CHL models

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
