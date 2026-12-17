---
# qou-z2bq
$schema: bean/1.0.0
title: 'Add reference for 1912.13486v2.pdf at conj:mirror-3d-3d-correspondence'
status: completed
type: task
priority: normal
created_at: 2026-08-08T23:36:49Z
updated_at: 2026-08-21T17:04:04Z
---

The corpus carries several 3d-3d references but none covering the non-hyperbolic/plumbed branch, which is a named risk in the current volume-route attack.

**From the source**
- Sec. 3 (index for an effective description of T[M_3]) + Sec. 3.1 — For a plumbed 3-manifold the homological block determines an effective 3d N=2 theory whose S^2 x_q S^1 supersymmetric index is invariant under the 3d Kirby moves, giving a topologically well-defined index outside the hyperbolic setting.
  Use here: The fallback machinery for the non-hyperbolic branch of the volume-route caveat, where the corpus's Vol-based invariants degenerate to zero.

Source: `library/arxiv-1912.13486v2/1912.13486v2.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

RESOLVED 2026-08-21 (bean qou-kqbk, PR #5384). This bean's task was to add the reference; it exists.

  library/arxiv-1912.13486v2/  ->  [chung2019]
  Index for a Model of 3d-3d Correspondence for Plumbed 3-Manifolds

The library registration backlog is drained to zero — every library document now has a references.ts entry, and 351 entries name the copy they point at. The 'no `references.ts` entry yet' line in the body above is stale and was true when paper-relevance-triage raised this.

Closing only because adding the reference WAS the whole task. Sibling beans titled 'Cite X at Y' (81), 'Remark interpreting X' (70) and 'Cross-check' (33) carry that same stale line and are NOT closed: the entry existing is necessary for them and not sufficient — the citation site, the remark, or the check is still to be written.
