---
# qou-qiw9
$schema: bean/1.0.0
title: 'The h*D -> S bridge: what IS it, and can it carry anchor-dependence? (SHAPE only)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-19T17:38:45Z
updated_at: 2026-10-04T15:24:54Z
---


## Answered — LOCALISED, and negative-shaped

Measured from the two committed anchor evaluations (arithmetic, not research):

    carrier h*D   rel. variation across anchors   3.53e-7
    empirical S   rel. variation across anchors   1.245
    ratio                                          3.53e6 x

    B := S/(h*D)   proton +11.319   muon -2.778   <- SIGN CHANGE

**All of the anchor-dependence is in the bridge.** The ladder is blind to the
anchor at 1e-7, so any route hoping to explain the swing FROM the ladder is
looking where the signal provably is not. And the sign change kills the cheapest
class of explanation: no positive rescaling of the carrier -- no normalisation
choice, no scalar convention -- reaches S at both anchors.

## The limit, which is the important half

B is a QUOTIENT I DEFINED, not a derived decomposition. AGENTS.md
"Defined residual != derived decomposition" checks, all answering in the
limiting direction:

 1. accessible? NO -- exactly TWO anchors. Any 2-parameter family fits two
    points exactly, so B's FORM is not constrained by this data. I deliberately
    propose none; fitting one would carry zero information.
 2. forced or in range? Merely in range -- B is defined by division.
 3. competing split? No; S = h*D is the corpus's own relation and this adds a
    measurement of the residual factor, not a rival decomposition.

**Carry forward: more anchor-fitting is not a route.** What would change the
situation is a third independent anchor, or a constraint on B from outside the
anchor data.

Scope: (a) measurement of committed numbers. No value derived, no c_k wired, no
fit, nothing bears on q0 (forever-gated, qou-eic1).

## Addendum (owner asked): the drive, the fit, and the one literature lead

**What closing c_3 means.** Move it from tier `cal-anchored` to `derived`.
Cal-anchored = extracted by inverting c_3 = (Q_beta^exp/Q_N2 - 1)/u^3, so it
carries no content beyond the measurement. Derived = the framework produces it
and Q_beta becomes a prediction to CHECK. Motivating near-match:
c_3 = -2 = J_Hopf(q=1), 3.47% off.

**The fit this audit prevents**, concretely and in ~20 minutes: B has two
values; posit B(q) = alpha + beta*g(q) for any plausible categorical g; solve
the 2x2. Fits both anchors EXACTLY, sign change included, produces a clean
formula, and is worth NOTHING -- two parameters against two points leaves zero
degrees of freedom, so there is nothing left to be right or wrong about. The
subtler form: one free normalisation tuned to the proton anchor, muon presented
as an "independent cross-check" that is not independent because the
normalisation absorbed the freedom.

**Budget, so it can be checked not argued: at most ONE free parameter**, and
one is generous.

**Library lead (checked what is checkable, flagged what is not).** The
obstruction is INFORMATION, not difficulty -- two points cannot constrain a
form. So the question for the literature is not "what is B" but "what supplies
MORE than two evaluations?" Direct candidate shape already in the library:

    arxiv-2111.06645v3 (Garoufalidis-Zagier) -- "an invariant of a hyperbolic
    knot which is a map alpha |-> Phi_alpha(h) from Q/Z to matrices with
    entries in Q[[h]]"

A family indexed by Q/Z is exactly the shape that dissolves a two-point
obstruction. Related: arxiv-1411.6062v2 (state integrals at RATIONAL POINTS),
arxiv-2304.07001v3 (resurgence for Habiro elements from radial limits).

CHECKED: all five are already registered in references.ts and cited (2111.06645
in 24 files) -- so there is NO missing paper, consistent with the R2/R3 triage.
The Q/Z statement is verified against the paper's own text, not an index line.

NOT CHECKED, and this is the whole lead: whether B has any counterpart in the
Phi_alpha family. The corpus uses that paper to arbitrate the colored-Jones
tower, not for the bridge. Well-defined, unexamined, LOW PRIORITY.

Gate caveat: a route that explains the anchor swing may be deriving q0 under
another name (qou-eic1, forever-gated). Settle that on the SHAPE of any proposal
before computing.

Honest expectation: not closeable from the anchor data. What would change it is
a THIRD independent evaluation. Until then, further fitting against two numbers
is not a route however sophisticated the form.



## Summary of Changes

Closed 2026-10-04 in the work-plan reorganisation: the work has landed on main. Evidence: [B] body "Answered — LOCALISED, and negative-shaped"
