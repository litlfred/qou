---
# qou-l4dc
$schema: bean/1.0.0
title: 'Cite AIF_2000__50_4_1021_0.pdf at prop:c1-theta-zero-locus-and-pole-divisor'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-08T23:37:13Z
updated_at: 2026-11-15T14:10:00Z
parent: qou-19m0
---

prop:c1-theta-zero-locus-and-pole-divisor states that every pole of the connection matrix P = Y_0^{-1} Y_infinity is a theta zero; the theta-quotient construction of the characters and the ellipticity of P are the source for that.

**From the source**
- sections 1-2 (construction of the characters e_{q,c}; 'Matrice de connexion et classification', the Birkhoff matrix with elliptic coefficients) — For a regular singular q-difference system the canonical solutions at 0 and infinity are built from theta-quotient characters, and their connection matrix P = (X^infinity)^{-1} X^0 has elliptic coefficients; the triplet (N^(0), P, N^(infinity)) is a complete classifying invariant.
  Use here: The literature source for QCharacter.lean's e_{q,c} theta quotient, for its ellipticity lemma, and for the pole-divisor claim in prop:c1-theta-zero-locus-and-pole-divisor — all currently carried without a bibliographic entry.

Source: `library/aif-2000-50-4-1021-0/AIF_2000__50_4_1021_0.pdf` — no `references.ts` entry yet
Relevance: **core** — agent assessment, not yet adjudicated.

Raised by `local/paper-relevance-triage`; the ledger row is in `content/bib-qa-verifications.json`.

STALE LINE 2026-08-21 (bean qou-kqbk, PR #5384). The body above says 'no `references.ts` entry yet'. There is one:

  library/aif-2000-50-4-1021-0/  ->  [sauloy2000]
  Systèmes aux q-différences singuliers réguliers : classification, matrice de connexion et monodromie

The library registration backlog is drained to zero. NOT closing this bean — the entry existing is necessary for the task in the title and not sufficient. Use [sauloy2000] as the citation key when you do it.

DONE 2026-11-15 on branch claude/exposition-cite-queue-2026-11-15 (thread "Polish the paper's exposition"). Citation added with a locator checked against the held library text; wording scoped to what the source proves.
