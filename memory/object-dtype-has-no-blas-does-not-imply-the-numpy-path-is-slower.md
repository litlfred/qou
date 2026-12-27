---
$schema: folio-memory/v1
id: object-dtype-has-no-blas-does-not-imply-the-numpy-path-is-slower
label: trap
summary: "\"object dtype has no BLAS\" does NOT imply the numpy path is slower"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Bean `qou-sv7h` finding 5 concluded that `_matmul_dim`'s `dim >= 8` numpy
branch was a 31 % pessimization and should be deleted, on the (correct) premise
that object-dtype arrays get no BLAS. Measured on the real inputs, the branch
is **~2.1x FASTER** at every dense partition with 8 <= dim <= 28 (ratios
0.47–0.50), and deleting it would roughly double the dense-path cost.

The premise is true and the inference is wrong: numpy's object path still runs
the k-loop in **C** rather than in the interpreter, and that alone beats a
triple-nested Python loop even with per-element `mpf` dispatch. "No BLAS" is
the difference between 1e-6 s and 1e-2 s at dim 16 — but the comparison that
matters is against the *alternative*, not against float64.

I tested the one mechanism that would have reconciled both figures — that the
old measurement was taken at ambient dps 15 — and it does not: 0.46x at dps 15,
0.48x at dps 70. The cause of the discrepancy is **undetermined**; the bean
records no harness.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
