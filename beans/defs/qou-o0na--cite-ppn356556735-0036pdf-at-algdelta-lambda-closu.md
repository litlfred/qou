---
# qou-o0na
$schema: bean/1.0.0
title: 'Cite PPN356556735_0036.pdf at alg:delta-lambda-closure'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:36:19Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

alg:delta-lambda-closure uses 'the signed Springer dimension' as its output description with no source, and the Lean docstrings assert the b-invariant / Lusztig a-function identification without one either.

**From the source**
- pp. 173-207 (Introduction and main construction) — Construction, via trigonometric sums and Green functions of finite groups of Lie type, of the correspondence attaching irreducible Weyl-group representations to unipotent/nilpotent data.
  Use here: Sources the eponym and the structure behind 'signed Springer dimension' in alg:delta-lambda-closure and behind the corpus's identification of n(lambda) with the b-invariant / a-function in QOU.BraidsAndKnots.dtEuler_eq_deltaLambda_unconditional. NOTE for whoever writes the citation: the corpus derives both legs independently (sign = jet-order valuation parity, magnitude = Wedderburn dimension), so this reference explains WHY the name is apt and grounds the a-function claim -- it is not an input to the proof, and the citation must not be phrased as though it were.

Source: `library/ppn356556735-0036/PPN356556735_0036.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/ppn356556735-0036/  ->  [springer1976]
  Trigonometric Sums, Green Functions of Finite Groups and Representations of Weyl Groups

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [springer1976] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
