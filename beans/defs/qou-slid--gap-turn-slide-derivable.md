---
# qou-slid
$schema: bean/1.0.0
title: 'GAP: is the turn slide derivable from R1/R2/R3 and the join moves on diagram codes'
status: completed
type: task
priority: normal
tags:
    - pl-knots
created_at: 2026-11-21T22:45:00Z
updated_at: 2026-12-22T18:02:00Z
parent: qou-rtxm
---

Issue #8902, PR #8962. `Move.slide` in `QOU/MathlibExt/LinkDiagramCode.lean` moves `t` turns from
both incoming edges of a crossing to both outgoing edges. Markov invariance of braid closures
(`reidemeisterEquiv_of_markovEquiv`, `LinkDiagramBraidMarkov.lean`) uses it, through conjugation and
far commutation. The owner chose to try to derive it before keeping it as a primitive (2026-11-21).

Status: neither derived nor shown independent.

- Direct route fails as attempted: a turn can be pushed into an antiparallel bigon (`r2anti`), but
  moving the crossing through that bigon needs R3, and R3 needs three strands. A lone crossing has two.
- Model search, exact (sympy Groebner, scratch only): no state-sum model whose crossings shift
  labels by a fixed cyclic permutation with label-dependent phases (n = 2, 3) satisfies the r1,
  r2par, r2anti and r3 identities of `Model.Invariant` while having non-constant `K`. So these
  models cannot show the slide is independent. A wider model class is untested.
- A linear invariant of the form sum over segments of turn times an end-type weight is not
  invariant under r2par or r2anti, which split segments at arbitrary points.

Next honest steps: (1) look for a derivation that uses a third strand already present in a braid
closure (enough for Markov invariance, though not for all codes); (2) search a wider model class,
e.g. general 2-label tensors, for an independence proof.

## 2026-11-21 (later): owner picked both routes ("1 2")

Wider model search (route 2), numerical only, scratch, mpmath 30 dps, Levenberg-Marquardt over general
2-label tensors (16 entries of X+, X- = inverse via r2par, K = (k0, k1), theta free), residuals
= the r1, r2anti, r3 identities of `Model.Invariant`:
- With only k0 != k1 imposed, 3 of 8 starts converged (residual < 1e-40), all with k1 = -k0. Their
  charge-changing entries change charge by 2, so K_a K_c = K_b K_d still holds and the slide holds.
- With k0^2 != k1^2 imposed (10 starts): no convergence. Runs stall at residual 1e-10..1e-5 with
  w = 1/(k0^2 - k1^2) growing (|w| ~ 1e2..3e3) and det R -> 0, i.e. they drift to the boundary
  where the slide holds again.
- With k1 = -k0 and a parity-violating entry imposed (6 starts): no convergence (residual >= 6e-5).
So no 2-label model breaking the slide was found. This is evidence, not proof, and it means
state sums are unlikely to show the slide independent.

Route 1 notes: a turn can cross a crossing only through `r2anti` (antiparallel bigon), and
braid strands meet only in parallel, so the obvious third-strand route needs an antiparallel pair.
Not yet attempted in Lean.

## 2026-11-22: owner picked routes 1 and 3

- **Correction to the 2026-11-21 route-1 note.** In codes `r2anti` applies to ANY two joins
  `(a,b,bigonTurn s)`, `(c,d,0)`: a code has no orientation of strands in the plane, so "braid
  strands are parallel" is not an obstacle. The note above was wrong on that point.
- A kink loop carries no net turn (`r1` removes it with turn `kinkTurn` inside), so the classical
  curl-through-a-crossing trick moves no turn by itself. Only `r2anti` moves a turn across a crossing.
- Model-level algebra (exact, by hand): `r2anti` for sign `false` follows from `r2anti` for sign
  `true` (with `X-` the inverse of `X+`); the two are not independent constraints.
- Numerical searches (mpmath 30 dps, LM, crossing matrix forced invertible via det*z = 1):
  - all identities, k0^2 != k1^2 forced: 6 starts, none converge; drift to k1 = -k0 (slide holds);
  - r2par + r2anti only: 4 starts at 3000 iterations stall at residual 1e-10..1e-11, drifting to
    k0^2 = k1^2; dropping r1 or r3 separately: same drift;
  - non-diagonalisable turn matrix K = lam [[1,1],[0,1]] (route 3, outside `Model`): 8 starts
    converge (residual ~1e-34) with lam = +-1 and slide defect ~1e-17, i.e. the slide holds.
  Reading (evidence only): the R2 identities alone appear to force the slide identity in every
  model found. If that is a theorem about models, its proof should point to a diagrammatic
  derivation using r2anti/r2par only.

## 2026-11-22 (later) — CORRECTION: R2 alone does NOT force the slide

The note above ("R2 alone appears to force slide") is **retracted**. It came from
numerical runs that drifted to `k0² = k1²`; it was never a proof, and it is false:

- **Linear-rack ansatz** `X+(u,u',o,o') = δ_{oo'} M_o[u,u']`, `X- = (X+)⁻¹`:
  r2par and r2anti hold for **every** invertible family `{M_o}` (checked by hand).
  So R2 places no constraint linking K to the slide.
