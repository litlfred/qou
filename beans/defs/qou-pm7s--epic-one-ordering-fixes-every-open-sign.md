---
# qou-pm7s
title: 'EPIC: One ordering choice (deg-lex / time orientation) fixes every open ± sign'
status: in-progress
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2026-12-04T15:55:00Z
parent: qou-5vkl
---

Carl, 2026-12-04: "but nothing fixes the sign of ε yet. --> dlex/time?" and "dlex -> also chiral ? and general ±".

**Owner thread:** S7 "Fix every open sign by one ordering" (cross-front).

Task: (1) inventory every unfixed ± in the corpus (sign of ε in the GMO defect −2ε(t − t_s)², PR #11307; chirality bit / Gm orientation, Aut(Gm) = {±1}, #9944; hypercharge sign bit qou-h0zz; Bring orientation = complex structure; Δ_λ chirality sign / Stokes phase ±i qou-5hcf; crossing orientation = antiparticle map #11028; any others found). (2) Test whether one ordering choice (deg-lex monomial order on the Gröbner side, possibly with the time orientation) fixes all of them consistently, in Lean. (3) Report: which signs it fixes, which it cannot, and any inconsistency.

Choosing the ordering as a convention is a core-definition / axiom choice: Carl's own tap. Coordinates with epics qou-4065 (ε), qou-n24q (hypercharge bit).
Rules: no empirical values in formal proofs; no fitting; literature first.
