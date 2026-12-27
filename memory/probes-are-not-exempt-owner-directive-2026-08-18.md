---
$schema: folio-memory/v1
id: probes-are-not-exempt-owner-directive-2026-08-18
label: stable
summary: "probes are not exempt (owner directive 2026-08-18)"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
In any `computations/` script, probes included:

1. **Never compute in `float`.** Carry `mpmath.mpf` end to end. `float(x)`
   is permitted only inside an f-string for display, and prefer `mp.nstr`.
   `hf = float(G.h)` followed by arithmetic is a computation, not a display.
2. **Never aggregate with `statistics`/`math` over floats** — `st.mean`,
   `st.pstdev`, `math.sqrt`, `sum()` over floats all accumulate error. Use
   `mpmath` equivalents, or `Fraction` when the quantity is exact.
3. **A float64 input poisons the whole result.** If a probe reads a float64
   table (e.g. `pyhecke.trace.TR_M`), the output resolves to ~1e-16 *no
   matter what is true*. Find the exact route (symbolic `ℚ(q)`, `Fraction`,
   NF/GS basis over an exact ring) or state the question **unanswered**.
4. **Never call a float64 agreement "exact"/"identical"/"to N digits".**

The directive followed a probe that ran a Markov-trace multiplicativity test
against the float64 `TR_M` table, wrote "the product formula is exact …
interleaved − product = 7.4e-17", and filed the float64 resolution as a
scope caveat rather than as a reason the test could not answer the question.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