- What constrains is **r1 + r3**:
  - r1 forces row and column `y` of `M_y` diagonal, `M_y[y,y] = θ·K_y`, and `K_y = ±1`.
  - r3 ⇔ `M_a M_b = M_{b0} M_a` whenever `M_a[b0,b] ≠ 0`.
  - The slide fails iff some `M_c[a,b] ≠ 0` with `K_a ≠ K_b`.
- **Exact (sympy Groebner, not numeric):** 3 labels, `K = (1,1,−1)`: no model with
  r1 + r3 + invertibility and any mixing entry nonzero (basis = [1]). So within this
  ansatz at 3 labels, r1 + r3 force the slide. Script:
  scratchpad `slide/rack.py` (evidence only, not committed).
- 4-label runs (`K = (1,1,−1,−1)`, `(1,1,1,−1)`) running.

Status unchanged: the slide's derivability is **OPEN**. Bean stays open.

## 2026-11-22 — hand proof: in the linear-rack ansatz, r1 + r3 force the slide (any label count)

The 4-label Groebner runs timed out (50 min each) and are superseded by this argument.
Suppose `K_a ≠ K_b` and `M_c[a,b] ≠ 0`. Apply r3 with `(a, b0, b) := (c, a, b)`:
`M_c M_b = M_a M_c`. Read off entry `(a,b)`.
- Row `a` of `M_a` is `θK_a` on the diagonal and 0 elsewhere (r1), so the right side gives `θK_a · M_c[a,b]`.
- Column `b` of `M_b` is likewise diagonal, so the left side gives `M_c[a,b] · θK_b`.
So `θ(K_a − K_b) M_c[a,b] = 0`. With `θ ≠ 0`, `M_c[a,b] = 0`. The case `c = a` is already
excluded by r1. **Consequence:** no linear-rack model separates the slide. This is
a statement about the ansatz only, so it does not settle derivability; the bean stays OPEN.
Diagrammatic hint for route 1: the proof uses one r3 (strand c over a, b) with a kink
at a and at b, i.e. "push a kink through a crossing with r3".

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-rtxm`: no parent (fell into roadmap Miscellaneous). No change to this bean's scope or status.



## 2026-11-23 — WS4 Consolidation Update (PR #9200)
- Rebased `#9072` Part-A PL knot topology (9 `PL*.lean` modules, merging planar time-slice and hyperplane-slice declarations in `PLSlice.lean`) and added sorry-free Stage-2 single-corner perturbation / elementary `Δ`-equivalence `QOU/MathlibExt/PLDeltaEquiv.lean` (`#9114` / `#8902`, 139 theorems across 10 modules, 0 `sorryAx`) in Ready PR https://github.com/litlfred/qou/pull/9200 (`fed262388bc`). `Move.slide` derivability remains open.

## Drain note 2026-12-15

Grouped on theme card B (Lean de-vacuification and gaps) for the owner. (thread "Draw the nine paper figures".)

## Re-check 2026-12-15

Re-checked 2026-12-15 and handed to the Lean foundations work, rank 4 of 6 (owner card "Re-check, hand to Lean foundations"). Status and next step: /mnt/project-files/milestone-drain-2026-12-15/batch-figures-followup/lean-gaps-handoff.md.

## 2026-12-15: re-check (Lean-gaps drain, thread "Strengthen seven QOU-chapter Lean proofs")
Unchanged. Research question, no candidate model. Left as is.

## 2026-12-22 claimed, with a proposed derivation (not yet checked in Lean)
Claimed by thread "Complete the universe chapter, blocks A–M" (session_01Qmmkt4rWNKiWgFepCMM6CW).

Plan, worked out on paper: the slide follows from r1, r2par, r2anti and r3.
1. First derive the version of `r2anti` whose turn sits on the UNDER strand. Apply `r2anti` to the two ends of the under strand itself; the new crossing plus the loop is a kink that the over strand can pass by the braid relation; then `r2par` removes the bigon and `r1` removes both kinks.
2. The over-strand and under-strand versions together give the slide for one turn: insert a cancelling pair by one, remove it by the other.
3. Any number of turns by iteration.
In a state-sum model this is the known commutation of R with B⊗B for a skew-invertible R-matrix, which would explain why every model search failed.
Next: check the move sequence by machine, then write it in Lean.

## 2026-12-22 PROVED in Lean (owner card next)
The slide follows from r1, r2par, r2anti, r3 and the join moves, for either sign and any number of turns: `ReidemeisterEquiv.slide`, new file `MathlibExt/LinkDiagramTurnSlide.lean`, sorry-free. The constructor `Move.slide` is removed, so the theorem cannot use it, and `HeckeTemperleyLieb/LinkDiagramMarkov` and `LinkDiagramBraidMarkov` compile against the shorter move list. The `slide` field of `Model.Invariant` is dropped as well. The antiparallel r2 move is needed: Becerra–van Helden (arXiv:2506.15628) have a minimal rotational move set that contains the crossing slides and has only the parallel r2 move.
Files: /mnt/project-files/universe-chapter-am-2026-12-22/LinkDiagramTurnSlide.lean and turn-slide-other-files.patch.

## 2026-12-22 18:02Z
Owner approved opening the PR (card, 17:52Z). Draft PR #17462, head 42c483dfec. A second owner card is due before merge.

## 2026-12-22 closed
PR #17462 merged as 139436cbe41b9ea6b5b3a6e18d3b29a023992863, approved by the owner (tap "Merge it", 18:09Z). The turn slide is proved in Lean on main.
