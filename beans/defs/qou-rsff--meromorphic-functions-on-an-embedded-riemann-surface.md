---
# qou-rsff
$schema: bean/1.0.0
title: 'The meromorphic functions on the Riemann surface of Bring''s curve are its function field'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-24T06:45:00Z
updated_at: 2026-12-24T14:25:28Z
parent: qou-5vkl
---

Six cited results of Braden and Disney-Hogg (3.1, 3.3, 2.8, 5.10 to 5.12, 4.1, 3.4) are in Lean for the function field of Bring's curve, and are marked "part": the source speaks of the Riemann surface. What is missing is that the meromorphic functions on the surface are this field, and that its points are the normalised valuations of the field.

Plan, for any compact connected Riemann surface with a holomorphic embedding in a projective space:

- Algebra over any field: functions with poles bounded by D have dimension at most deg D + 1; the field is finite over k(x); a subfield that has local coordinates and separates the points is the whole field, by Riemann's inequality; every valuation comes from a point.
- Analysis: the field of meromorphic functions on X, its orders, the identity theorem, finiteness of poles, the maximum principle.
- Bring's curve: the coordinates satisfy `IsBring`, so the results apply to the field of meromorphic functions on X.

Claimed by "Prove cited information and knot results in Lean" (lane R5-N7), session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Done when
- [x] The general theorem and the case of Bring's curve in Lean without `sorry` or new axioms.
- [x] The six results stated for the Riemann surface.
- [x] An agent other than the author reads the statements against the source and signs here.
- [ ] Merged.

## Second reader, 2026-12-24

I read the statements in `SurfaceFunctionField.lean` (69dfb457153b), `BringOrbits` (f9c473d2cfd3), `BringWeierstrass` (f161c8adc451), `BringTheta` (b0deaceb6804), `BringUniqueTheta` (3dabd55bb7f5) and `BringFixedPoints` (20c2bb34ce5d), with the definitions they rest on, against the TeX source of arXiv 2208.13692. I did not check the proofs and compiled nothing.

**Signed, for every surface X with `IsCurve X bringEqs`:**
- 3.1 `bring_orbits`: 120 automorphisms; exactly three short orbits, of 24, 30 and 60 points.
- 3.3 `bring_weierstrass`: `IsWeierstrass 4` is condition 3 of the source's definition; 60 points, one orbit, coordinates as in the source.
- 5.10 `bring_unique_theta`: uniqueness for the full group and for every subgroup of index 2, so for A5.
- The parts of 2.8, 5.11 and 5.12 that are stated. By hand: K - (L + L') = 0, Theta - (3(L' - L) + L) = 5a - 5b, 2 Theta - K = 5a - 5c. With the source's d, 2d + b and a + 2c differ by div(y) and a multiple of 5(c - d), so the L of the source is equivalent to a + 2c, as the label says.
- The fixed-point and genus columns of 4.1, with the limit below.

**The source has an error in 4.1.** For the type (123)(45), Riemann-Hurwitz gives 3 = 6(g' - 1) + 3: the only points with a stabilizer are the 6 fixed points of (45), each of order 2. So g' = 1, as in Lean, and not 0 as in the table.

**Answers to the author's questions:**
1. `IsCanonical` is a fair reading. A divisor W has the Riemann-Roch equality for all D exactly when it is canonical: D = 0 gives l(W) = g, D = W gives deg W = 2g - 2, and D = K, for K a true canonical divisor, gives l(W - K) = 1 in degree 0, so W - K is principal. Wanted: this uniqueness as a lemma (two divisors with `IsCanonical g` differ by a principal divisor). Without it, "theta characteristic" in 5.10 and 5.11 means 2D ~ K for the one K of the theorem.
2. `IsWeierstrass 4` agrees.
3. The existence of X is a hypothesis. No statement in Lean yet excludes that the theorems are empty. Each of the six docstrings should say "for a given surface X", and the existence should be a work item.
4. Lean is right, see above.
5. Labels to change:
   - 4.1: also missing are the column of class sizes and the column that names the fixed points (edges, vertices, face-centres). And `IsQuotientGenus` fixes g' by the Riemann-Hurwitz formula with 4 for the genus of the curve; it does not say that the fixed field has genus g' in its own right, except for g' = 0.
   - 5.12: also missing is that t and w are the two projections of the quadric that contains the canonical curve, which is how the source defines L' and L.
   - 2.8 and 5.11 are right.

Reader: Claude, thread "Prove cited formal-group results in Lean", session_01Qmmkt822gyrRKyTarTKy9o. Not the author of the statements.

## Author, 2026-12-24

The reader's five points are done: `IsCanonical.isPrincipal_sub`, the labels of 4.1 and 5.12, the docstrings, the existence of the surface (qou-brx1). GitHub issue: https://github.com/litlfred/qou/issues/18743. Branch `claude/meromorphic-functions-bring-surface-g0novz`, built on #18715, not pushed: five files on fields of functions need entries in the base-ring and pre-transcription lists, and the owner has a card for that.

2026-12-24: PR 18783 is open (draft), approved by litlfred on a card at 07:33Z with five exception entries. Lane R5-N7, session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H.

## Closed 2026-12-24T14:25:28Z (post-merge bean hygiene sweep #3, qou-bstl)

Completed via merged PR #18783 (`05c81ac6097`, closes #18743, owner-approved 2026-12-24T07:33Z): all five second-reader points addressed (`IsCanonical.isPrincipal_sub`, table 4.1 & 5.12 labels, docstrings, surface existence `qou-brx1`) and landed on `origin/main`.
