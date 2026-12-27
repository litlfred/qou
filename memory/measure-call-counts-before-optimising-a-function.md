---
$schema: folio-memory/v1
id: measure-call-counts-before-optimising-a-function
label: trap
summary: "measure CALL COUNTS before optimising a function"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Same bean, step 2: export a Rust `dense_dense_mul_mpfr` and route `_matmul_dim`
through it, ">=24x, this is what makes higher isotopes reachable". Instrumented
with `pyhecke_native` present:

    unified_iterative_correction(1,1,k=7), kernel ON      0 calls
    unified_iterative_correction(1,1,k=7), kernel OFF  1025 calls
    atom_character_raw (4,2) dim 9,        kernel ON      0 calls
    _contrib_single_partition,             kernel ON     25 calls

Two of the three consumers short-circuit to a Rust path and never reach the
function at all. Worse, the 1025-call configuration is *by definition* the one
where `pyhecke_native` is absent — and the function to be exported lives in
that same extension, so the export cannot help the only path that calls it.

**A speedup factor is about the function; the payoff is about the call count.**
Ten lines of `sys.settrace`-free spy wrapper settles it before any porting.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
