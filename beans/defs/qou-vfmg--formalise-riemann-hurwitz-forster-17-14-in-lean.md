---
# qou-vfmg
$schema: bean/1.0.0
title: Formalise the Riemann–Hurwitz formula (Forster Thm. 17.14) in Lean (lem:riemann-hurwitz, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-26T16:06:47Z
parent: qou-pcit
---

lem:riemann-hurwitz (folio/quantum-observable-universe/lifting-and-descent/riemann-hurwitz.ts) is provedIn forster1981, Thm. 17.14: for a non-constant holomorphic n-sheeted map of compact Riemann surfaces of genera g, g' with total branching order b, 2g − 2 = b + n(2g' − 2). It is the cited input of item 4 of thm:qu-to-qou. Owner card 2026-12-11 for thm:qu-to-qou, verbatim: "Split: prove, cite, remark" ("Keep item 6 (proved), prove item 1 and item 3's arithmetic in Lean, cite items 2 and 4 (Euler class, Riemann–Hurwitz), move vague item 5 to a remark."), and owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Related: lem:brings-riemann-hurwitz proves only the degree-4 arithmetic.

## Done when

Lean states and proves Riemann–Hurwitz for a finite morphism of smooth projective curves or compact Riemann surfaces (an algebraic version, Hartshorne IV Cor. 2.4, over a ring-first base, would also do), and lem:riemann-hurwitz gets a lean.ref to it.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).

## 2026-12-22T15:58:04Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Done on a local branch for combinatorial branched covers: BranchedCover.Cover.riemann_hurwitz_of_connected. Not in Lean: triangulating a holomorphic map; that statement stays cited. Waiting for the owner's card to open the PR (not on main yet).



## 2026-12-23T01:15Z claimed by thread "Prove the curve zeta function's rationality" (https://claude.ai/code/session_01Qmmkt6Zw27qmx77N15X63w)
Lane 3 holds no version. Building the algebraic form for a finite separable extension E/F of function fields (same coordinate x), on the qou Riemann–Roch framework (branch claude/project-thread-dvvvf6): conorm of divisors and its degree [E:F]·deg, cotrace of Weil differentials with W_E = conorm W_F + Diff (Mathlib's traceDual/differentIdeal), then 2g_E − 2 = [E:F](2g_F − 2) + deg Diff, and deg Diff = Σ(e − 1)·deg in the tame case. For ReyesCaroccaThm2 (Hurwitz's bound).


## Progress 2026-12-23 (PR #17900)
- Done: conorm (deg = [E:F] deg), cotrace of Weil differentials (divisor conorm W + Diff), riemannHurwitz (abstract), tame different exponent e-1 (not_pow_dvd_differentIdeal_of_tame), Galois different and riemannHurwitz_galois, function-field forms riemannHurwitz_functionField(_galois). Modules QOU/MathlibExt/RiemannHurwitz/*.
- Next: Hurwitz bound |Aut| <= 84(g-1); total Weierstrass weight g^3 - g; ReyesCaroccaThm2.

2026-12-24 (04:48Z, thread Clear stalled milestone items, part 1, https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): PROVED for every non-constant holomorphic map from a compact connected Riemann surface to a connected one, over any commutative Artinian ring, no triangulation: MathlibExt.RiemannHurwitzHolomorphic.riemann_hurwitz (issue #18711, PR #18717, Lean only). The text of lem:riemann-hurwitz without provedIn is on branch claude/riemann-hurwitz-text-2026-12-24 and needs a card. Close when both have merged.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged Lean PR #18717 (`5287d02368`) and merged text PR #18767 (`a4dd73c778`, merged 2026-12-24T13:08:51Z): both Lean and text PRs landed on `origin/main`.

2026-12-26: complete. The block now carries a written proof in place of the citation, matching the Lean proof (PR 18767, merged 2026-12-24).
