---
$schema: folio-memory/v1
id: a-linear-solve-that-is-not-verified-is-not-a-solve
label: trap
summary: "a linear solve that is not verified is not a solve"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Worked case.** Solving `v_n . W = v_p` for the weak transition operator, I built
the matrix of right-multiplications and used `lu_solve(M.T, ...)`. The relation
is `v_n . W = sum_k W_k (v_n . b_k)`, so the columns must be `v_n . b_k` — the
transpose was simply wrong. It produced a plausible-looking six-component `W`,
whose verification residual was `1.3e-1`. Corrected, it is `1.15e-41`.

**Rule.** Every solve gets a residual printed next to its answer, always. A
wrong answer to a linear system looks exactly like a right one.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
