---
$schema: folio-memory/v1
id: the-two-q-layers-and-the-straddle-hazard
label: stable
summary: "the two q₀ layers, and the straddle hazard"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
- **Package layer** `tools/qou-substrate/.../constants.py` (`Q`, `q_at()`,
  `Q_50_DIGIT_STR`) is **proton-pinned**, `q₀ ≈ 1.1099785827513808`. This is
  the default for all new compute.
- **`computations/` layer** historically carries muon-q₀ witnesses;
  `computations/q-pinning-50-digit.witness.json` holds the muon value and is
  the **anchor-defining** witness (`witness._q0_value_for_anchor("muon")`
  reads it). These remain valid as recorded but are not the default to reach
  for.

**Never straddle.** Worked case: the μ₃ Fréchet probe took `y_λ` from the
then-muon-built cache while evaluating `χ_λ` at the proton `q₀` — an
11.54 ppb layer separation (the μ–p substrate tension itself), ~1e-7
relative. If you touch a producer consuming a muon-built cache, move the
*whole* quantity, not one input.

**Shape to watch for:** a cached-witness accessor that serves precomputed
data *when the caller's `q` matches the value the cache was built at* — that
gate is satisfied trivially when the caller passes the package constant, so
the boundary is crossed with no signal. Audit with
`computations/audits/cached_accessor_shape_audit.py`, which keys on
**provenance** and requires the gate to involve a caller argument; measured
live instances: **zero** (2 hits, both the dead historical function and its
generated mirror).

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/memory-stable.md` (owner card "Traps and stable facts only")._
