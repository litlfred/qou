---
# qou-4kmu
$schema: bean/1.0.0
title: Cite 1203.6551v1.pdf at folio/quantum-observable-universe/mass-theory/hyperbolic-knot-positive-…
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T16:13:06Z
updated_at: 2026-11-21T12:40:00Z
parent: qou-19m0
---

hyperbolic-knot-positive-volume-via-reeb.md asserts '4_1 carries the minimal hyperbolic volume 2v_3 ~ 2.0299' with no source; this paper's introduction is the citable restatement of Cao-Meyerhoff.

**From the source**
- §1 Introduction, p.1 (citing Cao-Meyerhoff [9]) — There are exactly two orientable cusped hyperbolic 3-manifolds of lowest volume v_omega ~ 2.029883 — the figure-eight knot complement m004 and its sister m003 — so N_C(v_omega) = 2.
  Use here: Supplies the missing citation for the folio's repeated 'Vol(4_1) is the minimal/smallest hyperbolic volume' assertions, and adds the precision that the minimum is attained twice among cusped 3-manifolds (uniquely only among knot complements in S^3). The folio's phrasing is correct as written but unsourced.
- §1 Introduction (third main result) + §5 — The number N_L(v) of hyperbolic link complements with a given volume v can grow at least exponentially fast with v.
  Use here: A structural caution for the volume-indexed mass law: hyperbolic volume is a badly degenerate label for links, so Vol(K) alone cannot separate two distinct link-indexed particles at larger v. Worth stating once as a scope note wherever the folio treats Vol(K) as the identifying geometric datum of a knot/link.

Source: `library/arxiv-1203.6551v1/1203.6551v1.pdf` — no `references.ts` entry yet
Relevance: **supporting** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/arxiv-1203.6551v1/  ->  [hodgson2012]
  On the number of hyperbolic 3-manifolds of a given volume

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [hodgson2012] as the citation key when you do it.

## 2026-11-21 — expo-cite-xcheck drain

Cite `[hodgson2012]` added at hyperbolic-knot-positive-volume-via-reeb.md after checking §1 (Cao–Meyerhoff). Finding F1: the block's unqualified 'minimal hyperbolic volume' is minimal among orientable cusped manifolds only (shared with m003; Weeks is smaller); sentence not changed. Completes on merge. Superseded-premise check against docs/coordination/owner-rulings.md (2026-11-21): none.

Evidence: branch `claude/expo-cite-xcheck-2026-11-21` (issue #8802); findings in docs/audits/2026-11-21-expo-cite-xcheck-findings.md.

## 2026-11-21: merged

Completed: PR #8852 merged (merge 4d8767a1c).
