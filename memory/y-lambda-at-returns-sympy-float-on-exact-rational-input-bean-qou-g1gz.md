---
$schema: folio-memory/v1
id: y-lambda-at-returns-sympy-float-on-exact-rational-input-bean-qou-g1gz
label: trap
summary: "`y_lambda_at` returns sympy `Float` on exact `Rational` input (bean `qou-g1gz`)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`wedderburn_jones_markov.y_lambda_at(4, Rational(3,2))[(2,1,1)]` is `Float` `0.0`:
`sympy.simplify(v) == 0` is **False** and `sympy.nsimplify(v) == 0` is **True**.
Re-measured 2026-11-21 on main `2ae54ab4010` (sympy installed fresh): same result.
A zero test on this producer's output therefore depends on which normalisation
you pick; it flipped a structural verdict twice in one session (2026-08-22).
Never `== 0` it bare: rationalise first or state a tolerance, and say which. While
the producer returns floats on exact input, no probe over `y_lambda` can claim an
exact identity, only agreement to the arithmetic used. The exact path (hook-content
formula is rational in q) is the producer owner's fix, not done here.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
