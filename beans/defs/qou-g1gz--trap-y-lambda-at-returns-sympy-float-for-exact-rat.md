---
# qou-g1gz
$schema: bean/1.0.0
title: 'TRAP: y_lambda_at returns sympy Float for exact Rational input -- zero-tests on it are normalisation-dependent'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-22T15:34:11Z
updated_at: 2026-11-29T10:31:35Z
parent: qou-nu9d
---

FOUND 2026-08-22 while testing a (refuted) closed form for y_lambda.

THE TRAP. wedderburn_jones_markov.y_lambda_at(n, q) returns sympy Float even when
q is an exact sympy.Rational:

    y_lambda_at(4, Rational(3,2))[(2,1,1)]  ->  type=Float, repr=0.0

        sympy.simplify(that) == 0   ->   False
        sympy.nsimplify(that) == 0  ->   True

Two standard normalisations DISAGREE about whether the same value is zero, and
neither is wrong -- simplify leaves a Float(0.0) which does not compare equal to
the integer 0 on that path; nsimplify rationalises it to Zero.

WHY IT MATTERS. It flipped a structural test twice in one session, in opposite
directions, from the same producer output: pass 1 (nsimplify) said y_lam vanishes
for >2-row partitions; pass 2 (simplify) said it does not, and the first reading
was retracted; pass 3 showed the retraction was the artefact. Two wrong
intermediate conclusions, no bad input.

GUIDANCE. Do not zero-test y_lambda_at output with a bare == 0. Rationalise first
(nsimplify) or compare to a stated tolerance, and say which. And note the
consequence: while the producer returns floats on exact input, NO probe over
y_lambda can claim an exact identity -- only agreement to the arithmetic used.
That is the AGENTS.md "PROBES ARE NOT EXEMPT" hazard sitting inside a canonical
producer rather than in a one-off probe.

POSSIBLE FIX (not attempted here, needs the producer owner): give y_lambda_at an
exact path when q is Rational/symbolic -- the hook-content formula is a rational
function of q, so exactness is available in principle. Until then the float return
is the documented behaviour and callers must defend against it.

NOT CLAIMED: that y_lam does or does not vanish on >2-row partitions. The float
path cannot separate "exactly 0" from "1e-31", so this bean does not settle it.


## 2026-11-21 — status check (bean drain wave 1, cat-harness-migr)

Session: https://claude.ai/code/session_01Qmmkt7b8yRZEmMY5Qwa33W. Checked against `origin/main` `2ae54ab4010`. Status unchanged.

- Recorded as a TRAP in the agent-memory files on branch `claude/agent-ops-traps-2026-11-21` (commit 64a3e7902), PR pending owner approval. Close this bean when that PR merges. Any script or producer fix named above stays open here.


## 2026-11-22 — landed (session_01Qmmkt7b8yRZEmMY5Qwa33W)

Trap recorded in `compute-precision-auditor/MEMORY.md` via PR #8812 (merged f9fa0bacd9b), re-measured 2026-11-21. Left open: `y_lambda_at` still returns a sympy Float for exact rational q; the producer fix has not been made.



## 2026-11-29 — fix in PR #10312 (Stability drain)
https://github.com/litlfred/qou/pull/10312


Merged in #10312.
