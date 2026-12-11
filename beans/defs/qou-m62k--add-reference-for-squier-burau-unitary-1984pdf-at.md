---
# qou-m62k
$schema: bean/1.0.0
title: Add reference for squier-burau-unitary-1984.pdf at QOU.Machinery.HeckeMonodromyJordan
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:37:19Z
updated_at: 2026-08-21T17:03:45Z
---

Relevant, no ref() entry; references.ts mentions Burau only inside a note on a different (Lawrence-Krammer) entry and has no unitarity source.

**From the source**
- Theorem (p. 199) and section 3 — There is a nonsingular matrix J_0 over Z[t,t^{-1}] with beta(w)* J_0 beta(w) = J_0 for all braid words; over Z[s,s^{-1}] (s^2 = t) a change of basis makes it Hermitian, and each generator acts as a unitary reflection.
  Use here: Supplies the standard invariant-form statement for the braid representation the corpus's Burau-at-i computation uses, and a citable anchor for the corpus's otherwise unsourced unitarity assertion.

Source: `library/squier-burau-unitary-1984/squier-burau-unitary-1984.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/squier-burau-unitary-1984/  ->  [squier1984]
  The Burau representation is unitary

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
